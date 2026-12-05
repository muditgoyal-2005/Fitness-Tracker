(() => {
  const onReady = (callback) =>
    document.readyState === 'loading'
      ? document.addEventListener('DOMContentLoaded', callback)
      : callback();

  onReady(() => {
    const body = document.body;
    const savedTheme = localStorage.getItem('pulse-theme');
    const initialTheme = savedTheme === 'dark' ? 'dark' : 'light';
    body.dataset.theme = initialTheme;

    const themeToggle = document.getElementById('themeToggle');
    if (themeToggle) {
      themeToggle.setAttribute('aria-pressed', String(initialTheme === 'dark'));
      themeToggle.addEventListener('click', () => {
        const theme = body.dataset.theme === 'dark' ? 'light' : 'dark';
        body.dataset.theme = theme;
        localStorage.setItem('pulse-theme', theme);
        themeToggle.setAttribute('aria-pressed', String(theme === 'dark'));
        window.dispatchEvent(new CustomEvent('pulse:themechange', { detail: { theme } }));
      });
    }

    // Mobile & tablet slide-over navigation drawer
    const navToggle = document.getElementById('navToggle');
    const navClose = document.getElementById('navClose');
    const navBackdrop = document.getElementById('navBackdrop');
    const sideNav = document.getElementById('sideNav');

    const setNavOpen = (open) => {
      body.classList.toggle('nav-open', open);
      navToggle?.setAttribute('aria-expanded', String(open));
      if (open) {
        navClose?.focus();
      } else {
        navToggle?.focus();
      }
    };

    navToggle?.addEventListener('click', () => setNavOpen(!body.classList.contains('nav-open')));
    navClose?.addEventListener('click', () => setNavOpen(false));
    navBackdrop?.addEventListener('click', () => setNavOpen(false));

    sideNav?.querySelectorAll('.nav-link').forEach((link) => {
      link.addEventListener('click', () => {
        if (window.innerWidth <= 980) body.classList.remove('nav-open');
      });
    });

    document.addEventListener('keydown', (event) => {
      if (event.key === 'Escape' && body.classList.contains('nav-open')) {
        setNavOpen(false);
      }
    });

    window.addEventListener('resize', () => {
      if (window.innerWidth > 980 && body.classList.contains('nav-open')) {
        body.classList.remove('nav-open');
        navToggle?.setAttribute('aria-expanded', 'false');
      }
    });

    // Toast notifications (keep error alerts visible until dismissed; auto-hide success)
    document.querySelectorAll('.toast-close').forEach((button) => {
      button.addEventListener('click', () => button.closest('.toast')?.remove());
    });
    document.querySelectorAll('.toast:not(.toast-error)').forEach((toast) => {
      window.setTimeout(() => toast.remove(), 7000);
    });

    // Password visibility toggle
    document.querySelectorAll('.password-toggle').forEach((button) => {
      button.addEventListener('click', () => {
        const input = button.closest('.password-field')?.querySelector('input');
        if (!input) return;
        const show = input.type === 'password';
        input.type = show ? 'text' : 'password';
        button.setAttribute('aria-pressed', String(show));
        button.setAttribute('aria-label', show ? 'Hide password' : 'Show password');
        const icon = button.querySelector('[data-lucide]');
        if (icon && window.lucide) {
          icon.setAttribute('data-lucide', show ? 'eye-off' : 'eye');
          window.lucide.createIcons();
        }
      });
    });

    // Dialog open/close handling
    document.querySelectorAll('[data-open-dialog]').forEach((button) => {
      button.addEventListener('click', () => {
        const dialog = document.getElementById(button.dataset.openDialog);
        dialog?.showModal();
        dialog?.querySelector('input:not([type="hidden"]), select, textarea')?.focus();
      });
    });

    document.querySelectorAll('[data-close-dialog]').forEach((button) => {
      button.addEventListener('click', () => button.closest('dialog')?.close());
    });

    document.querySelectorAll('dialog').forEach((dialog) => {
      dialog.addEventListener('click', (event) => {
        if (event.target === dialog) dialog.close();
      });
    });

    // Edit workout dialog population
    const workoutDialog = document.getElementById('workoutDialog');
    document.querySelectorAll('.edit-workout').forEach((button) => {
      button.addEventListener('click', () => {
        document.getElementById('editWorkoutId').value = button.dataset.id;
        document.getElementById('editWorkoutType').value = button.dataset.type;
        document.getElementById('editWorkoutDuration').value = button.dataset.duration;
        document.getElementById('editWorkoutIntensity').value = button.dataset.intensity;
        document.getElementById('editWorkoutDate').value = button.dataset.date;
        document.getElementById('editWorkoutNotes').value = button.dataset.notes || '';
        workoutDialog?.showModal();
        document.getElementById('editWorkoutType')?.focus();
      });
    });

    // Admin create/edit user dialog population
    const userDialog = document.getElementById('createUserDialog');
    document.querySelectorAll('.edit-user').forEach((button) => {
      button.addEventListener('click', () => {
        document.getElementById('adminUserTitle').textContent = 'Edit member';
        document.getElementById('adminUserId').value = button.dataset.id;
        document.getElementById('adminUserName').value = button.dataset.name;
        document.getElementById('adminUserEmail').value = button.dataset.email;
        document.getElementById('adminUserRole').value = button.dataset.role;
        const pwd = document.getElementById('adminUserPassword');
        if (pwd) {
          pwd.value = '';
          pwd.required = false;
        }
        userDialog?.showModal();
        document.getElementById('adminUserName')?.focus();
      });
    });

    document.querySelector('[data-open-dialog="createUserDialog"]')?.addEventListener('click', () => {
      document.getElementById('adminUserTitle').textContent = 'Create member';
      document.getElementById('adminUserId').value = '';
      document.getElementById('adminUserName').value = '';
      document.getElementById('adminUserEmail').value = '';
      document.getElementById('adminUserRole').value = 'USER';
      const pwd = document.getElementById('adminUserPassword');
      if (pwd) {
        pwd.value = '';
        pwd.required = true;
      }
    });

    // Workout intensity indicator
    const intensity = document.getElementById('intensitySelect');
    const intensityValue = document.getElementById('intensityValue');
    if (intensity && intensityValue) {
      const syncIntensity = () => {
        intensityValue.textContent = intensity.value;
        intensityValue.dataset.level = intensity.value.toLowerCase();
      };
      syncIntensity();
      intensity.addEventListener('change', syncIntensity);
    }

    // Confirm destructive actions
    document.querySelectorAll('form[data-confirm]').forEach((form) => {
      form.addEventListener('submit', (event) => {
        if (form.dataset.confirmed === 'yes') {
          delete form.dataset.confirmed;
          return;
        }
        event.preventDefault();
        const promptText = form.dataset.confirm || 'Continue with this action?';
        if (window.confirm(promptText)) {
          form.dataset.confirmed = 'yes';
          form.requestSubmit(event.submitter);
        }
      });
    });

    if (window.lucide) window.lucide.createIcons();

    // Count-up metric animations (respecting reduced motion)
    const reduceMotion = window.matchMedia('(prefers-reduced-motion: reduce)').matches;
    const counters = document.querySelectorAll('.count-up[data-value]');
    const animateCounter = (node) => {
      const target = Number(node.dataset.value);
      if (!Number.isFinite(target) || target === 0 || reduceMotion) return;
      const start = performance.now();
      const duration = 650;
      const draw = (now) => {
        const progress = Math.min(1, (now - start) / duration);
        node.textContent = Math.round(target * (1 - Math.pow(1 - progress, 3))).toLocaleString();
        if (progress < 1) requestAnimationFrame(draw);
      };
      requestAnimationFrame(draw);
    };

    if ('IntersectionObserver' in window && !reduceMotion) {
      const observer = new IntersectionObserver((entries) => {
        entries.forEach((entry) => {
          if (entry.isIntersecting) {
            animateCounter(entry.target);
            observer.unobserve(entry.target);
          }
        });
      });
      counters.forEach((counter) => observer.observe(counter));
    } else {
      counters.forEach(animateCounter);
    }

    // Admin live activity feed polling
    const feed = document.getElementById('activityFeed');
    if (feed?.dataset.endpoint) {
      let hydrated = !feed.querySelector('.activity-event');
      const poll = async () => {
        try {
          const response = await fetch(feed.dataset.endpoint, {
            headers: { Accept: 'application/json' },
            cache: 'no-store',
          });
          if (!response.ok) return;
          const events = await response.json();
          if (!hydrated) {
            feed.replaceChildren();
            hydrated = true;
          }
          const existing = new Set(
            Array.from(feed.querySelectorAll('[data-event-id]'), (node) => node.dataset.eventId)
          );
          events
            .slice()
            .reverse()
            .forEach((event) => {
              if (existing.has(String(event.id))) return;
              const article = document.createElement('article');
              article.className = 'activity-event';
              article.dataset.eventId = event.id;

              const marker = document.createElement('span');
              marker.className = 'activity-mark';
              marker.setAttribute('aria-hidden', 'true');
              marker.innerHTML = '<i data-lucide="activity"></i>';

              const bodyWrap = document.createElement('div');
              const title = document.createElement('strong');
              title.textContent = event.action;
              const details = document.createElement('p');
              details.textContent = event.details;
              const meta = document.createElement('small');
              meta.textContent = `${event.user || 'System'} · ${event.createdAt}`;

              bodyWrap.append(title, details, meta);
              article.append(marker, bodyWrap);
              feed.prepend(article);
            });

          while (feed.querySelectorAll('[data-event-id]').length > 30) {
            feed.lastElementChild?.remove();
          }
          if (window.lucide) window.lucide.createIcons();
        } catch (error) {
          console.debug('Activity feed refresh deferred.', error);
        }
      };
      window.setInterval(poll, 5000);
    }
  });
})();
