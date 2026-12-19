(() => {
  const current = document.currentScript.dataset.build;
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
      const {build} = await response.json();
      if (typeof build !== 'string' || !/^[a-f0-9]{12}-\d{20}$/.test(build) || build === current || build === offered) return;
      if (document.hidden || location.pathname.startsWith('/auth/')) return;
      offered = build;
      if (window.confirm('Een nieuwe testversie is beschikbaar. Nu vernieuwen? Niet-opgeslagen invoer gaat verloren.')) {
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
