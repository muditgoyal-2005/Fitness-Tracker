<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="fn" uri="jakarta.tags.functions" %>
<%@ include file="../common/header.jspf" %>

<section class="page-heading page-heading-row">
  <div>
    <span class="eyebrow">MOVEMENT LOG / 01</span>
    <h1>Every session <em>counts.</em></h1>
    <p>Capture the work. Your calorie estimate updates with workout type, intensity, and body weight.</p>
  </div>
  <button class="button button-lime" type="button" data-open-dialog="workoutDialog">
    <i data-lucide="plus" aria-hidden="true"></i> Quick add modal
  </button>
</section>

<section class="panel form-panel" aria-labelledby="new-workout-heading">
  <div class="panel-heading">
    <div>
      <span class="eyebrow">NEW ENTRY</span>
      <h2 id="new-workout-heading">Log a workout</h2>
    </div>
    <span class="panel-mark">CALCULATED AUTOMATICALLY</span>
  </div>
  <form method="post" action="${pageContext.request.contextPath}/workouts" class="workout-form form-grid">
    <input type="hidden" name="_csrf" value="${csrfToken}">
    <input type="hidden" name="action" value="save">
    <label>
      <span>Workout type <span class="req-mark" aria-hidden="true">*</span></span>
      <select name="type" required>
        <c:forEach items="${types}" var="type">
          <option value="${type}"><c:out value="${type}" /></option>
        </c:forEach>
      </select>
    </label>
    <label>
      <span class="field-label-row">
        <span>Duration <span class="req-mark" aria-hidden="true">*</span></span>
        <span class="input-unit">MINUTES (1–1440)</span>
      </span>
      <input type="number" name="duration" min="1" max="1440" required placeholder="35">
    </label>
    <label>
      <span>Session date <span class="req-mark" aria-hidden="true">*</span></span>
      <input type="date" name="workoutDate" value="${today}" required>
    </label>
    <label class="intensity-field">
      <span class="field-label-row">
        <span>Intensity <span class="req-mark" aria-hidden="true">*</span></span>
        <span class="intensity-value" id="intensityValue" data-level="medium">MEDIUM</span>
      </span>
      <select name="intensity" id="intensitySelect">
        <c:forEach items="${intensities}" var="intensity">
          <option value="${intensity}" <c:if test="${intensity == 'MEDIUM'}">selected</c:if>><c:out value="${intensity}" /></option>
        </c:forEach>
      </select>
      <span class="intensity-rail" aria-hidden="true"></span>
    </label>
    <label class="form-span">
      <span class="field-label-row">
        <span>Notes</span>
        <span class="input-unit">OPTIONAL (MAX 500)</span>
      </span>
      <input type="text" name="notes" maxlength="500" placeholder="Route, focus, or how it felt">
    </label>
    <div class="form-span form-submit-row">
      <span class="form-hint"><i data-lucide="sparkles" aria-hidden="true"></i> Calories are estimated using your profile and MET values.</span>
      <button class="button button-lime" type="submit">
        Save session <i data-lucide="arrow-right" aria-hidden="true"></i>
      </button>
    </div>
  </form>
</section>

