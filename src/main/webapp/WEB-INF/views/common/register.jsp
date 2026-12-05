<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!doctype html>
<html lang="en">
<head>
  <meta charset="utf-8">
  <meta name="viewport" content="width=device-width, initial-scale=1">
  <title>Create profile / Pulse HUD</title>
  <link rel="preconnect" href="https://fonts.googleapis.com">
  <link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>
  <link href="https://fonts.googleapis.com/css2?family=Inter:wght@400;500;600;700&family=JetBrains+Mono:wght@400;500;600&display=swap" rel="stylesheet">
  <link rel="stylesheet" href="${pageContext.request.contextPath}/css/base.css">
  <script src="https://unpkg.com/lucide@latest"></script>
</head>
<body class="auth-page" data-theme="light">
  <main class="auth-shell">
    <section class="auth-art auth-art-register" aria-label="PULSE overview">
      <div class="auth-art-header">
        <a class="auth-brand" href="${pageContext.request.contextPath}/" aria-label="PULSE Athlete HUD home">
          <span class="brand-icon" aria-hidden="true">P</span>
          <span>PULSE <span class="auth-brand-sub">/ ATHLETE HUD</span></span>
        </a>
        <a class="auth-home-link" href="${pageContext.request.contextPath}/">
          <i data-lucide="arrow-left" aria-hidden="true"></i> Home
        </a>
      </div>
      <div class="auth-art-copy">
        <span class="eyebrow"><span class="status-dot" aria-hidden="true"></span> START WHERE YOU ARE</span>
        <h1>Build your<br><em>own pace.</em></h1>
        <p>Small sessions. Real momentum. A stronger picture of your progress.</p>
      </div>
      <div class="auth-telemetry">
        <div class="telemetry-wave" aria-hidden="true">
          <span></span><span></span><span></span><span></span><span></span><span></span><span></span><span></span><span></span><span></span><span></span><span></span><span></span><span></span><span></span><span></span><span></span>
        </div>
        <div>
          <strong>WEEK ONE / DAY ONE</strong>
          <small>YOUR NEXT CHAPTER STARTS HERE</small>
        </div>
      </div>
    </section>

    <section class="auth-form-side" aria-labelledby="register-heading">
      <div class="auth-form-wrap">
        <div class="mobile-auth-topbar">
          <a class="mobile-auth-brand" href="${pageContext.request.contextPath}/" aria-label="PULSE Athlete HUD home">
            <span class="brand-icon" aria-hidden="true">P</span>
            <span>PULSE <span class="auth-brand-sub">/ HUD</span></span>
          </a>
          <a class="text-link" href="${pageContext.request.contextPath}/"><i data-lucide="arrow-left" aria-hidden="true"></i> Home</a>
        </div>

        <span class="eyebrow">NEW MEMBER <span class="auth-line" aria-hidden="true"></span> 02</span>
        <h2 id="register-heading">Start your baseline.</h2>
        <p class="auth-subtitle">Create a profile. Tune it as you go.</p>

        <c:if test="${not empty flashMessage}">
          <div class="form-alert" role="alert" aria-live="polite">
            <i data-lucide="circle-alert" aria-hidden="true"></i>
            <span><c:out value="${flashMessage}" /></span>
          </div>
        </c:if>

        <form method="post" action="${pageContext.request.contextPath}/auth/register" class="form-stack">
          <input type="hidden" name="_csrf" value="${csrfToken}">
          <label>
            <span>Full name <span class="req-mark" aria-hidden="true">*</span></span>
            <input name="name" type="text" autocomplete="name" required maxlength="100" placeholder="Your name">
          </label>
          <label>
            <span>Email address <span class="req-mark" aria-hidden="true">*</span></span>
            <input name="email" type="email" autocomplete="email" required maxlength="190" placeholder="you@example.com">
          </label>
          <label>
            <span>Password <span class="req-mark" aria-hidden="true">*</span></span>
            <span class="password-field">
              <input name="password" type="password" autocomplete="new-password" required minlength="8" maxlength="72" pattern="(?=.*[a-z])(?=.*[A-Z])(?=.*\d).{8,72}" aria-describedby="registerPasswordHint" placeholder="Create a strong password">
              <button class="password-toggle" type="button" aria-label="Show password" aria-pressed="false">
                <i data-lucide="eye" aria-hidden="true"></i>
              </button>
            </span>
            <span class="field-hint" id="registerPasswordHint">8–72 characters with uppercase, lowercase, and at least one number.</span>
          </label>
          <button class="button button-lime button-wide" type="submit">
            Create your profile <i data-lucide="arrow-up-right" aria-hidden="true"></i>
          </button>
        </form>

        <div class="auth-switch">
          Already training here?
          <a href="${pageContext.request.contextPath}/auth/login">Sign in <i data-lucide="arrow-right" aria-hidden="true"></i></a>
        </div>
      </div>
    </section>
  </main>
  <script src="${pageContext.request.contextPath}/js/app.js" defer></script>
</body>
</html>
