/**
 * CMS - Complaint Management System
 * Main JavaScript File
 */

document.addEventListener('DOMContentLoaded', function () {

    // ============================================================
    // Auto-dismiss alerts after 5 seconds
    // ============================================================
    const alerts = document.querySelectorAll('.alert-dismissible');
    alerts.forEach(function (alert) {
        setTimeout(function () {
            const bsAlert = bootstrap.Alert.getOrCreateInstance(alert);
            bsAlert.close();
        }, 5000);
    });

    // ============================================================
    // Highlight current nav link based on URL
    // ============================================================
    const navLinks = document.querySelectorAll('.navbar-nav .nav-link');
    const currentPath = window.location.pathname;
    navLinks.forEach(function (link) {
        const href = link.getAttribute('href');
        if (href && href !== '#' && currentPath.includes(href)) {
            link.classList.add('active');
        }
    });

    // ============================================================
    // Confirm before status update (admin/staff forms)
    // ============================================================
    const statusForms = document.querySelectorAll('form[action*="updateStatus"]');
    statusForms.forEach(function (form) {
        form.addEventListener('submit', function (e) {
            const status = form.querySelector('select[name="status"]').value;
            if (!confirm('Are you sure you want to update the status to: ' + status + '?')) {
                e.preventDefault();
            }
        });
    });

    // ============================================================
    // Confirm before assignment
    // ============================================================
    const assignForms = document.querySelectorAll('form[action*="assignComplaint"]');
    assignForms.forEach(function (form) {
        form.addEventListener('submit', function (e) {
            const staffSelect = form.querySelector('select[name="staffId"]');
            if (!staffSelect.value) {
                e.preventDefault();
                alert('Please select a staff member to assign.');
                return;
            }
            const staffName = staffSelect.options[staffSelect.selectedIndex].text;
            if (!confirm('Assign this complaint to ' + staffName + '?')) {
                e.preventDefault();
            }
        });
    });

    // ============================================================
    // Character counter for description textarea
    // ============================================================
    const descTextarea = document.getElementById('description');
    if (descTextarea) {
        const counter = document.createElement('div');
        counter.className = 'form-text text-end';
        counter.textContent = '0 / 2000 characters';
        descTextarea.parentNode.appendChild(counter);
        descTextarea.addEventListener('input', function () {
            const len = descTextarea.value.length;
            counter.textContent = len + ' / 2000 characters';
            counter.style.color = len > 1800 ? '#dc3545' : '#6c757d';
        });
    }

    // ============================================================
    // File size validation (5MB limit)
    // ============================================================
    const fileInput = document.getElementById('file');
    if (fileInput) {
        fileInput.addEventListener('change', function () {
            const file = this.files[0];
            if (file && file.size > 5 * 1024 * 1024) {
                alert('File size exceeds 5MB limit. Please choose a smaller file.');
                this.value = '';
            }
        });
    }

    // ============================================================
    // Bootstrap tooltips
    // ============================================================
    const tooltipTriggerList = document.querySelectorAll('[data-bs-toggle="tooltip"]');
    tooltipTriggerList.forEach(function (el) {
        new bootstrap.Tooltip(el);
    });

});
