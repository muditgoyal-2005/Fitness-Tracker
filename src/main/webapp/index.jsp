<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<c:choose>
  <c:when test="${not empty sessionScope.user and sessionScope.user.role == 'ADMIN'}"><c:redirect url="/admin/dashboard" /></c:when>
  <c:when test="${not empty sessionScope.user}"><c:redirect url="/dashboard" /></c:when>
  <c:otherwise>
<!doctype html>
<html lang="en">
<head>
  <meta charset="utf-8">
  <meta name="viewport" content="width=device-width, initial-scale=1">
  <meta name="theme-color" content="#f8fafc">
  <meta name="description" content="Log workouts, follow your progress, and take part in fitness challenges with PULSE / Athlete HUD.">
  <title>PULSE / Athlete HUD - Your training, in signal</title>
  <link rel="preconnect" href="https://fonts.googleapis.com">
  <link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>
  <link href="https://fonts.googleapis.com/css2?family=Inter:wght@400;500;600;700&family=JetBrains+Mono:wght@400;500;600&display=swap" rel="stylesheet">
  <link rel="stylesheet" href="${pageContext.request.contextPath}/css/base.css">
  <link rel="stylesheet" href="${pageContext.request.contextPath}/css/landing.css">
</head>
<body class="landing-page">
  <a class="landing-skip-link" href="#main">Skip to content</a>
  <div class="landing-header-wrap">
    <header class="landing-header" id="top">
      <a class="landing-brand" href="${pageContext.request.contextPath}/" aria-label="PULSE Athlete HUD home">
        <span class="landing-brand-mark" aria-hidden="true">P</span>
        <span class="landing-brand-name">PULSE <small>/ ATHLETE HUD</small></span>
      </a>
      <nav class="landing-nav" aria-label="Main navigation">
        <a class="landing-section-link" href="#features">Features</a>
        <a class="landing-section-link" href="#how-it-works">How it works</a>
        <a class="landing-signin" href="${pageContext.request.contextPath}/auth/login">Sign in</a>
        <a class="landing-button landing-button-primary landing-nav-cta" href="${pageContext.request.contextPath}/auth/register">Get started <span aria-hidden="true">&rarr;</span></a>
      </nav>
    </header>
    <nav class="landing-mobile-subnav" aria-label="Page sections">
      <a href="#features">Features</a>
      <a href="#how-it-works">How it works</a>
    </nav>
  </div>

  <main id="main">
    <section class="landing-hero" aria-labelledby="hero-title">
      <div class="landing-hero-copy">
        <p class="landing-eyebrow"><span class="landing-status-dot" aria-hidden="true"></span> YOUR TRAINING, IN SIGNAL</p>
        <h1 id="hero-title">Make every<br>session <span>count.</span></h1>
        <p class="landing-lede">A clearer view of your training. Log workouts, follow your progress, and find your rhythm one session at a time.</p>
        <div class="landing-actions">
          <a class="landing-button landing-button-primary" href="${pageContext.request.contextPath}/auth/register">Get started <span aria-hidden="true">&rarr;</span></a>
          <a class="landing-button landing-button-secondary" href="${pageContext.request.contextPath}/auth/login">Sign in</a>
        </div>
        <p class="landing-hero-note">Start where you are. Build at your own pace.</p>
      </div>

      <div class="landing-hero-visual">
        <article class="landing-preview" aria-label="Illustrative dashboard preview using sample data, not live account statistics">
          <div class="landing-preview-header">
            <div>
              <p class="landing-preview-kicker">PULSE / MEMBER VIEW</p>
              <h2>A week in motion</h2>
            </div>
            <span class="landing-sample-badge">SAMPLE PREVIEW</span>
          </div>
          <p class="landing-sample-note">Illustrative sample data — not live user statistics.</p>

          <div class="landing-preview-summary">
            <div class="landing-ring-wrap" role="img" aria-label="Illustrative activity progress rings">
              <svg class="landing-rings" viewBox="0 0 160 160" aria-hidden="true">
                <circle class="landing-ring landing-ring-track" cx="80" cy="80" r="66"></circle>
                <circle class="landing-ring landing-ring-calories" cx="80" cy="80" r="66"></circle>
                <circle class="landing-ring landing-ring-track landing-ring-middle-track" cx="80" cy="80" r="51"></circle>
                <circle class="landing-ring landing-ring-minutes" cx="80" cy="80" r="51"></circle>
                <circle class="landing-ring landing-ring-track landing-ring-inner-track" cx="80" cy="80" r="36"></circle>
                <circle class="landing-ring landing-ring-sessions" cx="80" cy="80" r="36"></circle>
              </svg>
              <span class="landing-ring-center"><strong>WEEK</strong><small>SAMPLE</small></span>
            </div>
            <div class="landing-preview-stats">
              <div class="landing-preview-stat"><span class="landing-stat-dot landing-stat-blue" aria-hidden="true"></span><span>Calories</span><strong>1,240 <small>sample kcal</small></strong></div>
              <div class="landing-preview-stat"><span class="landing-stat-dot landing-stat-green" aria-hidden="true"></span><span>Active time</span><strong>165 <small>sample min</small></strong></div>
              <div class="landing-preview-stat"><span class="landing-stat-dot landing-stat-violet" aria-hidden="true"></span><span>Sessions</span><strong>4 <small>sample</small></strong></div>
            </div>
          </div>

          <div class="landing-preview-chart">
            <div class="landing-chart-heading"><span>WEEKLY ACTIVITY</span><span>ILLUSTRATIVE</span></div>
            <div class="landing-chart-bars" role="img" aria-label="Illustrative sample weekly workout activity chart; not live account data">
              <span style="--bar-height: 33%"></span><span style="--bar-height: 58%"></span><span style="--bar-height: 43%"></span><span style="--bar-height: 78%"></span><span style="--bar-height: 50%"></span><span style="--bar-height: 91%"></span><span style="--bar-height: 62%"></span>
            </div>
            <div class="landing-chart-days" aria-hidden="true"><span>M</span><span>T</span><span>W</span><span>T</span><span>F</span><span>S</span><span>S</span></div>
          </div>
        </article>
        <div class="landing-preview-caption"><span class="landing-caption-dot" aria-hidden="true"></span> Illustrative preview of your personal dashboard</div>
      </div>
    </section>

    <section class="landing-features landing-section" id="features" aria-labelledby="features-title">
      <div class="landing-section-heading">
        <p class="landing-eyebrow">TOOLS FOR YOUR ROUTINE</p>
        <h2 id="features-title">Everything you need to<br><span>keep moving.</span></h2>
        <p>Simple tools to capture your effort, understand your progress, and stay connected to your goals.</p>
      </div>
      <div class="landing-feature-grid">
        <article class="landing-feature-card">
          <span class="landing-feature-icon" aria-hidden="true">
            <svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.7"><path d="M6.5 6.5 4 9l3 3-3 3 2.5 2.5L10 15l4 4 2.5-2.5L14 14l3-3-2.5-2.5L12 11l-3-3z"></path><path d="m14 10 5-5m-2-2 4 4"></path></svg>
          </span>
          <p class="landing-feature-index">01 / LOG</p>
          <h3>Workout logging</h3>
          <p>Record workout type, duration, intensity, date, and notes. Keep your sessions together in one place.</p>
        </article>
        <article class="landing-feature-card">
          <span class="landing-feature-icon landing-feature-icon-green" aria-hidden="true">
            <svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.7"><path d="M3 3v18h18"></path><path d="m7 14 4-4 3 3 6-7"></path><path d="M16 6h4v4"></path></svg>
          </span>
          <p class="landing-feature-index">02 / REVIEW</p>
          <h3>Progress tracking</h3>
          <p>See weekly and monthly summaries, workout mix, activity rings, and your training consistency.</p>
        </article>
        <article class="landing-feature-card">
          <span class="landing-feature-icon landing-feature-icon-violet" aria-hidden="true">
            <svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.7"><path d="M8 21h8m-4-4v4m-6-17h12v5a6 6 0 0 1-12 0V4Z"></path><path d="M6 6H3v2a4 4 0 0 0 4 4m11-6h3v2a4 4 0 0 1-4 4"></path></svg>
          </span>
          <p class="landing-feature-index">03 / TAKE PART</p>
          <h3>Fitness challenges</h3>
          <p>Join a challenge, follow your contribution as workouts are logged, and check the leaderboard.</p>
        </article>
        <article class="landing-feature-card">
          <span class="landing-feature-icon landing-feature-icon-orange" aria-hidden="true">
            <svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.7"><path d="M16 21v-2a4 4 0 0 0-4-4H6a4 4 0 0 0-4 4v2"></path><circle cx="9" cy="7" r="4"></circle><path d="M22 21v-2a4 4 0 0 0-3-3.87M16 3.13a4 4 0 0 1 0 7.75"></path></svg>
          </span>
          <p class="landing-feature-index">04 / SHARE</p>
          <h3>Community activity</h3>
          <p>Share a training tip or workout plan. An administrator reviews submissions before they are approved.</p>
        </article>
      </div>
    </section>

    <section class="landing-how landing-section" id="how-it-works" aria-labelledby="how-title">
      <div class="landing-section-heading">
        <p class="landing-eyebrow">A SIMPLE START</p>
        <h2 id="how-title">Your next session<br><span>starts here.</span></h2>
      </div>
      <ol class="landing-steps">
        <li>
          <span class="landing-step-number">01</span>
          <div><h3>Create your profile</h3><p>Register with your name, email, and password to open your personal workspace.</p></div>
        </li>
        <li>
          <span class="landing-step-number">02</span>
          <div><h3>Log your workouts</h3><p>Add the sessions you complete and set goals that fit your own routine.</p></div>
        </li>
        <li>
          <span class="landing-step-number">03</span>
          <div><h3>See your progress</h3><p>Review your dashboard, join challenges, and build consistency over time.</p></div>
        </li>
      </ol>
      <a class="landing-button landing-button-primary" href="${pageContext.request.contextPath}/auth/register">Create your profile <span aria-hidden="true">&rarr;</span></a>
    </section>
  </main>

  <footer class="landing-footer">
    <a class="landing-brand landing-footer-brand" href="${pageContext.request.contextPath}/" aria-label="PULSE Athlete HUD home">
      <span class="landing-brand-mark" aria-hidden="true">P</span>
      <span class="landing-brand-name">PULSE <small>/ ATHLETE HUD</small></span>
    </a>
    <p>Progress is built one deliberate session at a time.</p>
    <nav aria-label="Footer navigation">
      <a href="#features">Features</a>
      <a href="#how-it-works">How it works</a>
      <a href="${pageContext.request.contextPath}/auth/login">Sign in</a>
      <a href="${pageContext.request.contextPath}/auth/register">Get started</a>
    </nav>
  </footer>
</body>
</html>
  </c:otherwise>
</c:choose>
