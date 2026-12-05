<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ include file="header.jspf" %>
<section class="page-heading">
  <span class="eyebrow">REQUEST INTERRUPTED</span>
  <h1>That route is <em>off track.</em></h1>
  <p>The page may have moved or the request could not be completed.</p>
  <div class="heading-actions" style="margin-top: 20px;">
    <a class="button button-lime" href="${pageContext.request.contextPath}${sessionScope.user.role == 'ADMIN' ? '/admin/dashboard' : '/dashboard'}">
      <i data-lucide="layout-dashboard" aria-hidden="true"></i> Return to dashboard
    </a>
    <a class="button button-quiet" href="${pageContext.request.contextPath}/">Home page</a>
  </div>
</section>
<%@ include file="footer.jspf" %>
