<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="fn" uri="jakarta.tags.functions" %>
<%@ include file="../common/header.jspf" %>

<section class="page-heading">
  <span class="eyebrow">INTENTION / 02</span>
  <h1>Set a <em>target.</em></h1>
  <p>Choose a measurable calorie outcome and a time window that fits your training.</p>
</section>

<section class="content-split">
  <div class="panel form-panel">
    <div class="panel-heading">
      <div>
        <span class="eyebrow">NEW GOAL</span>
        <h2>Make it measurable</h2>
      </div>
      <i data-lucide="target" class="panel-icon" aria-hidden="true"></i>
    </div>
    <form method="post" action="${pageContext.request.contextPath}/goals" class="form-stack">
      <input type="hidden" name="_csrf" value="${csrfToken}">
      <input type="hidden" name="action" value="save">
      <label>
        <span>Goal name <span class="req-mark" aria-hidden="true">*</span></span>
        <input name="goalType" required maxlength="80" placeholder="Burn 3,000 kcal this month">
      </label>
      <label>
        <span class="field-label-row">
          <span>Target value <span class="req-mark" aria-hidden="true">*</span></span>
          <span class="input-unit">KCAL</span>
        </span>
        <input type="number" name="target" min="1" step="1" required placeholder="3000">
      </label>
      <div class="form-grid">
        <label>
          <span>Start date <span class="req-mark" aria-hidden="true">*</span></span>
          <input type="date" name="startDate" value="${today}" required>
        </label>
        <label>
          <span>End date <span class="req-mark" aria-hidden="true">*</span></span>
          <input type="date" name="endDate" value="${monthEnd}" required>
        </label>
      </div>
      <button class="button button-lime button-wide" type="submit">
        Set this goal <i data-lucide="arrow-right" aria-hidden="true"></i>
      </button>
    </form>
  </div>

  <div class="goal-list-wrap">
    <div class="section-heading">
      <div>
        <span class="eyebrow">ACTIVE INTENTIONS</span>
        <h2>Your goals</h2>
      </div>
      <span class="panel-mark"><c:out value="${fn:length(goals)}" /> TOTAL</span>
    </div>

    <c:forEach items="${goals}" var="goal">
      <article class="goal-item">
        <div class="goal-item-head">
          <span class="goal-icon" aria-hidden="true"><i data-lucide="flag"></i></span>
          <span>
            <strong><c:out value="${goal.goalType}" /></strong>
            <small><c:out value="${goal.startDate}" /> to <c:out value="${goal.endDate}" /></small>
          </span>
          <span class="status-tag"><c:out value="${goal.status}" /></span>
        </div>

        <div class="goal-target">
          <span><c:out value="${Math.round(goal.currentValue)}" /> <small>/ <c:out value="${Math.round(goal.targetValue)}" /> KCAL</small></span>
          <span><c:out value="${goal.progressPercent}" />%</span>
        </div>
        <div class="progress-track" role="progressbar" aria-valuenow="${goal.progressPercent}" aria-valuemin="0" aria-valuemax="100" aria-label="Goal progress for ${fn:escapeXml(goal.goalType)}">
          <span style="width:${goal.progressPercent}%"></span>
        </div>

        <details class="inline-edit">
          <summary>Edit target</summary>
          <form method="post" action="${pageContext.request.contextPath}/goals" class="form-grid">
            <input type="hidden" name="_csrf" value="${csrfToken}">
            <input type="hidden" name="action" value="save">
            <input type="hidden" name="id" value="${goal.id}">
            <label class="form-span">
              <span>Name <span class="req-mark" aria-hidden="true">*</span></span>
              <input name="goalType" value="${fn:escapeXml(goal.goalType)}" required maxlength="80">
            </label>
            <label>
              <span>Target (kcal) <span class="req-mark" aria-hidden="true">*</span></span>
              <input type="number" name="target" value="${Math.round(goal.targetValue)}" min="1" required>
            </label>
            <label>
              <span>Start <span class="req-mark" aria-hidden="true">*</span></span>
              <input type="date" name="startDate" value="${goal.startDate}" required>
            </label>
            <label>
              <span>End <span class="req-mark" aria-hidden="true">*</span></span>
              <input type="date" name="endDate" value="${goal.endDate}" required>
            </label>
            <div class="form-span">
              <button class="button button-quiet" type="submit">Save changes</button>
            </div>
          </form>
        </details>

        <div class="goal-actions-bar">
          <span class="field-hint">Tracked automatically from workouts within the date range.</span>
          <form method="post" action="${pageContext.request.contextPath}/goals" data-confirm="Remove this goal?">
            <input type="hidden" name="_csrf" value="${csrfToken}">
            <input type="hidden" name="action" value="delete">
            <input type="hidden" name="id" value="${goal.id}">
            <button class="text-button danger-text" type="submit">Delete goal</button>
          </form>
        </div>
      </article>
    </c:forEach>

    <c:if test="${empty goals}">
      <div class="panel empty-state">No active goals yet. Set one measurable intention using the form.</div>
    </c:if>
  </div>
</section>

<%@ include file="../common/footer.jspf" %>
