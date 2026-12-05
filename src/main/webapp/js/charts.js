(() => {
  const isDark = () => document.body.dataset.theme === 'dark';

  const getPalette = () => ({
    primary: isDark() ? '#3b82f6' : '#2563eb',
    primaryBar: isDark() ? 'rgba(59, 130, 246, 0.35)' : 'rgba(37, 99, 235, 0.24)',
    primaryFill: isDark() ? 'rgba(59, 130, 246, 0.14)' : 'rgba(37, 99, 235, 0.09)',
    secondary: isDark() ? '#94a3b8' : '#64748b',
    success: isDark() ? '#4ade80' : '#16a34a',
    amber: isDark() ? '#fbbf24' : '#eab308',
    surface: isDark() ? '#1e293b' : '#ffffff',
    text: isDark() ? '#cbd5e1' : '#475569',
    grid: isDark() ? 'rgba(148, 163, 184, 0.18)' : 'rgba(148, 163, 184, 0.24)',
  });

  const chartDefaults = () => {
    if (!window.Chart) return;
    const palette = getPalette();
    Chart.defaults.color = palette.text;
    Chart.defaults.font.family = 'JetBrains Mono, monospace';
    Chart.defaults.font.size = 10;
    Chart.defaults.plugins.legend.labels.usePointStyle = true;
    Chart.defaults.plugins.legend.labels.boxWidth = 8;
  };

  const getJson = async (url) => {
    if (!url) return null;
    const response = await fetch(url, { headers: { Accept: 'application/json' }, cache: 'no-store' });
    if (!response.ok) throw new Error('Statistics request failed');
    return response.json();
  };

  const charts = [];

  const updateChartThemes = () => {
    const palette = getPalette();
    chartDefaults();
    charts.forEach(({ instance, kind }) => {
      if (kind === 'doughnut') {
        instance.data.datasets[0].borderColor = palette.surface;
      } else if (kind === 'line') {
        instance.data.datasets[0].borderColor = palette.primary;
        instance.data.datasets[0].backgroundColor = palette.primaryFill;
        instance.data.datasets[0].pointBackgroundColor = palette.primary;
      } else if (kind === 'weekly') {
        const len = instance.data.datasets[0].data.length;
        instance.data.datasets[0].backgroundColor = instance.data.datasets[0].data.map((_, i) =>
          i === len - 1 ? palette.primary : palette.primaryBar
        );
      } else if (kind === 'admin') {
        instance.data.datasets[0].backgroundColor = [
          palette.success,
          palette.primary,
          palette.secondary,
          palette.amber,
        ];
      }
      if (instance.options.scales?.y?.grid) {
        instance.options.scales.y.grid.color = palette.grid;
      }
      instance.update();
    });
  };

  document.addEventListener('DOMContentLoaded', async () => {
    if (!window.Chart || !window.FITNESS_API) return;
    chartDefaults();
    const palette = getPalette();

    try {
      const stats = await getJson(window.FITNESS_API);

      const weekly = document.getElementById('weeklyChart');
      if (weekly && stats.weeklyCalories) {
        const instance = new Chart(weekly, {
          type: 'bar',
          data: {
            labels: stats.labels,
            datasets: [
              {
                data: stats.weeklyCalories,
                backgroundColor: stats.weeklyCalories.map((_, index) =>
                  index === stats.weeklyCalories.length - 1 ? palette.primary : palette.primaryBar
                ),
                borderRadius: 5,
                maxBarThickness: 28,
              },
            ],
          },
          options: {
            responsive: true,
            maintainAspectRatio: false,
            plugins: { legend: { display: false }, tooltip: { displayColors: false } },
            scales: {
              x: { grid: { display: false }, border: { display: false } },
              y: {
                beginAtZero: true,
                grid: { color: palette.grid },
                border: { display: false },
                ticks: { maxTicksLimit: 4 },
              },
            },
          },
        });
        charts.push({ instance, kind: 'weekly' });
      }

      const types = document.getElementById('typeChart');
      if (types && stats.types) {
        const labels = Object.keys(stats.types);
        const values = Object.values(stats.types);
        if (labels.length === 0) {
          const empty = document.getElementById('typeChartEmpty');
          if (empty) empty.hidden = false;
        } else {
          const instance = new Chart(types, {
            type: 'doughnut',
            data: {
              labels,
              datasets: [
                {
                  data: values,
                  backgroundColor: [
                    palette.primary,
                    palette.secondary,
                    palette.success,
                    '#93c5fd',
                    '#cbd5e1',
                    '#86efac',
                  ],
                  borderColor: palette.surface,
                  borderWidth: 3,
                  hoverOffset: 5,
                },
              ],
            },
            options: {
              responsive: true,
              maintainAspectRatio: false,
              cutout: '72%',
              plugins: { legend: { position: 'bottom', labels: { padding: 12 } } },
            },
          });
          charts.push({ instance, kind: 'doughnut' });
        }
      }

      const progress = document.getElementById('progressChart');
      if (progress && stats.weeklyCalories) {
        const cumulative = stats.weeklyCalories.reduce((result, value) => {
          result.push((result.at(-1) || 0) + value);
          return result;
        }, []);
        const instance = new Chart(progress, {
          type: 'line',
          data: {
            labels: stats.labels,
            datasets: [
              {
                label: 'Cumulative kcal',
                data: cumulative,
                borderColor: palette.primary,
                backgroundColor: palette.primaryFill,
                fill: true,
                tension: 0.35,
                pointRadius: 3.5,
                pointBackgroundColor: palette.primary,
                borderWidth: 2,
              },
            ],
          },
          options: {
            responsive: true,
            maintainAspectRatio: false,
            plugins: { legend: { display: false } },
            scales: {
              x: { grid: { display: false }, border: { display: false } },
              y: {
                beginAtZero: true,
                grid: { color: palette.grid },
                border: { display: false },
                ticks: { maxTicksLimit: 4 },
              },
            },
          },
        });
        charts.push({ instance, kind: 'line' });
      }

      const admin = document.getElementById('adminChart');
      if (admin) {
        const instance = new Chart(admin, {
          type: 'bar',
          data: {
            labels: ['Members', 'Workout logs', 'Challenge entries', 'Review queue'],
            datasets: [
              {
                data: [stats.users, stats.workouts, stats.participants, stats.pending],
                backgroundColor: [palette.success, palette.primary, palette.secondary, palette.amber],
                borderRadius: 6,
                maxBarThickness: 54,
              },
            ],
          },
          options: {
            responsive: true,
            maintainAspectRatio: false,
            plugins: { legend: { display: false }, tooltip: { displayColors: false } },
            scales: {
              x: { grid: { display: false }, border: { display: false } },
              y: {
                beginAtZero: true,
                grid: { color: palette.grid },
                border: { display: false },
                ticks: { precision: 0, maxTicksLimit: 5 },
              },
            },
          },
        });
        charts.push({ instance, kind: 'admin' });
      }

      window.addEventListener('pulse:themechange', updateChartThemes);
    } catch (error) {
      document.querySelectorAll('.chart-wrap canvas,.type-chart-wrap canvas').forEach((canvas) => {
        const context = canvas.getContext('2d');
        if (context) {
          context.fillStyle = palette.text;
          context.font = '12px Inter, sans-serif';
          context.fillText('Chart data is temporarily unavailable', 12, 24);
        }
      });
      console.warn('Fitness charts could not load.', error);
    }
  });
})();
