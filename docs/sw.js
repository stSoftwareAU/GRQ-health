// GRQ Health Dashboard Service Worker
// Version: 1.1.34

// Issue #213: the health data loader is shared with the dashboard so the
// service worker syncs the same per-host documents the page reads. Versioned
// like every other asset, so an updated worker cannot execute a stale loader.
importScripts('./host-status.js?v=1.1.34', './log-retention.js?v=1.1.34');

const CACHE_NAME = 'grq-health-v1.1.34';
const STATIC_CACHE_NAME = 'grq-health-static-v1.1.34';

// Files to cache for offline functionality
const STATIC_FILES = [
  './',
  './index.html',
  './log-viewer.html',
  './log-retention.js?v=1.1.34',
  './styles.css?v=1.1.34',
  './theme.css?v=1.1.20',
  './theme.js?v=1.1.20',
  './host-status.js?v=1.1.34',
  './dashboard.js?v=1.1.34',
  './medical-check.png',
  './unhealthy.png',
  './manifest.json',
  './browserconfig.xml',
  // Bootstrap CSS and JS from CDN
  'https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css',
  'https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js',
  'https://cdn.jsdelivr.net/npm/bootstrap-icons@1.10.5/font/bootstrap-icons.css'
];

// Issue #213: where the background sync parks the merged fleet snapshot.
const OFFLINE_SNAPSHOT_URL = './host-status/offline-snapshot.json';

// The legacy fleet-wide document — every host in one file. The offline snapshot
// has the same shape, so it can stand in for this request but not for a single
// host's document, which is only a slice of the fleet.
function isLegacyFleetPath(pathname) {
  return pathname.endsWith('index.json') && !pathname.includes('/host-status/');
}

function offlineHealthResponse() {
  return new Response(
    JSON.stringify({
      error: 'Offline',
      message: 'No network connection available. Health data cannot be loaded.',
      timestamp: new Date().toISOString()
    }),
    {
      status: 503,
      statusText: 'Service Unavailable',
      headers: {
        'Content-Type': 'application/json'
      }
    }
  );
}

// Install event - cache static files
self.addEventListener('install', (event) => {
  console.log('Service Worker: Installing...');
  
  event.waitUntil(
    caches.open(STATIC_CACHE_NAME)
      .then((cache) => {
        console.log('Service Worker: Caching static files');
        return Promise.all([
          cache.addAll(STATIC_FILES.filter(path => path.startsWith('./'))),
          ...STATIC_FILES.filter(path => path.startsWith('https://')).map(path =>
            cache.add(path).catch(error => console.warn('CDN asset unavailable', path, error)))
        ]);
      })
      .then(() => {
        console.log('Service Worker: Static files cached successfully');
        return self.skipWaiting();
      })
      .catch((error) => {
        console.error('Service Worker: Failed to cache static files', error);
        throw error;
      })
  );
});

// Activate event - clean up old caches
self.addEventListener('activate', (event) => {
  console.log('Service Worker: Activating...');
  
  event.waitUntil(
    caches.keys()
      .then((cacheNames) => {
        return Promise.all(
          cacheNames.map((cacheName) => {
            // Delete old caches that don't match current version
            if (cacheName !== CACHE_NAME && cacheName !== STATIC_CACHE_NAME) {
              console.log('Service Worker: Deleting old cache', cacheName);
              return caches.delete(cacheName);
            }
          })
        );
      })
      .then(() => {
        console.log('Service Worker: Activated successfully');
        return self.clients.claim();
      })
  );
});

function withHeaders(response, values) {
  const headers = new Headers(response.headers);
  for (const [key, value] of Object.entries(values)) headers.set(key, value);
  return new Response(response.body, {status: response.status, statusText: response.statusText, headers});
}

