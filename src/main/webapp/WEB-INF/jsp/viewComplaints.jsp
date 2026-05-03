<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c"   uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<%@ include file="header.jsp" %>

<div class="row mb-4 align-items-center">
    <div class="col">
        <h4 class="fw-bold">
            <i class="bi bi-list-ul text-primary me-2"></i>
            <c:choose>
                <c:when test="${sessionScope.role == 'ADMIN'}">All Complaints</c:when>
                <c:otherwise>My Complaints</c:otherwise>
            </c:choose>
        </h4>
    </div>
    <c:if test="${sessionScope.role == 'USER'}">
        <div class="col-auto">
            <a href="${pageContext.request.contextPath}/complaint" class="btn btn-primary">
                <i class="bi bi-plus-circle-fill me-2"></i>New Complaint
            </a>
        </div>
    </c:if>
</div>

<c:if test="${param.success == 'added'}">
    <div class="alert alert-success alert-dismissible fade show">
        <i class="bi bi-check-circle-fill me-2"></i>Complaint submitted successfully!
        <button type="button" class="btn-close" data-bs-dismiss="alert"></button>
    </div>
</c:if>

<!-- ===== SEARCH & FILTER ===== -->
<div class="card border-0 shadow-sm mb-4">
    <div class="card-body p-3">
        <form action="${pageContext.request.contextPath}/viewComplaints" method="GET" class="row g-2 align-items-end">
            <div class="col-12 col-md-4">
                <label class="form-label small fw-semibold mb-1">Search</label>
                <div class="input-group">
                    <span class="input-group-text"><i class="bi bi-search"></i></span>
                    <input type="text" class="form-control" name="keyword"
                           placeholder="Search title or description..." value="${keyword}">
                </div>
            </div>
            <div class="col-6 col-md-2">
                <label class="form-label small fw-semibold mb-1">Status</label>
                <select class="form-select" name="status">
                    <option value="">All Status</option>
                    <option value="PENDING"     ${filterStatus == 'PENDING'     ? 'selected' : ''}>Pending</option>
                    <option value="IN_PROGRESS" ${filterStatus == 'IN_PROGRESS' ? 'selected' : ''}>In Progress</option>
                    <option value="RESOLVED"    ${filterStatus == 'RESOLVED'    ? 'selected' : ''}>Resolved</option>
                    <option value="REJECTED"    ${filterStatus == 'REJECTED'    ? 'selected' : ''}>Rejected</option>
                </select>
            </div>
            <div class="col-6 col-md-2">
                <label class="form-label small fw-semibold mb-1">Category</label>
                <select class="form-select" name="category">
                    <option value="">All Categories</option>
                    <option value="college"   ${filterCategory == 'college'   ? 'selected' : ''}>College</option>
                    <option value="municipal" ${filterCategory == 'municipal' ? 'selected' : ''}>Municipal</option>
                    <option value="corporate" ${filterCategory == 'corporate' ? 'selected' : ''}>Corporate</option>
                </select>
            </div>
            <div class="col-6 col-md-2">
                <label class="form-label small fw-semibold mb-1">Priority</label>
                <select class="form-select" name="priority">
                    <option value="">All Priorities</option>
                    <option value="high"   ${filterPriority == 'high'   ? 'selected' : ''}>High</option>
                    <option value="medium" ${filterPriority == 'medium' ? 'selected' : ''}>Medium</option>
                    <option value="low"    ${filterPriority == 'low'    ? 'selected' : ''}>Low</option>
                </select>
            </div>
            <div class="col-6 col-md-2 d-flex gap-2">
                <button type="submit" class="btn btn-primary flex-fill">
                    <i class="bi bi-funnel-fill"></i> Filter
                </button>
                <a href="${pageContext.request.contextPath}/viewComplaints" class="btn btn-light">
                    <i class="bi bi-x-circle"></i>
                </a>
            </div>
        </form>
    </div>
</div>

