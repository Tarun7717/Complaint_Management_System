<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c"   uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<%@ include file="header.jsp" %>

<div class="row mb-4">
    <div class="col">
        <h4 class="fw-bold">
            <i class="bi bi-house-fill text-primary me-2"></i>My Dashboard
        </h4>
        <p class="text-muted mb-0">Welcome back, <strong>${sessionScope.userName}</strong>! Here's your complaint overview.</p>
    </div>
    <div class="col-auto">
        <a href="${pageContext.request.contextPath}/complaint" class="btn btn-primary">
            <i class="bi bi-plus-circle-fill me-2"></i>New Complaint
        </a>
    </div>
</div>

<c:if test="${param.error == 'unauthorized'}">
    <div class="alert alert-warning alert-dismissible fade show">
        <i class="bi bi-exclamation-triangle-fill me-2"></i>You are not authorized to access that page.
        <button type="button" class="btn-close" data-bs-dismiss="alert"></button>
    </div>
</c:if>

<!-- ===== STAT CARDS ===== -->
<div class="row g-4 mb-5">
    <div class="col-12 col-sm-6 col-xl-3">
        <div class="stat-card card border-0 shadow-sm h-100">
            <div class="card-body d-flex align-items-center gap-3">
                <div class="stat-icon bg-primary-subtle text-primary">
                    <i class="bi bi-clipboard2-fill"></i>
                </div>
                <div>
                    <div class="stat-number">${total}</div>
                    <div class="stat-label">Total Complaints</div>
                </div>
            </div>
        </div>
    </div>
    <div class="col-12 col-sm-6 col-xl-3">
        <div class="stat-card card border-0 shadow-sm h-100">
            <div class="card-body d-flex align-items-center gap-3">
                <div class="stat-icon bg-warning-subtle text-warning">
                    <i class="bi bi-hourglass-split"></i>
                </div>
                <div>
                    <div class="stat-number">${pending}</div>
                    <div class="stat-label">Pending</div>
                </div>
            </div>
        </div>
    </div>
    <div class="col-12 col-sm-6 col-xl-3">
        <div class="stat-card card border-0 shadow-sm h-100">
            <div class="card-body d-flex align-items-center gap-3">
                <div class="stat-icon bg-info-subtle text-info">
                    <i class="bi bi-arrow-repeat"></i>
                </div>
                <div>
                    <div class="stat-number">${inProgress}</div>
                    <div class="stat-label">In Progress</div>
                </div>
            </div>
        </div>
    </div>
    <div class="col-12 col-sm-6 col-xl-3">
        <div class="stat-card card border-0 shadow-sm h-100">
            <div class="card-body d-flex align-items-center gap-3">
                <div class="stat-icon bg-success-subtle text-success">
                    <i class="bi bi-check-circle-fill"></i>
                </div>
                <div>
                    <div class="stat-number">${resolved}</div>
                    <div class="stat-label">Resolved</div>
                </div>
            </div>
        </div>
    </div>
</div>

<!-- ===== RECENT COMPLAINTS TABLE ===== -->
<div class="card border-0 shadow-sm">
    <div class="card-header bg-white d-flex justify-content-between align-items-center py-3">
        <h6 class="mb-0 fw-bold"><i class="bi bi-clock-history me-2 text-primary"></i>Recent Complaints</h6>
        <a href="${pageContext.request.contextPath}/viewComplaints" class="btn btn-sm btn-outline-primary">
            View All <i class="bi bi-arrow-right ms-1"></i>
        </a>
    </div>
    <div class="card-body p-0">
        <c:choose>
            <c:when test="${empty complaints}">
                <div class="empty-state text-center py-5">
                    <i class="bi bi-inbox fs-1 text-muted"></i>
                    <p class="text-muted mt-2">No complaints submitted yet.</p>
                    <a href="${pageContext.request.contextPath}/complaint" class="btn btn-primary btn-sm">
                        Submit Your First Complaint
                    </a>
                </div>
            </c:when>
            <c:otherwise>
                <div class="table-responsive">
                    <table class="table table-hover align-middle mb-0">
                        <thead class="table-light">
                            <tr>
                                <th>ID</th>
                                <th>Title</th>
                                <th>Category</th>
                                <th>Priority</th>
                                <th>Status</th>
                                <th>Date</th>
                                <th>Action</th>
                            </tr>
                        </thead>
                        <tbody>
                            <c:forEach var="c" items="${complaints}">
                                <tr>
                                    <td><span class="badge bg-secondary">${c.complaintId}</span></td>
                                    <td class="fw-semibold">${c.title}</td>
                                    <td><span class="badge bg-light text-dark border text-capitalize">${c.category}</span></td>
                                    <td>
                                        <c:choose>
                                            <c:when test="${c.priority == 'high'}"><span class="badge bg-danger">High</span></c:when>
                                            <c:when test="${c.priority == 'medium'}"><span class="badge bg-warning text-dark">Medium</span></c:when>
                                            <c:otherwise><span class="badge bg-success">Low</span></c:otherwise>
                                        </c:choose>
                                    </td>
                                    <td>
                                        <c:choose>
                                            <c:when test="${c.status == 'PENDING'}"><span class="badge status-pending">Pending</span></c:when>
                                            <c:when test="${c.status == 'IN_PROGRESS'}"><span class="badge status-progress">In Progress</span></c:when>
                                            <c:when test="${c.status == 'RESOLVED'}"><span class="badge status-resolved">Resolved</span></c:when>
                                            <c:otherwise><span class="badge status-rejected">Rejected</span></c:otherwise>
                                        </c:choose>
                                    </td>
                                    <td class="text-muted small">
                                        <fmt:formatDate value="${c.createdAt}" pattern="dd MMM yyyy"/>
                                    </td>
                                    <td>
                                        <a href="${pageContext.request.contextPath}/complaintDetails?id=${c.id}"
                                           class="btn btn-sm btn-outline-primary">
                                            <i class="bi bi-eye-fill"></i> View
                                        </a>
                                    </td>
                                </tr>
                            </c:forEach>
                        </tbody>
                    </table>
                </div>
            </c:otherwise>
        </c:choose>
    </div>
</div>

<%@ include file="footer.jsp" %>