async function networkFirst(request, url) {
  const key = new URL(url);
  if (key.pathname.endsWith('.json')) key.searchParams.delete('t');
  if (request.mode === 'navigate' && key.pathname.endsWith('/log-viewer.html')) key.searchParams.delete('file');
  const isLog = key.pathname.endsWith('.log');
  let response;
  try {
    response = await fetch(request, {cache: 'no-store'});
  } catch {
    let cached = await (await caches.open(CACHE_NAME)).match(key.href) || await caches.match(key.href);
    if (!cached && isLegacyFleetPath(key.pathname)) cached = await caches.match(OFFLINE_SNAPSHOT_URL);
    if (!cached) return offlineHealthResponse();
    if (isLog) {
      const assessment = GrqLogRetention.assessLog(key.pathname, await cached.clone().text(), Math.floor(Date.now() / 1000));
      if (assessment.ts === null || assessment.expired) {
        await (await caches.open(CACHE_NAME)).delete(key.href);
        return new Response('Log unavailable offline', {status: 410});
      }
    }
    return withHeaders(cached, {'X-Served-From-Cache': 'true', 'X-Validation-Warning': 'CACHED-DATA'});
  }

  const cache = await caches.open(CACHE_NAME);
  if (response.status === 404 || response.status === 410) {
    await cache.delete(key.href);
    await (await caches.open(STATIC_CACHE_NAME)).delete(key.href);
    if (isLegacyFleetPath(key.pathname)) await cache.delete(OFFLINE_SNAPSHOT_URL);
  }
  if (response.status !== 200) return response;
  response = withHeaders(response, {'X-Last-Fetched': new Date().toISOString()});
  let cacheable = true;
  if (isLog) {
    const assessment = GrqLogRetention.assessLog(key.pathname, await response.clone().text(), Math.floor(Date.now() / 1000));
    cacheable = assessment.ts !== null && !assessment.expired;
  }
  if (cacheable) {
    // A fresh response is still usable if the browser has exhausted its cache quota.
    await cache.put(key.href, response.clone()).catch(error => console.warn('Cache write failed', error));
  } else {
    await cache.delete(key.href);
  }
  return response;
}

self.addEventListener('fetch', event => {
  const request = event.request;
  const url = new URL(request.url);
  if (request.method !== 'GET' || !/^https?:$/.test(url.protocol)) return;
  if (url.origin === self.location.origin && (request.mode === 'navigate' ||
      /\.(?:json|log|html)$/.test(url.pathname))) {
    event.respondWith(networkFirst(request, url));
    return;
  }
  event.respondWith((async () => {
    const cached = await caches.match(request);
    if (cached) return cached;
    const response = await fetch(request);
    if (response.ok && response.type === 'basic') {
      await (await caches.open(CACHE_NAME)).put(request, response.clone()).catch(console.warn);
    }
    return response;
  })());
});

// Handle background sync for health data updates
self.addEventListener('sync', (event) => {
  if (event.tag === 'health-data-sync') {
    console.log('Service Worker: Background sync triggered');
    event.waitUntil(
      // Try to fetch fresh health data (per-host documents merged with the
      // legacy fleet-wide index.json, exactly as the dashboard reads it).
      self.GRQHostStatus.loadHostStatus(fetch, Date.now())
        .then((health) => {
          health.errors.forEach((message) => console.warn('Service Worker: health data:', message));
          // Cache the merged snapshot for offline use, under its own key —
          // it is a merge of every source, not a copy of the legacy file.
          return caches.open(CACHE_NAME)
            .then((cache) => {
              return cache.put(OFFLINE_SNAPSHOT_URL, new Response(JSON.stringify(health.data)));
            });
        })
        .then(() => {
          console.log('Service Worker: Health data synced successfully');
          // Notify clients that new data is available
          return self.clients.matchAll()
            .then((clients) => {
              clients.forEach((client) => {
                client.postMessage({
                  type: 'HEALTH_DATA_UPDATED',
                  timestamp: new Date().toISOString()
                });
              });
            });
        })
        .catch((error) => {
          console.error('Service Worker: Background sync failed', error);
        })
    );
  }
});

// Handle push notifications (for future use)
self.addEventListener('push', (event) => {
  console.log('Service Worker: Push notification received');
  
  const options = {
    body: event.data ? event.data.text() : 'Health status update available',
    icon: './icons/icon-192x192.png',
    badge: './icons/icon-72x72.png',
    vibrate: [100, 50, 100],
    data: {
      dateOfArrival: Date.now(),
      primaryKey: 1
    },
    actions: [
      {
        action: 'explore',
        title: 'View Dashboard',
        icon: './icons/icon-192x192.png'
      },
      {
        action: 'close',
        title: 'Close',
        icon: './icons/icon-192x192.png'
      }
    ]
  };
  
  event.waitUntil(
    self.registration.showNotification('GRQ Health Dashboard', options)
  );
});

// Handle notification clicks
self.addEventListener('notificationclick', (event) => {
  console.log('Service Worker: Notification clicked');
  
  event.notification.close();
  
  if (event.action === 'explore') {
    event.waitUntil(
      clients.openWindow('./')
    );
  }
});

// Message handling for communication with main thread
self.addEventListener('message', (event) => {
  if (event.data && event.data.type === 'SKIP_WAITING') {
    self.skipWaiting();
  }
  
  if (event.data && event.data.type === 'GET_VERSION') {
    event.ports[0].postMessage({
      version: CACHE_NAME
    });
  }
});
