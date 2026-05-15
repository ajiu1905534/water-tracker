const CACHE_NAME = 'catwater-v6';
const ASSETS = [
  './',
  './index.html',
  './manifest.json',
  './images/dog-0.png',
  './images/dog-1.png',
  './images/dog-2.png',
  './images/dog-3.png',
  './images/dog-4.png',
  './images/dog-5.png',
  './images/dog-water.png',
  './images/dog-celebrate.gif',
  './images/dog-sleep.png',
  './images/dog-gift.png',
  './images/dog-love.png',
  './images/dog-night.png'
];

self.addEventListener('install', e => {
  e.waitUntil(caches.open(CACHE_NAME).then(c => c.addAll(ASSETS)));
  self.skipWaiting();
});

self.addEventListener('activate', e => {
  e.waitUntil(
    caches.keys().then(keys =>
      Promise.all(keys.filter(k => k !== CACHE_NAME).map(k => caches.delete(k)))
    )
  );
  self.clients.claim();
});

self.addEventListener('fetch', e => {
  e.respondWith(
    caches.match(e.request).then(r => r || fetch(e.request))
  );
});
