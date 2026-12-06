// Issue #221: published health logs older than seven days must never be shown.
//
// This checker executes the real docs/log-retention.js and asserts on the
// retention rule the log viewer relies on: the seven-day boundary, the
// per-host header and failure-filename timestamps, header precedence, legacy
// headerless logs, and hostile path or body input.
//
// Usage: deno run --allow-read=<docs dir>,<tests dir> log-viewer-retention-check.js <docs-dir>
// Prints TEST_RESULT:<name>:<PASS|FAIL>:<detail> lines for the shell harness.

const docsDir = Deno.args[0];
if (!docsDir) {
    console.error("usage: log-viewer-retention-check.js <docs-dir>");
    Deno.exit(2);
}

function report(name, ok, detail) {
    console.log(`TEST_RESULT:${name}:${ok ? "PASS" : "FAIL"}:${detail}`);
}

// Load the classic browser script. It attaches its API to globalThis and, when
// a `module` binding exists, to module.exports. Pass a module object so both
// routes are exercised and the API is reachable either way.
const source = await Deno.readTextFile(`${docsDir}/log-retention.js`);
const moduleObj = { exports: {} };
new Function("module", source)(moduleObj);
const api = globalThis.GrqLogRetention;

if (!api || typeof api.assessLog !== "function") {
    report("module-api", false, "docs/log-retention.js did not set globalThis.GrqLogRetention");
    Deno.exit(1);
}

// Run one case; an exception becomes a FAIL for that case, not a crash.
function check(name, fn) {
    try {
        const [ok, detail] = fn();
        report(name, ok, detail);
    } catch (error) {
        report(name, false, `threw ${error.message}`);
    }
}

const NOW = 1796500000;
const FRESH_TS = 1796037806;   // 2026-11-30T11:23:26Z, NOW - 462194 s
const STALE_TS = 1795800000;   // NOW - 700000 s, older than seven days
const HEADER_FRESH = `[grq-log source_ts=${FRESH_TS} source_utc=2026-11-30T11:23:26Z source=node-4242.log]`;

check("retention-constant", () => [
    api.LOG_RETENTION_SECONDS === 604800,
    `LOG_RETENTION_SECONDS=${api.LOG_RETENTION_SECONDS} (expected 604800)`,
]);

check("boundary-exact-kept", () => [
    api.isExpired(NOW - 604800, NOW) === false,
    "an age of exactly 604800 s is kept",
]);

check("boundary-one-over-expired", () => [
    api.isExpired(NOW - 604801, NOW) === true,
    "an age of 604801 s is expired",
]);

check("header-timestamp", () => {
    const ts = api.headerTimestamp(`${HEADER_FRESH}\nline`);
    return [ts === 1796037806, `ts=${ts} (expected 1796037806)`];
});

check("header-not-first-line", () => {
    const ts = api.headerTimestamp(`line one\n${HEADER_FRESH}`);
    return [ts === null, `ts=${ts} (expected null, header is on line 2)`];
});

check("header-malformed", () => {
    const ts = api.headerTimestamp("[grq-log source_ts=abc]");
    return [ts === null, `ts=${ts} (expected null)`];
});

check("filename-timestamp", () => {
    const ts = api.failureLogTimestamp("./logs/Quality/20261130-112326.log");
    return [ts === 1796037806, `ts=${ts} (expected 1796037806)`];
});

check("filename-counter-suffix", () => {
    const ts = api.failureLogTimestamp("logs/T/20240229-000000-2.log");
    return [ts === 1709164800, `ts=${ts} (expected 1709164800)`];
});

check("filename-invalid-leap-day", () => {
    const ts = api.failureLogTimestamp("20230229-000000.log");
    return [ts === null, `ts=${ts} (expected null, 2023 is not a leap year)`];
});

check("filename-invalid-month", () => {
    const ts = api.failureLogTimestamp("20261301-000000.log");
    return [ts === null, `ts=${ts} (expected null, month 13)`];
});

check("filename-invalid-time-of-day", () => {
    const ts = api.failureLogTimestamp("20261130-240000.log");
    return [ts === null, `ts=${ts} (expected null, hour 24)`];
});

check("filename-not-a-timestamp", () => {
    const ts = api.failureLogTimestamp("GRQ-3/node-x.log");
    return [ts === null, `ts=${ts} (expected null)`];
});

check("assess-stale-header-expired", () => {
    const text = `[grq-log source_ts=${STALE_TS} source_utc=2026-11-22T00:00:00Z source=node-1.log]\nold line`;
    const a = api.assessLog("./GRQ-3/node-1.log", text, NOW);
    return [
        a.expired === true && a.ts === STALE_TS && a.source === "header",
        `expired=${a.expired} ts=${a.ts} source=${a.source}`,
    ];
});

check("assess-fresh-header-body", () => {
    const text = `${HEADER_FRESH}\nfirst\nsecond`;
    const a = api.assessLog("./GRQ-3/node-1.log", text, NOW);
    return [
        a.expired === false && a.ts === FRESH_TS && a.source === "header" && a.body === "first\nsecond",
        `expired=${a.expired} ts=${a.ts} source=${a.source} body=${JSON.stringify(a.body)}`,
    ];
});

check("header-wins-over-filename", () => {
    const headerTs = 1796400000;   // NOW - 100000 s
    const text = `[grq-log source_ts=${headerTs} source_utc=2026-12-04T21:20:00Z source=node-1.log]\nline`;
    const a = api.assessLog("./logs/Quality/20261130-112326.log", text, NOW);
    return [
        a.ts === headerTs && a.source === "header",
        `ts=${a.ts} source=${a.source} (expected header ${headerTs}, not filename ${FRESH_TS})`,
    ];
});

check("legacy-headerless-unchanged", () => {
    const text = "legacy line one\nlegacy line two\n";
    const a = api.assessLog("./GRQ-3/node-1.log", text, NOW);
    return [
        a.ts === null && a.expired === false && a.source === null && a.body === text,
        `ts=${a.ts} expired=${a.expired} source=${a.source} bodyUnchanged=${a.body === text}`,
    ];
});

check("hostile-slash-input-returns-null", () => {
    const hostile = "/".repeat(200000) + "x";
    const fileTs = api.failureLogTimestamp(hostile);
    const headerTs = api.headerTimestamp(hostile);
    return [
        fileTs === null && headerTs === null,
        `failureLogTimestamp=${fileTs} headerTimestamp=${headerTs}`,
    ];
});

check("hostile-digit-input-returns-null", () => {
    const hostile = "1".repeat(200000);
    const fileTs = api.failureLogTimestamp(hostile);
    const headerTs = api.headerTimestamp(hostile);
    return [
        fileTs === null && headerTs === null,
        `failureLogTimestamp=${fileTs} headerTimestamp=${headerTs}`,
    ];
});
