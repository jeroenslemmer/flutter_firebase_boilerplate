(() => {
  const current = document.currentScript.dataset.revision;
  let checking = false;
  let offered;
  async function check() {
    if (checking || document.hidden || location.pathname.startsWith('/auth/')) return;
    checking = true;
    try {
      const response = await fetch('/preview-version.json', {
        cache: 'no-store', credentials: 'omit', referrerPolicy: 'no-referrer'
      });
      if (!response.ok) return;
      const {revision} = await response.json();
      if (!/^\d+\.\d+$/.test(revision) || revision === current || revision === offered) return;
      if (document.hidden || location.pathname.startsWith('/auth/')) return;
      offered = revision;
      if (window.confirm('Testversie ' + revision + ' is beschikbaar. Nu vernieuwen? Niet-opgeslagen invoer gaat verloren.')) {
        location.reload();
      }
    } catch {
      // Keep the current app usable while offline.
    } finally {
      checking = false;
    }
  }
  window.addEventListener('pageshow', check);
  document.addEventListener('visibilitychange', check);
  window.addEventListener('online', check);
})();
