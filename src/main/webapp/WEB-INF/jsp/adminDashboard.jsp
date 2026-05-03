<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c"   uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<%@ include file="header.jsp" %>

<div class="row mb-4 align-items-center">
    <div class="col">
        <h4 class="fw-bold">
            <i class="bi bi-speedometer2 text-warning me-2"></i>Admin Dashboard
        </h4>
        <p class="text-muted mb-0">System-wide overview and management of all complaints.</p>
    </div>
</div>

<!-- Alerts -->
<c:if test="${param.success == 'status_updated'}">
    <div class="alert alert-success alert-dismissible fade show mb-4">
        <i class="bi bi-check-circle-fill me-2"></i>Complaint status updated successfully.
        <button type="button" class="btn-close" data-bs-dismiss="alert"></button>
    </div>
</c:if>
<c:if test="${param.error != null}">
    <div class="alert alert-danger alert-dismissible fade show mb-4">
        <i class="bi bi-exclamation-triangle-fill me-2"></i>
        <c:choose>
            <c:when test="${param.error == 'update_failed'}">Failed to update status. Please try again.</c:when>
            <c:when test="${param.error == 'invalid_status'}">Invalid status value provided.</c:when>
            <c:otherwise>An error occurred. Please try again.</c:otherwise>
        </c:choose>
        <button type="button" class="btn-close" data-bs-dismiss="alert"></button>
    </div>
</c:if>

<!-- ===== STAT CARDS ===== -->
<div class="row g-4 mb-5">
    <div class="col-6 col-xl-2-4">
        <div class="stat-card card border-0 shadow-sm h-100">
            <div class="card-body text-center py-4">
                <div class="stat-icon mx-auto mb-2 bg-primary-subtle text-primary">
                    <i class="bi bi-clipboard2-fill"></i>
                </div>
                <div class="stat-number">${total}</div>
                <div class="stat-label">Total</div>
            </div>
        </div>
    </div>
    <div class="col-6 col-xl-2-4">
        <div class="stat-card card border-0 shadow-sm h-100">
            <div class="card-body text-center py-4">
                <div class="stat-icon mx-auto mb-2 bg-warning-subtle text-warning">
                    <i class="bi bi-hourglass-split"></i>
                </div>
                <div class="stat-number">${pending}</div>
                <div class="stat-label">Pending</div>
            </div>
        </div>
    </div>
    <div class="col-6 col-xl-2-4">
        <div class="stat-card card border-0 shadow-sm h-100">
            <div class="card-body text-center py-4">
                <div class="stat-icon mx-auto mb-2 bg-info-subtle text-info">
                    <i class="bi bi-arrow-repeat"></i>
                </div>
                <div class="stat-number">${inProgress}</div>
                <div class="stat-label">In Progress</div>
            </div>
        </div>
    </div>
    <div class="col-6 col-xl-2-4">
        <div class="stat-card card border-0 shadow-sm h-100">
            <div class="card-body text-center py-4">
                <div class="stat-icon mx-auto mb-2 bg-success-subtle text-success">
                    <i class="bi bi-check-circle-fill"></i>
                </div>
                <div class="stat-number">${resolved}</div>
                <div class="stat-label">Resolved</div>
            </div>
        </div>
    </div>
    <div class="col-6 col-xl-2-4">
        <div class="stat-card card border-0 shadow-sm h-100">
            <div class="card-body text-center py-4">
                <div class="stat-icon mx-auto mb-2 bg-danger-subtle text-danger">
                    <i class="bi bi-x-circle-fill"></i>
                </div>
                <div class="stat-number">${rejected}</div>
                <div class="stat-label">Rejected</div>
            </div>
        </div>
    </div>
</div>