<!-- ===== COMPLAINTS TABLE ===== -->
<div class="card border-0 shadow-sm">
    <div class="card-body p-0">
        <c:choose>
            <c:when test="${empty complaints}">
                <div class="empty-state text-center py-5">
                    <i class="bi bi-search fs-1 text-muted"></i>
                    <p class="text-muted mt-3">No complaints found matching your criteria.</p>
                    <a href="${pageContext.request.contextPath}/viewComplaints" class="btn btn-outline-primary btn-sm">
                        Clear Filters
                    </a>
                </div>
            </c:when>
            <c:otherwise>
                <div class="table-responsive">
                    <table class="table table-hover align-middle mb-0">
                        <thead class="table-light">
                            <tr>
                                <th>Complaint ID</th>
                                <th>Title</th>
                                <th>Category</th>
                                <th>Priority</th>
                                <th>Status</th>
                                <c:if test="${sessionScope.role == 'ADMIN'}">
                                    <th>Submitted By</th>
                                    <th>Assigned To</th>
                                </c:if>
                                <th>Date</th>
                                <th>Action</th>
                            </tr>
                        </thead>
                        <tbody>
                            <c:forEach var="c" items="${complaints}">
                                <tr>
                                    <td><span class="badge bg-secondary">${c.complaintId}</span></td>
                                    <td>
                                        <div class="fw-semibold">${c.title}</div>
                                        <small class="text-muted">${c.location}</small>
                                    </td>
                                    <td><span class="badge bg-light text-dark border text-capitalize">${c.category}</span></td>
                                    <td>
                                        <c:choose>
                                            <c:when test="${c.priority == 'high'}"><span class="badge bg-danger">🔴 High</span></c:when>
                                            <c:when test="${c.priority == 'medium'}"><span class="badge bg-warning text-dark">🟡 Medium</span></c:when>
                                            <c:otherwise><span class="badge bg-success">🟢 Low</span></c:otherwise>
                                        </c:choose>
                                    </td>
                                    <td>
                                        <c:choose>
                                            <c:when test="${c.status == 'PENDING'}"><span class="badge status-pending">⏳ Pending</span></c:when>
                                            <c:when test="${c.status == 'IN_PROGRESS'}"><span class="badge status-progress">🔄 In Progress</span></c:when>
                                            <c:when test="${c.status == 'RESOLVED'}"><span class="badge status-resolved">✅ Resolved</span></c:when>
                                            <c:otherwise><span class="badge status-rejected">❌ Rejected</span></c:otherwise>
                                        </c:choose>
                                    </td>
                                    <c:if test="${sessionScope.role == 'ADMIN'}">
                                        <td class="small">${c.userName}</td>
                                        <td class="small">
                                            <c:choose>
                                                <c:when test="${not empty c.assignedStaffName}">
                                                    <span class="text-success fw-semibold">${c.assignedStaffName}</span>
                                                </c:when>
                                                <c:otherwise><span class="text-muted">Unassigned</span></c:otherwise>
                                            </c:choose>
                                        </td>
                                    </c:if>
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

<!-- ===== PAGINATION ===== -->
<c:if test="${totalPages > 1}">
    <nav class="mt-4">
        <ul class="pagination justify-content-center">
            <li class="page-item ${currentPage == 1 ? 'disabled' : ''}">
                <a class="page-link"
                   href="?page=${currentPage - 1}&keyword=${keyword}&status=${filterStatus}&category=${filterCategory}&priority=${filterPriority}">
                    <i class="bi bi-chevron-left"></i>
                </a>
            </li>
            <c:forEach begin="1" end="${totalPages}" var="p">
                <li class="page-item ${p == currentPage ? 'active' : ''}">
                    <a class="page-link"
                       href="?page=${p}&keyword=${keyword}&status=${filterStatus}&category=${filterCategory}&priority=${filterPriority}">
                        ${p}
                    </a>
                </li>
            </c:forEach>
            <li class="page-item ${currentPage == totalPages ? 'disabled' : ''}">
                <a class="page-link"
                   href="?page=${currentPage + 1}&keyword=${keyword}&status=${filterStatus}&category=${filterCategory}&priority=${filterPriority}">
                    <i class="bi bi-chevron-right"></i>
                </a>
            </li>
        </ul>
    </nav>
</c:if>

<%@ include file="footer.jsp" %>
