<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c"   uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<%@ include file="header.jsp" %>

<div class="row mb-4">
    <div class="col">
        <h4 class="fw-bold">
            <i class="bi bi-person-workspace text-info me-2"></i>Staff Dashboard
        </h4>
        <p class="text-muted mb-0">Complaints assigned to you, <strong>${sessionScope.userName}</strong>.</p>
    </div>
</div>

<div class="row g-4 mb-5">
    <div class="col-sm-6 col-md-4">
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
    <div class="col-sm-6 col-md-4">
        <div class="stat-card card border-0 shadow-sm h-100">
            <div class="card-body d-flex align-items-center gap-3">
                <div class="stat-icon bg-success-subtle text-success">
                    <i class="bi bi-check-circle-fill"></i>
                </div>
                <div>
                    <div class="stat-number">${resolved}</div>
                    <div class="stat-label">Resolved by Me</div>
                </div>
            </div>
        </div>
    </div>
</div>

<div class="card border-0 shadow-sm">
    <div class="card-header bg-white py-3">
        <h6 class="mb-0 fw-bold">
            <i class="bi bi-clipboard2-check-fill text-info me-2"></i>My Assigned Complaints
        </h6>
    </div>
    <div class="card-body p-0">
        <c:choose>
            <c:when test="${empty assignedComplaints}">
                <div class="empty-state text-center py-5">
                    <i class="bi bi-inbox fs-1 text-muted"></i>
                    <p class="text-muted mt-2">No complaints assigned to you yet.</p>
                </div>
            </c:when>
            <c:otherwise>
                <div class="table-responsive">
                    <table class="table table-hover align-middle mb-0">
                        <thead class="table-light">
                            <tr>
                                <th>ID</th><th>Title</th><th>Category</th>
                                <th>Priority</th><th>Status</th><th>Submitted By</th>
                                <th>Date</th><th>Action</th>
                            </tr>
                        </thead>
                        <tbody>
                            <c:forEach var="c" items="${assignedComplaints}">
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
                                    <td>${c.userName}</td>
                                    <td class="text-muted small">
                                        <fmt:formatDate value="${c.createdAt}" pattern="dd MMM yyyy"/>
                                    </td>
                                    <td>
                                        <a href="${pageContext.request.contextPath}/complaintDetails?id=${c.id}"
                                           class="btn btn-sm btn-outline-info">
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
