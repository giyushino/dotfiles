// ==UserScript==
// @name        Toggle page background
// @match       *://*/*
// @run-at      document-start
// @grant       none
// ==/UserScript==

window.addEventListener('keydown', e => {
  if (e.metaKey && !e.ctrlKey && !e.shiftKey && !e.altKey && e.code === 'KeyD') {
    e.preventDefault();
    document.documentElement.toggleAttribute('data-opaque');
  }
}, true);
