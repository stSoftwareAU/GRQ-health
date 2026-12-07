const assert = require('node:assert/strict');
const fs = require('node:fs');
const vm = require('node:vm');
const {test} = require('node:test');

const base = 'https://example.test/health/';
function worker() {
  const events = {}, buckets = new Map();
  const key = req => new URL(req.url || req, base).href;
  const caches = {
    async open(name) {
      if (!buckets.has(name)) buckets.set(name, new Map());
      const map = buckets.get(name);
      return {
        put: (req, res) => Promise.resolve(map.set(key(req), res.clone())),
        match: async req => map.get(key(req))?.clone(),
        delete: async req => map.delete(key(req))
      };
    },
    async match(req) {
      for (const map of buckets.values()) if (map.has(key(req))) return map.get(key(req)).clone();
    }
  };
  const context = vm.createContext({
    console, caches, URL, Headers, Response, Date,
    importScripts() {},
    self: {location: new URL(base), addEventListener(type, cb) { events[type] = cb; }}
  });
  for (const file of ['log-retention.js', 'sw.js']) {
    vm.runInContext(fs.readFileSync('docs/' + file, 'utf8'), context);
  }
  return {
    request(path, result, mode = 'cors') {
      context.fetch = async (_, options) => {
        assert.equal(options.cache, 'no-store');
        if (result === null) throw new Error('disconnected');
        return typeof result === 'number' ? new Response('', {status: result}) : new Response(result);
      };
      let promise;
      events.fetch({request: {url: key(path), method: 'GET', mode}, respondWith(p) { promise = p; }});
      return promise;
    }
  };
}

test('refresh keys preserve semantic query parameters and HTTP status', async () => {
  const w = worker();
  for (const data of ['old', 'new']) assert.equal(await (await w.request('repos.json?account=a&t=1', data)).text(), data);
  const cached = await w.request('repos.json?t=2&account=a', null);
  assert.equal(cached.headers.get('X-Served-From-Cache'), 'true');
  assert.ok(Date.parse(cached.headers.get('X-Last-Fetched')));
  assert.equal(await cached.text(), 'new');
  assert.equal((await w.request('repos.json?account=b', null)).status, 503);
  assert.equal((await w.request('repos.json?account=a', 500)).status, 500);
});

test('log deletion evicts content and offline retention uses original source time', async () => {
  const w = worker(), path = 'host/node.log';
  const now = Math.floor(Date.now()/1000);
  for (const status of [404, 410]) {
    await w.request(path, '[grq-log source_ts=' + now + ']\nhello');
    assert.equal((await w.request(path, null)).status, 200);
    assert.equal((await w.request(path, status)).status, status);
    assert.equal((await w.request(path, null)).status, 503);
  }
  await w.request(path, '[grq-log source_ts=' + (now - 604799) + ']\nhello');
  const realNow = Date.now;
  try {
    Date.now = () => (now + 2) * 1000;
    assert.equal((await w.request(path, null)).status, 410);
  } finally { Date.now = realNow; }
  await w.request(path, 'legacy');
  assert.equal((await w.request(path, null)).status, 503);
});

test('navigation refreshes the page and keeps the latest offline copy', async () => {
  const w = worker();
  for (const page of ['one', 'two']) await w.request('index.html', page, 'navigate');
  assert.equal(await (await w.request('index.html', null, 'navigate')).text(), 'two');
});

test('dashboard shows cached data on a network failure with navigator online, then clears it', async () => {
  const elements = {}, window = {addEventListener() {}};
  const document = {
    addEventListener() {}, baseURI: base, getElementById: id => elements[id],
    createElement: () => ({style: {}}),
    body: {appendChild(el) {elements[el.id] = el;}, classList: {toggle() {}}}
  };
  let cached = true;
  window.fetch = async () => new Response('{}', {headers: {'X-Served-From-Cache': String(cached)}});
  const ctx = vm.createContext({window, document, navigator: {onLine: true}, URL, console, setInterval() {}});
  vm.runInContext(fs.readFileSync('docs/dashboard.js', 'utf8'), ctx);
  ctx.initializeOfflineIndicator();
  await window.fetch('repos.json?t=1');
  assert.match(elements['offline-indicator'].innerHTML, /cached/i);
  cached = false;
  await window.fetch('repos.json?t=2');
  assert.equal(elements['offline-indicator'].style.display, 'none');
});

test('viewer distinguishes cached fetch time from source time', async () => {
  const html = fs.readFileSync('docs/log-viewer.html', 'utf8');
  const container = {};
  const ctx = vm.createContext({
    window: {location: {search: '?file=./host/node.log'}}, URLSearchParams, console, setTimeout() {},
    document: {getElementById: () => container},
    fetch: async () => new Response('[grq-log source_ts=' + Math.floor(Date.now()/1000) + ']\nlog body', {
      headers: {'X-Last-Fetched': new Date().toISOString(), 'X-Served-From-Cache': 'true'}
    })
  });
  vm.runInContext(fs.readFileSync('docs/log-retention.js', 'utf8'), ctx);
  vm.runInContext(html.match(/<script>([\s\S]*?)<\/script>/)[1], ctx);
  await ctx.loadLogFile('./host/node.log');
  assert.match(container.innerHTML, /written .*last fetched .*Cached copy/);
  assert.match(container.innerHTML, /log body/);
});
