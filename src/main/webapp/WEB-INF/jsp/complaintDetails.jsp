<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c"   uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<%@ taglib prefix="fn"  uri="http://java.sun.com/jsp/jstl/functions" %>
<%@ include file="header.jsp" %>

<%
    String role2   = (String) session.getAttribute("role");
    String userId2 = (String) session.getAttribute("userId");
%>

<div class="row mb-4 align-items-center">
    <div class="col">
        <h4 class="fw-bold">
            <i class="bi bi-file-text-fill text-primary me-2"></i>Complaint Details
        </h4>
    </div>
    <div class="col-auto">
        <a href="${pageContext.request.contextPath}/viewComplaints" class="btn btn-outline-secondary">
            <i class="bi bi-arrow-left me-2"></i>Back to List
        </a>
    </div>
</div>

<!-- Alerts -->
<c:if test="${param.success == 'status_updated'}">
    <div class="alert alert-success alert-dismissible fade show">
        <i class="bi bi-check-circle-fill me-2"></i>Status updated successfully!
        <button type="button" class="btn-close" data-bs-dismiss="alert"></button>
    </div>
</c:if>
<c:if test="${param.error == 'update_failed'}">
    <div class="alert alert-danger alert-dismissible fade show">
        <i class="bi bi-x-circle-fill me-2"></i>Failed to update status. Please try again.
        <button type="button" class="btn-close" data-bs-dismiss="alert"></button>
    </div>
</c:if>
<c:if test="${param.error == 'invalid_status'}">
    <div class="alert alert-warning alert-dismissible fade show">
        <i class="bi bi-exclamation-triangle-fill me-2"></i>Invalid status value submitted.
        <button type="button" class="btn-close" data-bs-dismiss="alert"></button>
    </div>
</c:if>
<c:if test="${param.success == 'assigned'}">
    <div class="alert alert-success alert-dismissible fade show">
        <i class="bi bi-check-circle-fill me-2"></i>Complaint assigned successfully!
        <button type="button" class="btn-close" data-bs-dismiss="alert"></button>
    </div>
</c:if>
<c:if test="${param.success == 'comment_added'}">
    <div class="alert alert-success alert-dismissible fade show">
        <i class="bi bi-check-circle-fill me-2"></i>Comment added successfully!
        <button type="button" class="btn-close" data-bs-dismiss="alert"></button>
    </div>
</c:if>

