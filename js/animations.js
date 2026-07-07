/* animations.js — Scroll animations + counter */

// ── SCROLL OBSERVER ──────────────────────────────────────
const observer = new IntersectionObserver((entries) => {
  entries.forEach(e => {
    if (e.isIntersecting) { e.target.classList.add('visible'); }
  });
}, { threshold: 0.12, rootMargin: '0px 0px -40px 0px' });

document.querySelectorAll('.anim').forEach(el => observer.observe(el));

// ── NAVBAR SCROLL ─────────────────────────────────────────
window.addEventListener('scroll', () => {
  const nb = document.querySelector('.navbar');
  if (nb) nb.classList.toggle('scrolled', window.scrollY > 20);
});

// ── COUNTER ANIMATION ─────────────────────────────────────
function animateCounter(el, target, duration = 1800, suffix = '') {
  let start = null;
  const isFloat = target % 1 !== 0;
  const step = (ts) => {
    if (!start) start = ts;
    const progress = Math.min((ts - start) / duration, 1);
    const ease = 1 - Math.pow(1 - progress, 4); // ease-out-quart
    const val = isFloat ? (ease * target).toFixed(1) : Math.floor(ease * target);
    el.textContent = val + suffix;
    if (progress < 1) requestAnimationFrame(step);
  };
  requestAnimationFrame(step);
}

// Trigger counters when .kpi-num or .h-stat .num enters viewport
const counterObs = new IntersectionObserver((entries) => {
  entries.forEach(e => {
    if (e.isIntersecting && !e.target.dataset.counted) {
      e.target.dataset.counted = 'true';
      const raw    = e.target.dataset.val  || e.target.textContent.replace(/[^0-9.]/g, '');
      const suffix = e.target.dataset.suf  || (e.target.textContent.includes('%') ? '%' : '');
      const dur    = parseInt(e.target.dataset.dur) || 1800;
      animateCounter(e.target, parseFloat(raw), dur, suffix);
    }
  });
}, { threshold: 0.5 });

document.querySelectorAll('.kpi-num, .h-stat .num').forEach(el => {
  el.dataset.val = el.textContent.replace(/[^0-9.]/g, '');
  el.dataset.suf = el.textContent.includes('%') ? '%' : '';
  counterObs.observe(el);
});
