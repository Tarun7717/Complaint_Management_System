<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ include file="header.jsp" %>

<div class="row mb-4">
    <div class="col">
        <h4 class="fw-bold">
            <i class="bi bi-plus-circle-fill text-primary me-2"></i>Submit New Complaint
        </h4>
        <p class="text-muted mb-0">Fill in the details below. All fields marked * are required.</p>
    </div>
    <div class="col-auto">
        <a href="${pageContext.request.contextPath}/viewComplaints" class="btn btn-outline-secondary">
            <i class="bi bi-arrow-left me-2"></i>Back
        </a>
    </div>
</div>

<c:if test="${not empty error}">
    <div class="alert alert-danger alert-dismissible fade show">
        <i class="bi bi-exclamation-triangle-fill me-2"></i>${error}
        <button type="button" class="btn-close" data-bs-dismiss="alert"></button>
    </div>
</c:if>

<div class="row justify-content-center">
    <div class="col-12 col-lg-8">
        <div class="card border-0 shadow-sm">
            <div class="card-body p-4 p-md-5">

                <form action="${pageContext.request.contextPath}/complaint"
                      method="POST"
                      enctype="multipart/form-data"
                      novalidate
                      id="complaintForm">

                    <div class="mb-3">
                        <label for="title" class="form-label fw-semibold">
                            Complaint Title <span class="text-danger">*</span>
                        </label>
                        <input type="text" class="form-control" id="title" name="title"
                               placeholder="Brief title of your complaint" required maxlength="150">
                        <div class="form-text">Keep it short and descriptive (max 150 chars).</div>
                    </div>

                    <div class="mb-3">
                        <label for="description" class="form-label fw-semibold">
                            Description <span class="text-danger">*</span>
                        </label>
                        <textarea class="form-control" id="description" name="description"
                                  rows="5" placeholder="Describe your complaint in detail..." required></textarea>
                        <div class="form-text">Be as specific as possible to help us resolve faster.</div>
                    </div>

                    <div class="row g-3">
                        <div class="col-md-4">
                            <label for="category" class="form-label fw-semibold">
                                Category <span class="text-danger">*</span>
                            </label>
                            <select class="form-select" id="category" name="category" required>
                                <option value="" disabled selected>Select category</option>
                                <option value="college">🎓 College</option>
                                <option value="municipal">🏛️ Municipal</option>
                                <option value="corporate">🏢 Corporate</option>
                            </select>
                        </div>

                        <div class="col-md-4">
                            <label for="priority" class="form-label fw-semibold">
                                Priority <span class="text-danger">*</span>
                            </label>
                            <select class="form-select" id="priority" name="priority" required>
                                <option value="" disabled selected>Select priority</option>
                                <option value="low">🟢 Low</option>
                                <option value="medium">🟡 Medium</option>
                                <option value="high">🔴 High</option>
                            </select>
                        </div>

                        <div class="col-md-4">
                            <label for="location" class="form-label fw-semibold">Location</label>
                            <input type="text" class="form-control" id="location" name="location"
                                   placeholder="e.g., Block A, Room 201">
                        </div>
                    </div>

                    <div class="mb-4 mt-3">
                        <label for="file" class="form-label fw-semibold">
                            Attach File <span class="text-muted">(Optional)</span>
                        </label>
                        <input type="file" class="form-control" id="file" name="file"
                               accept=".jpg,.jpeg,.png,.pdf,.doc,.docx">
                        <div class="form-text">Accepted: JPG, PNG, PDF, DOC. Max size: 5MB.</div>
                    </div>

                    <div class="d-flex gap-3">
                        <button type="submit" class="btn btn-primary px-4 py-2 fw-semibold">
                            <i class="bi bi-send-fill me-2"></i>Submit Complaint
                        </button>
                        <a href="${pageContext.request.contextPath}/dashboard" class="btn btn-light px-4 py-2">
                            Cancel
                        </a>
                    </div>

                </form>
            </div>
        </div>
    </div>
</div>

<script>
    document.getElementById('complaintForm').addEventListener('submit', function (e) {
        const title = document.getElementById('title').value.trim();
        const desc  = document.getElementById('description').value.trim();
        const cat   = document.getElementById('category').value;
        const pri   = document.getElementById('priority').value;
        if (!title || !desc || !cat || !pri) {
            e.preventDefault();
            alert('Please fill in all required fields (marked with *).');
        }
    });
</script>

<%@ include file="footer.jsp" %>
