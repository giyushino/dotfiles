// ==UserScript==
// @name        Toggle page background
// @match       *://*/*
// @run-at      document-start
// @grant       none
// ==/UserScript==

window.addEventListener('keydown', e => {
  if (e.altKey && !e.ctrlKey && !e.shiftKey && !e.metaKey && e.code === 'KeyX') {
    e.preventDefault();
    document.documentElement.toggleAttribute('data-opaque');
  }
}, true);