<section class="panel table-panel table-section" aria-labelledby="workout-archive-heading">
  <div class="section-heading">
    <div>
      <span class="eyebrow">SESSION ARCHIVE</span>
      <h2 id="workout-archive-heading">Your workouts</h2>
    </div>
    <span class="panel-mark">PAGE <c:out value="${page}" /></span>
  </div>
  <div class="table-wrap">
    <table>
      <thead>
        <tr>
          <th scope="col">Date</th>
          <th scope="col">Type</th>
          <th scope="col">Duration</th>
          <th scope="col">Intensity</th>
          <th scope="col">Calories</th>
          <th scope="col">Notes</th>
          <th scope="col"><span class="sr-only">Actions</span></th>
        </tr>
      </thead>
      <tbody>
        <c:forEach items="${workouts}" var="workout">
          <tr>
            <td class="mono-number"><c:out value="${workout.workoutDate}" /></td>
            <td><span class="type-pill"><c:out value="${workout.type}" /></span></td>
            <td><c:out value="${workout.durationMinutes}" /> min</td>
            <td><span class="intensity-tag intensity-${workout.intensity}"><c:out value="${workout.intensity}" /></span></td>
            <td class="mono-number"><c:out value="${Math.round(workout.calories)}" /> kcal</td>
            <td class="notes-cell"><c:out value="${not empty workout.notes ? workout.notes : '—'}" /></td>
            <td class="row-actions">
              <button type="button" class="icon-button edit-workout" aria-label="Edit ${workout.type} workout on ${workout.workoutDate}"
                      data-id="${workout.id}" data-type="${workout.type}" data-duration="${workout.durationMinutes}"
                      data-intensity="${workout.intensity}" data-date="${workout.workoutDate}" data-notes="${fn:escapeXml(workout.notes)}">
                <i data-lucide="pencil" aria-hidden="true"></i>
              </button>
              <form method="post" action="${pageContext.request.contextPath}/workouts" data-confirm="Delete this workout?">
                <input type="hidden" name="_csrf" value="${csrfToken}">
                <input type="hidden" name="action" value="delete">
                <input type="hidden" name="id" value="${workout.id}">
                <button class="icon-button danger-button" type="submit" aria-label="Delete ${workout.type} workout on ${workout.workoutDate}">
                  <i data-lucide="trash-2" aria-hidden="true"></i>
                </button>
              </form>
            </td>
          </tr>
        </c:forEach>
        <c:if test="${empty workouts}">
          <tr>
            <td colspan="7" class="empty-state">No workouts on this page. Your log starts with one session above.</td>
          </tr>
        </c:if>
      </tbody>
    </table>
  </div>
  <nav class="pagination" aria-label="Workout log pagination">
    <c:choose>
      <c:when test="${page > 1}">
        <a class="button button-quiet" href="?page=${page - 1}"><i data-lucide="arrow-left" aria-hidden="true"></i> Newer</a>
      </c:when>
      <c:otherwise>
        <span></span>
      </c:otherwise>
    </c:choose>
    <span class="page-indicator">Page <c:out value="${page}" /></span>
    <c:if test="${fn:length(workouts) >= 12}">
      <a class="button button-quiet" href="?page=${page + 1}">Older <i data-lucide="arrow-right" aria-hidden="true"></i></a>
    </c:if>
  </nav>
</section>

<dialog class="modal" id="workoutDialog" aria-labelledby="workoutDialogTitle">
  <form method="post" action="${pageContext.request.contextPath}/workouts" class="modal-content">
    <input type="hidden" name="_csrf" value="${csrfToken}">
    <input type="hidden" name="action" value="save">
    <input type="hidden" name="id" id="editWorkoutId">
    <div class="panel-heading">
      <div>
        <span class="eyebrow">SESSION EDITOR</span>
        <h2 id="workoutDialogTitle">Workout session</h2>
      </div>
      <button class="icon-button" type="button" data-close-dialog aria-label="Close modal">
        <i data-lucide="x" aria-hidden="true"></i>
      </button>
    </div>
    <label>
      <span>Type <span class="req-mark" aria-hidden="true">*</span></span>
      <select name="type" id="editWorkoutType" required>
        <c:forEach items="${types}" var="type">
          <option value="${type}"><c:out value="${type}" /></option>
        </c:forEach>
      </select>
    </label>
    <div class="form-grid">
      <label>
        <span>Duration (min) <span class="req-mark" aria-hidden="true">*</span></span>
        <input type="number" name="duration" id="editWorkoutDuration" min="1" max="1440" required>
      </label>
      <label>
        <span>Date <span class="req-mark" aria-hidden="true">*</span></span>
        <input type="date" name="workoutDate" id="editWorkoutDate" value="${today}" required>
      </label>
    </div>
    <label>
      <span>Intensity <span class="req-mark" aria-hidden="true">*</span></span>
      <select name="intensity" id="editWorkoutIntensity" required>
        <c:forEach items="${intensities}" var="intensity">
          <option value="${intensity}"><c:out value="${intensity}" /></option>
        </c:forEach>
      </select>
    </label>
    <label>
      <span>Notes</span>
      <input name="notes" id="editWorkoutNotes" maxlength="500" placeholder="Optional session notes">
    </label>
    <div class="modal-actions">
      <button class="button button-quiet" type="button" data-close-dialog>Cancel</button>
      <button class="button button-lime" type="submit">
        Save changes <i data-lucide="check" aria-hidden="true"></i>
      </button>
    </div>
  </form>
</dialog>

<%@ include file="../common/footer.jspf" %>