<div class="row g-4">

    <!-- LEFT: Complaint Info + Comments -->
    <div class="col-12 col-lg-8">

        <div class="card border-0 shadow-sm mb-4">
            <div class="card-header bg-white py-3 d-flex justify-content-between align-items-center">
                <div>
                    <span class="badge bg-secondary me-2">${complaint.complaintId}</span>
                    <h5 class="d-inline fw-bold">${complaint.title}</h5>
                </div>
                <c:choose>
                    <c:when test="${complaint.status == 'PENDING'}"><span class="badge status-pending fs-6">⏳ Pending</span></c:when>
                    <c:when test="${complaint.status == 'IN_PROGRESS'}"><span class="badge status-progress fs-6">🔄 In Progress</span></c:when>
                    <c:when test="${complaint.status == 'RESOLVED'}"><span class="badge status-resolved fs-6">✅ Resolved</span></c:when>
                    <c:otherwise><span class="badge status-rejected fs-6">❌ Rejected</span></c:otherwise>
                </c:choose>
            </div>

            <div class="card-body p-4">
                <!-- Status Timeline -->
                <div class="mb-4">
                    <div class="status-timeline d-flex justify-content-between align-items-center position-relative">
                        <div class="status-line"></div>
                        <div class="status-step">
                            <div class="step-dot ${complaint.status == 'PENDING' || complaint.status == 'IN_PROGRESS' || complaint.status == 'RESOLVED' ? 'done' : ''}"></div>
                            <small>Pending</small>
                        </div>
                        <div class="status-step">
                            <div class="step-dot ${complaint.status == 'IN_PROGRESS' || complaint.status == 'RESOLVED' ? 'done' : ''}"></div>
                            <small>In Progress</small>
                        </div>
                        <div class="status-step">
                            <div class="step-dot ${complaint.status == 'RESOLVED' ? 'done' : ''}"></div>
                            <small>Resolved</small>
                        </div>
                    </div>
                </div>

                <!-- Description -->
                <div class="mb-4">
                    <h6 class="fw-bold text-muted small text-uppercase mb-2">Description</h6>
                    <p class="mb-0">${complaint.description}</p>
                </div>

                <!-- Meta Info -->
                <div class="row g-3 mb-3">
                    <div class="col-sm-6 col-md-3">
                        <small class="text-muted d-block">Category</small>
                        <span class="badge bg-light text-dark border text-capitalize">${complaint.category}</span>
                    </div>
                    <div class="col-sm-6 col-md-3">
                        <small class="text-muted d-block">Priority</small>
                        <c:choose>
                            <c:when test="${complaint.priority == 'high'}"><span class="badge bg-danger">🔴 High</span></c:when>
                            <c:when test="${complaint.priority == 'medium'}"><span class="badge bg-warning text-dark">🟡 Medium</span></c:when>
                            <c:otherwise><span class="badge bg-success">🟢 Low</span></c:otherwise>
                        </c:choose>
                    </div>
                    <div class="col-sm-6 col-md-3">
                        <small class="text-muted d-block">Location</small>
                        <span>${not empty complaint.location ? complaint.location : 'N/A'}</span>
                    </div>
                    <div class="col-sm-6 col-md-3">
                        <small class="text-muted d-block">Submitted By</small>
                        <span>${complaint.userName}</span>
                    </div>
                </div>

                <div class="row g-3">
                    <div class="col-sm-6">
                        <small class="text-muted d-block">Created At</small>
                        <fmt:formatDate value="${complaint.createdAt}" pattern="dd MMM yyyy, hh:mm a"/>
                    </div>
                    <div class="col-sm-6">
                        <small class="text-muted d-block">Last Updated</small>
                        <fmt:formatDate value="${complaint.updatedAt}" pattern="dd MMM yyyy, hh:mm a"/>
                    </div>
                </div>

                <c:if test="${not empty complaint.filePath}">
                    <div class="mt-3 p-3 bg-light rounded">
                        <i class="bi bi-paperclip me-2"></i>
                        <a href="${pageContext.request.contextPath}/${complaint.filePath}" target="_blank">
                            View Attached File
                        </a>
                    </div>
                </c:if>
            </div>
        </div>

        <!-- Comments Section -->
        <div class="card border-0 shadow-sm">
            <div class="card-header bg-white py-3">
                <h6 class="mb-0 fw-bold">
                    <i class="bi bi-chat-dots-fill text-primary me-2"></i>
                    Comments (${fn:length(complaint.comments)})
                </h6>
            </div>
            <div class="card-body p-4">

                <c:choose>
                    <c:when test="${empty complaint.comments}">
                        <p class="text-muted text-center py-3">
                            <i class="bi bi-chat-square me-2"></i>No comments yet. Be the first to comment!
                        </p>
                    </c:when>
                    <c:otherwise>
                        <div class="comments-list mb-4">
                            <c:forEach var="comment" items="${complaint.comments}">
                                <div class="comment-item d-flex gap-3 mb-3">
                                    <div><i class="bi bi-person-circle fs-4 text-secondary"></i></div>
                                    <div class="flex-grow-1">
                                        <div class="d-flex justify-content-between align-items-center mb-1">
                                            <strong class="small">${comment.userName}</strong>
                                            <small class="text-muted">
                                                <fmt:formatDate value="${comment.timestamp}" pattern="dd MMM yyyy, hh:mm a"/>
                                            </small>
                                        </div>
                                        <p class="mb-0 comment-text">${comment.message}</p>
                                    </div>
                                </div>
                            </c:forEach>
                        </div>
                    </c:otherwise>
                </c:choose>

                <!-- Add Comment -->
                <div class="add-comment-section border-top pt-4">
                    <h6 class="fw-bold mb-3">Add a Comment</h6>
                    <form action="${pageContext.request.contextPath}/addComment" method="POST">
                        <input type="hidden" name="complaintId" value="${complaint.id}">
                        <div class="mb-3">
                            <textarea class="form-control" name="message" rows="3"
                                      placeholder="Write your comment or resolution note here..."
                                      maxlength="1000" required></textarea>
                        </div>
                        <button type="submit" class="btn btn-primary">
                            <i class="bi bi-send-fill me-2"></i>Post Comment
                        </button>
                    </form>
                </div>
            </div>
        </div>
    </div>

    <!-- RIGHT: Actions Panel -->
    <div class="col-12 col-lg-4">

        <!-- Assignment Card -->
        <div class="card border-0 shadow-sm mb-4">
            <div class="card-header bg-white py-3">
                <h6 class="mb-0 fw-bold"><i class="bi bi-person-badge-fill text-primary me-2"></i>Assignment</h6>
            </div>
            <div class="card-body">
                <c:choose>
                    <c:when test="${not empty complaint.assignedStaffName}">
                        <div class="d-flex align-items-center gap-2">
                            <i class="bi bi-person-check-fill text-success fs-4"></i>
                            <div>
                                <div class="fw-semibold">${complaint.assignedStaffName}</div>
                                <small class="text-muted">Assigned Staff</small>
                            </div>
                        </div>
                    </c:when>
                    <c:otherwise>
                        <p class="text-muted mb-0"><i class="bi bi-person-dash me-2"></i>Not yet assigned</p>
                    </c:otherwise>
                </c:choose>
            </div>
        </div>

        <!-- ADMIN Actions -->
        <% if ("ADMIN".equals(role2)) { %>
        <div class="card border-0 shadow-sm mb-4">
            <div class="card-header bg-white py-3">
                <h6 class="mb-0 fw-bold"><i class="bi bi-gear-fill text-warning me-2"></i>Admin Actions</h6>
            </div>
            <div class="card-body">
                <!-- Assign to Staff -->
                <form action="${pageContext.request.contextPath}/assignComplaint" method="POST" class="mb-4">
                    <input type="hidden" name="complaintId" value="${complaint.id}">
                    <label class="form-label fw-semibold small">Assign to Staff</label>
                    <select class="form-select form-select-sm mb-2" name="staffId" required>
                        <option value="">-- Select Staff --</option>
                        <c:forEach var="staff" items="${allStaff}">
                            <option value="${staff.id}" ${staff.id == complaint.assignedStaffId ? 'selected' : ''}>
                                ${staff.name}
                            </option>
                        </c:forEach>
                    </select>
                    <button type="submit" class="btn btn-warning btn-sm w-100">
                        <i class="bi bi-person-fill-up me-2"></i>Assign
                    </button>
                </form>

                <!-- Update Status -->
                <form action="${pageContext.request.contextPath}/updateStatus" method="POST">
                    <input type="hidden" name="complaintId" value="${complaint.id}">
                    <label class="form-label fw-semibold small">Update Status</label>
                    <select class="form-select form-select-sm mb-2" name="status" required>
                        <option value="PENDING"     ${complaint.status == 'PENDING'     ? 'selected' : ''}>⏳ Pending</option>
                        <option value="IN_PROGRESS" ${complaint.status == 'IN_PROGRESS' ? 'selected' : ''}>🔄 In Progress</option>
                        <option value="RESOLVED"    ${complaint.status == 'RESOLVED'    ? 'selected' : ''}>✅ Resolved</option>
                        <option value="REJECTED"    ${complaint.status == 'REJECTED'    ? 'selected' : ''}>❌ Rejected</option>
                    </select>
                    <button type="submit" class="btn btn-primary btn-sm w-100">
                        <i class="bi bi-arrow-repeat me-2"></i>Update Status
                    </button>
                </form>
            </div>
        </div>
        <% } %>

        <!-- STAFF Actions -->
        <% if ("STAFF".equals(role2)) { %>
        <div class="card border-0 shadow-sm mb-4">
            <div class="card-header bg-white py-3">
                <h6 class="mb-0 fw-bold"><i class="bi bi-tools text-info me-2"></i>Staff Actions</h6>
            </div>
            <div class="card-body">
                <form action="${pageContext.request.contextPath}/updateStatus" method="POST">
                    <input type="hidden" name="complaintId" value="${complaint.id}">
                    <label class="form-label fw-semibold small">Update Status</label>
                    <select class="form-select form-select-sm mb-2" name="status" required>
                        <option value="IN_PROGRESS" ${complaint.status == 'IN_PROGRESS' ? 'selected' : ''}>🔄 In Progress</option>
                        <option value="RESOLVED"    ${complaint.status == 'RESOLVED'    ? 'selected' : ''}>✅ Resolved</option>
                    </select>
                    <button type="submit" class="btn btn-info btn-sm w-100 text-white">
                        <i class="bi bi-arrow-repeat me-2"></i>Update Status
                    </button>
                </form>
            </div>
        </div>
        <% } %>

    </div>
</div>

<%@ include file="footer.jsp" %>
