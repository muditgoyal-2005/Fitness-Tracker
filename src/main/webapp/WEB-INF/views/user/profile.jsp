<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="fn" uri="jakarta.tags.functions" %>
<%@ include file="../common/header.jspf" %>

<section class="page-heading">
  <span class="eyebrow">ACCOUNT / 05</span>
  <h1>Your profile, <em>your pace.</em></h1>
  <p>Keep your account details and password current.</p>
</section>

<section class="profile-layout">
  <aside class="panel profile-aside" aria-label="Member summary">
    <div class="profile-avatar" aria-hidden="true"><c:out value="${fn:substring(sessionScope.user.name,0,1)}" /></div>
    <span class="eyebrow">ACTIVE MEMBER</span>
    <h2><c:out value="${sessionScope.user.name}" /></h2>
    <p><c:out value="${sessionScope.user.email}" /></p>
    <div class="profile-meta">
      <span>ACCOUNT TYPE</span>
      <strong><c:out value="${sessionScope.user.role}" /></strong>
    </div>
    <div class="profile-meta">
      <span>MEMBER SINCE</span>
      <strong><c:out value="${memberSince}" /></strong>
    </div>
  </aside>

  <div class="panel form-panel">
    <div class="panel-heading">
      <div>
        <span class="eyebrow">PROFILE DETAILS</span>
        <h2>Personal information</h2>
      </div>
      <i data-lucide="user-round" class="panel-icon" aria-hidden="true"></i>
    </div>
    <form method="post" action="${pageContext.request.contextPath}/profile" class="form-stack">
      <input type="hidden" name="_csrf" value="${csrfToken}">
      <label>
        <span>Full name <span class="req-mark" aria-hidden="true">*</span></span>
        <input name="name" value="${fn:escapeXml(sessionScope.user.name)}" required maxlength="100">
      </label>
      <label>
        <span>Email address <span class="req-mark" aria-hidden="true">*</span></span>
        <input type="email" name="email" value="${fn:escapeXml(sessionScope.user.email)}" required maxlength="190">
      </label>

      <div class="form-divider">
        <span>CHANGE PASSWORD</span>
        <small>Leave both fields blank to keep your current password.</small>
      </div>

      <label>
        <span>Current password</span>
        <span class="password-field">
          <input type="password" name="currentPassword" autocomplete="current-password" placeholder="Required only if changing password">
          <button class="password-toggle" type="button" aria-label="Show password" aria-pressed="false">
            <i data-lucide="eye" aria-hidden="true"></i>
          </button>
        </span>
      </label>
      <label>
        <span>New password</span>
        <span class="password-field">
          <input type="password" name="newPassword" autocomplete="new-password" minlength="8" maxlength="72" pattern="(?=.*[a-z])(?=.*[A-Z])(?=.*\d).{8,72}" aria-describedby="profilePasswordHint" placeholder="Enter a new password">
          <button class="password-toggle" type="button" aria-label="Show password" aria-pressed="false">
            <i data-lucide="eye" aria-hidden="true"></i>
          </button>
        </span>
        <span class="field-hint" id="profilePasswordHint">8–72 characters with uppercase, lowercase, and at least one number.</span>
      </label>

      <button class="button button-lime" type="submit">
        Save profile <i data-lucide="check" aria-hidden="true"></i>
      </button>
    </form>
  </div>
</section>

<%@ include file="../common/footer.jspf" %>