<!-- ===== ALL COMPLAINTS TABLE ===== -->
<div class="card border-0 shadow-sm">
    <div class="card-header bg-white d-flex justify-content-between align-items-center py-3">
        <h6 class="mb-0 fw-bold">
            <i class="bi bi-list-check me-2 text-primary"></i>All Complaints
        </h6>
        <span class="badge bg-secondary">${total} total</span>
    </div>
    <div class="card-body p-0">
        <c:choose>
            <c:when test="${empty allComplaints}">
                <div class="text-center py-5 text-muted">
                    <i class="bi bi-inbox fs-1"></i>
                    <p class="mt-2">No complaints found.</p>
                </div>
            </c:when>
            <c:otherwise>
                <div class="table-responsive">
                    <table class="table table-hover align-middle mb-0 small">
                        <thead class="table-light">
                            <tr>
                                <th>ID</th>
                                <th>Title</th>
                                <th>Category</th>
                                <th>Priority</th>
                                <th>Submitted By</th>
                                <th>Date</th>
                                <th>Current Status</th>
                                <th style="min-width:220px;">Update Status</th>
                                <th>View</th>
                            </tr>
                        </thead>
                        <tbody>
                            <c:forEach var="c" items="${allComplaints}">
                                <tr>
                                    <td><span class="badge bg-secondary">${c.complaintId}</span></td>
                                    <td class="fw-semibold" style="max-width:180px;">
                                        <span title="${c.title}">${c.title}</span>
                                    </td>
                                    <td><span class="badge bg-light text-dark border text-capitalize">${c.category}</span></td>
                                    <td>
                                        <c:choose>
                                            <c:when test="${c.priority == 'high'}"><span class="badge bg-danger">High</span></c:when>
                                            <c:when test="${c.priority == 'medium'}"><span class="badge bg-warning text-dark">Medium</span></c:when>
                                            <c:otherwise><span class="badge bg-success">Low</span></c:otherwise>
                                        </c:choose>
                                    </td>
                                    <td>${c.userName}</td>
                                    <td><fmt:formatDate value="${c.createdAt}" pattern="dd MMM yyyy"/></td>
                                    <td>
                                        <c:choose>
                                            <c:when test="${c.status == 'PENDING'}"><span class="badge status-pending">Pending</span></c:when>
                                            <c:when test="${c.status == 'IN_PROGRESS'}"><span class="badge status-progress">In Progress</span></c:when>
                                            <c:when test="${c.status == 'RESOLVED'}"><span class="badge status-resolved">Resolved</span></c:when>
                                            <c:otherwise><span class="badge status-rejected">Rejected</span></c:otherwise>
                                        </c:choose>
                                    </td>
                                    <td>
                                        <form action="${pageContext.request.contextPath}/updateStatus"
                                              method="POST" class="d-flex gap-2 align-items-center">
                                            <input type="hidden" name="complaintId" value="${c.id}"/>
                                            <select name="status" class="form-select form-select-sm" style="width:130px;">
                                                <option value="PENDING"     <c:if test="${c.status == 'PENDING'}">selected</c:if>>Pending</option>
                                                <option value="IN_PROGRESS" <c:if test="${c.status == 'IN_PROGRESS'}">selected</c:if>>In Progress</option>
                                                <option value="RESOLVED"    <c:if test="${c.status == 'RESOLVED'}">selected</c:if>>Resolved</option>
                                                <option value="REJECTED"    <c:if test="${c.status == 'REJECTED'}">selected</c:if>>Rejected</option>
                                            </select>
                                            <button type="submit" class="btn btn-sm btn-primary" title="Update Status">
                                                <i class="bi bi-check-lg"></i>
                                            </button>
                                        </form>
                                    </td>
                                    <td>
                                        <a href="${pageContext.request.contextPath}/complaintDetails?id=${c.id}"
                                           class="btn btn-sm btn-outline-secondary">
                                            <i class="bi bi-eye-fill"></i>
                                        </a>
                                    </td>
                                </tr>
                            </c:forEach>
                        </tbody>
                    </table>
                </div>

                <!-- Pagination -->
                <c:if test="${totalPages > 1}">
                    <div class="d-flex justify-content-center align-items-center py-3 gap-2">
                        <c:if test="${currentPage > 1}">
                            <a href="${pageContext.request.contextPath}/adminDashboard?page=${currentPage - 1}"
                               class="btn btn-sm btn-outline-primary">
                                <i class="bi bi-chevron-left"></i> Prev
                            </a>
                        </c:if>
                        <c:forEach begin="1" end="${totalPages}" var="p">
                            <a href="${pageContext.request.contextPath}/adminDashboard?page=${p}"
                               class="btn btn-sm ${p == currentPage ? 'btn-primary' : 'btn-outline-secondary'}">${p}</a>
                        </c:forEach>
                        <c:if test="${currentPage < totalPages}">
                            <a href="${pageContext.request.contextPath}/adminDashboard?page=${currentPage + 1}"
                               class="btn btn-sm btn-outline-primary">
                                Next <i class="bi bi-chevron-right"></i>
                            </a>
                        </c:if>
                    </div>
                </c:if>
            </c:otherwise>
        </c:choose>
    </div>
</div>

<%@ include file="footer.jsp" %>
