<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="fn" uri="jakarta.tags.functions" %>
<%@ include file="../common/header.jspf" %>

<section class="page-heading page-heading-row">
  <div>
    <span class="eyebrow">ADMIN / MEMBERS</span>
    <h1>Member <em>directory.</em></h1>
    <p>Create accounts, update roles, or remove inactive profiles.</p>
  </div>
  <button class="button button-lime" type="button" data-open-dialog="createUserDialog">
    <i data-lucide="user-plus" aria-hidden="true"></i> Add member
  </button>
</section>

<section class="panel table-panel" aria-labelledby="member-directory-heading">
  <h2 class="sr-only" id="member-directory-heading">Registered members</h2>
  <div class="table-toolbar">
    <form method="get" action="${pageContext.request.contextPath}/admin/users" class="search-form" role="search">
      <div class="search-input-wrap">
        <i data-lucide="search" aria-hidden="true"></i>
        <input type="search" name="q" value="${fn:escapeXml(query)}" aria-label="Search members by name or email" placeholder="Search names or email">
      </div>
      <button class="button button-quiet" type="submit">Search</button>
      <c:if test="${not empty query}">
        <a class="text-link" href="${pageContext.request.contextPath}/admin/users">Clear</a>
      </c:if>
    </form>
    <span class="panel-mark">PAGE <c:out value="${page}" /></span>
  </div>

  <div class="table-wrap">
    <table class="admin-table">
      <thead>
        <tr>
          <th scope="col">Member</th>
          <th scope="col">Email</th>
          <th scope="col">Role</th>
          <th scope="col">Weight</th>
          <th scope="col">Created</th>
          <th scope="col">Actions</th>
        </tr>
      </thead>
      <tbody>
        <c:forEach items="${users}" var="member">
          <tr>
            <td><strong><c:out value="${member.name}" /></strong></td>
            <td><c:out value="${member.email}" /></td>
            <td><span class="role-badge role-${member.role}"><c:out value="${member.role}" /></span></td>
            <td class="mono-number"><c:out value="${member.weightKg}" /> kg</td>
            <td class="mono-number"><c:out value="${not empty member.createdAt ? member.createdAt.toLocalDate() : '—'}" /></td>
            <td class="row-actions">
              <button type="button" class="icon-button edit-user" aria-label="Edit ${fn:escapeXml(member.name)}"
                      data-id="${member.id}" data-name="${fn:escapeXml(member.name)}"
                      data-email="${fn:escapeXml(member.email)}" data-role="${member.role}">
                <i data-lucide="pencil" aria-hidden="true"></i>
              </button>
              <form method="post" action="${pageContext.request.contextPath}/admin/users" data-confirm="Delete this member and their associated records?">
                <input type="hidden" name="_csrf" value="${csrfToken}">
                <input type="hidden" name="action" value="delete">
                <input type="hidden" name="id" value="${member.id}">
                <button type="submit" class="icon-button danger-button" aria-label="Delete ${fn:escapeXml(member.name)}">
                  <i data-lucide="trash-2" aria-hidden="true"></i>
                </button>
              </form>
            </td>
          </tr>
        </c:forEach>
        <c:if test="${empty users}">
          <tr>
            <td colspan="6" class="empty-state">No members match that search.</td>
          </tr>
        </c:if>
      </tbody>
    </table>
  </div>

  <nav class="pagination" aria-label="Member directory pagination">
    <c:choose>
      <c:when test="${page > 1}">
        <a class="button button-quiet" href="?q=${fn:escapeXml(query)}&page=${page - 1}"><i data-lucide="arrow-left" aria-hidden="true"></i> Previous</a>
      </c:when>
      <c:otherwise>
        <span></span>
      </c:otherwise>
    </c:choose>
    <span class="page-indicator">Page <c:out value="${page}" /></span>
    <c:if test="${fn:length(users) >= 20}">
      <a class="button button-quiet" href="?q=${fn:escapeXml(query)}&page=${page + 1}">Next page <i data-lucide="arrow-right" aria-hidden="true"></i></a>
    </c:if>
  </nav>
</section>

<dialog class="modal" id="createUserDialog" aria-labelledby="adminUserTitle">
  <form method="post" action="${pageContext.request.contextPath}/admin/users" class="modal-content">
    <input type="hidden" name="_csrf" value="${csrfToken}">
    <input type="hidden" name="action" value="save">
    <input type="hidden" name="id" id="adminUserId">
    <div class="panel-heading">
      <div>
        <span class="eyebrow">MEMBER RECORD</span>
        <h2 id="adminUserTitle">Create member</h2>
      </div>
      <button class="icon-button" type="button" data-close-dialog aria-label="Close modal">
        <i data-lucide="x" aria-hidden="true"></i>
      </button>
    </div>
    <label>
      <span>Name <span class="req-mark" aria-hidden="true">*</span></span>
      <input name="name" id="adminUserName" maxlength="100" required placeholder="Full name">
    </label>
    <label>
      <span>Email <span class="req-mark" aria-hidden="true">*</span></span>
      <input type="email" name="email" id="adminUserEmail" maxlength="190" required placeholder="member@example.com">
    </label>
    <label>
      <span>Role <span class="req-mark" aria-hidden="true">*</span></span>
      <select name="role" id="adminUserRole">
        <c:forEach items="${roles}" var="role">
          <option value="${role}"><c:out value="${role}" /></option>
        </c:forEach>
      </select>
    </label>
    <label>
      <span class="field-label-row">
        <span>Password</span>
        <span class="input-unit">REQUIRED FOR NEW / OPTIONAL TO RESET</span>
      </span>
      <span class="password-field">
        <input type="password" name="password" id="adminUserPassword" minlength="8" maxlength="72" autocomplete="new-password" aria-describedby="adminUserPasswordHint" placeholder="8–72 characters">
        <button class="password-toggle" type="button" aria-label="Show password" aria-pressed="false">
          <i data-lucide="eye" aria-hidden="true"></i>
        </button>
      </span>
      <span class="field-hint" id="adminUserPasswordHint">Include uppercase, lowercase, and at least one number.</span>
    </label>
    <div class="modal-actions">
      <button class="button button-quiet" type="button" data-close-dialog>Cancel</button>
      <button class="button button-lime" type="submit">
        Save member <i data-lucide="check" aria-hidden="true"></i>
      </button>
    </div>
  </form>
</dialog>

<%@ include file="../common/footer.jspf" %>
