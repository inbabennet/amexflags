/* Flag Goal Adventure service worker: offline play after the first load.
 *
 * On GitHub Pages this file must live at the REPO ROOT as sw.js (next to
 * index.html) so its scope covers the whole /amexflags/ site. The game
 * registers "sw.js" on github.io and "assets/sw.js" elsewhere.
 *
 * Update safety: bump CACHE_VERSION on every release. Navigations are
 * network-first, so a new version is picked up as soon as the player is
 * online; the cache is only the offline fallback. Old caches are deleted
 * on activate, so nobody stays stuck on an old version.
 */
var CACHE_VERSION = "flag-goal-adventure-v1.5.2";

/* Paths are resolved against the service worker's own location, and both
   layouts are listed (root sw.js and assets/sw.js). Each file is cached
   individually, so a missing optional file never blocks installation. */
var SHELL = [
  "./",
  "./index.html",
  "../index.html",
  "./assets/three.min.js",
  "./three.min.js",
  "./assets/world.js",
  "./world.js",
  "./assets/world-map.png",
  "./world-map.png",
  "./assets/manifest.webmanifest",
  "./manifest.webmanifest",
  "./assets/icons/icon.svg",
  "./icons/icon.svg",
  "./assets/icons/icon-512.png",
  "./icons/icon-512.png",
  "./assets/icons/icon-maskable-512.png",
  "./icons/icon-maskable-512.png",
  "./assets/icons/apple-touch-icon.png",
  "./icons/apple-touch-icon.png",
  "./assets/icons/favicon-32.png",
  "./icons/favicon-32.png"
];

self.addEventListener("install", function (event) {
  event.waitUntil(
    caches.open(CACHE_VERSION).then(function (cache) {
      return Promise.all(SHELL.map(function (url) {
        return cache.add(url).catch(function () { /* optional in this layout */ });
      }));
    }).then(function () { return self.skipWaiting(); })
  );
});

self.addEventListener("activate", function (event) {
  event.waitUntil(
    caches.keys().then(function (keys) {
      return Promise.all(keys.map(function (key) {
        return key === CACHE_VERSION ? null : caches.delete(key);
      }));
    }).then(function () { return self.clients.claim(); })
  );
});

self.addEventListener("fetch", function (event) {
  var req = event.request;
  if (req.method !== "GET") return;
  var url = new URL(req.url);
  if (url.origin !== self.location.origin) return;

  if (req.mode === "navigate") {
    /* Network-first for the page itself: new releases land immediately
       when online, and the cached shell serves offline play. */
    event.respondWith(
      fetch(req).then(function (res) {
        var copy = res.clone();
        caches.open(CACHE_VERSION).then(function (cache) { cache.put("./index.html", copy); });
        return res;
      }).catch(function () {
        return caches.match("./index.html", { ignoreSearch: true })
          .then(function (hit) { return hit || caches.match("../index.html", { ignoreSearch: true }); })
          .then(function (hit) { return hit || caches.match("./", { ignoreSearch: true }); });
      })
    );
    return;
  }

  /* Stale-while-revalidate for game assets (scripts, map, icons). */
  event.respondWith(
    caches.match(req, { ignoreSearch: true }).then(function (hit) {
      var network = fetch(req).then(function (res) {
        if (res && res.ok) {
          var copy = res.clone();
          caches.open(CACHE_VERSION).then(function (cache) { cache.put(req, copy); });
        }
        return res;
      }).catch(function () { return hit; });
      return hit || network;
    })
  );
});
