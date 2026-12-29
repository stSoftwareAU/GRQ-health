// Runs one check inside Chromium for tests/run-js.py, which documents `runner`.

// Taken before the check runs, because a check may replace the global.
const send = fetch.bind(globalThis);

const END = Symbol("end of check");
const output = [];
let finished = false;

function finish(code) {
    if (finished) return;
    finished = true;
    send("result", { method: "POST", body: JSON.stringify({ code, output }) });
}

function format(value) {
    if (value instanceof Error) return value.stack;
    return typeof value === "object" ? JSON.stringify(value) : String(value);
}

const writer = (stream) => (...values) => {
    if (!finished) output.push([stream, values.map(format).join(" ") + "\n"]);
};
console.log = console.info = console.debug = writer("stdout");
console.error = console.warn = writer("stderr");
const complain = console.error;

function fail(error) {
    complain("uncaught", error);
    finish(1);
}

addEventListener("error", (event) => {
    event.preventDefault();
    fail(event.error ?? event.message);
});
addEventListener("unhandledrejection", (event) => {
    event.preventDefault();
    if (event.reason === END) finish(0);
    else fail(event.reason);
});

try {
    const { args, cwd, script } = await (await send("config.json")).json();

    const fileUrl = (path) => {
        const absolute = path.startsWith("/") ? path : `${cwd}/${path}`;
        return new URL(`file${absolute.split("/").map(encodeURIComponent).join("/")}`, import.meta.url).href;
    };

    globalThis.runner = {
        args,
        fileUrl,
        async readText(path) {
            const response = await send(fileUrl(path));
            if (!response.ok) throw new Error(`cannot read ${path}: ${await response.text()}`);
            return await response.text();
        },
        exit(code) {
            finish(code);
            throw new Error(`runner.exit(${code})`);
        },
    };

    await import(script === "-" ? "./stdin.js" : fileUrl(script));
    // Rejections are reported in order, so by the time this one arrives any
    // earlier one that the check left unhandled has already failed the run.
    Promise.reject(END);
} catch (error) {
    fail(error);
}
