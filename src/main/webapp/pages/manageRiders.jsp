<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>RideEasy - Manage Riders</title>
    <link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css" rel="stylesheet">
    <link href="https://fonts.googleapis.com/css2?family=Inter:wght@300;400;500;600;700&display=swap" rel="stylesheet">
    <style>
        /* Color Palette */
        :root {
            --primary: #1E3A8A;        /* Deep Professional Blue */
            --primary-light: #3B82F6;   /* Lighter Blue for Accents */
            --secondary: #10B981;       /* Emerald Green for Success */
            --accent: #F59E0B;          /* Amber for Highlights */
            --bg-light: #F3F4F6;        /* Light Gray Background */
            --text-dark: #111827;       /* Dark Gray Text */
            --card-bg: #FFFFFF;         /* White Card Background */
            --shadow: 0 4px 12px rgba(0, 0, 0, 0.05);
            --hover-bg: #E5E7EB;        /* Light Hover Gray */
            --danger: #EF4444;          /* Red for Errors */
            --border-radius: 12px;
            --gradient: linear-gradient(135deg, var(--primary), var(--primary-light));
        }

        /* Base Styles */
        * { margin: 0; padding: 0; box-sizing: border-box; }
        body {
            font-family: 'Inter', sans-serif;
            background: var(--bg-light);
            color: var(--text-dark);
            line-height: 1.6;
            display: flex;
            min-height: 100vh;
            overflow-x: hidden;
        }

        /* Sidebar */
        .sidebar {
            width: 280px;
            background: var(--primary);
            height: 100vh;
            position: fixed;
            padding: 1.5rem;
            transition: width 0.3s ease, transform 0.3s ease;
            color: #FFFFFF;
            box-shadow: var(--shadow);
        }
        .sidebar.collapsed {
            width: 80px;
            padding: 1.5rem 0.8rem;
        }
        .sidebar .logo {
            font-size: 1.7rem;
            font-weight: 600;
            display: flex;
            align-items: center;
            gap: 0.8rem;
            margin-bottom: 2rem;
        }
        .sidebar.collapsed .logo span { display: none; }
        .sidebar ul { list-style: none; }
        .sidebar ul li a {
            color: #FFFFFF;
            text-decoration: none;
            display: flex;
            align-items: center;
            gap: 0.8rem;
            padding: 0.8rem 1rem;
            border-radius: 8px;
            transition: background 0.3s ease, transform 0.2s ease;
            font-size: 0.95rem;
            font-weight: 500;
        }
        .sidebar ul li a:hover,
        .sidebar ul li a.active {
            background: var(--primary-light);
            transform: translateX(3px);
        }
        .sidebar.collapsed ul li a span { display: none; }
        .toggle-btn {
            background: none;
            border: none;
            color: #FFFFFF;
            font-size: 1.3rem;
            cursor: pointer;
            position: absolute;
            top: 1.5rem;
            right: 1.5rem;
            transition: transform 0.3s ease;
        }
        .toggle-btn:hover { transform: rotate(90deg); }

        /* Main Content */
        .main-content {
            margin-left: 280px;
            flex: 1;
            padding: 2rem;
            transition: margin-left 0.3s ease;
        }
        .main-content.expanded { margin-left: 80px; }

        /* Header */
        .header {
            background: var(--gradient);
            padding: 1.5rem 2rem;
            border-radius: var(--border-radius);
            color: #FFFFFF;
            display: flex;
            justify-content: space-between;
            align-items: center;
            box-shadow: var(--shadow);
            margin-bottom: 2rem;
        }
        .header h1 {
            font-size: 1.8rem;
            font-weight: 600;
        }
        .user-menu {
            position: relative;
            display: flex;
            align-items: center;
            gap: 1rem;
        }
        .user-menu .avatar {
            width: 40px;
            height: 40px;
            border-radius: 50%;
            background: var(--primary-light);
            display: flex;
            align-items: center;
            justify-content: center;
            font-size: 1.2rem;
            font-weight: 500;
        }
        .logout-btn {
            background: var(--accent);
            color: #FFFFFF;
            border: none;
            padding: 0.6rem 1.5rem;
            border-radius: 20px;
            cursor: pointer;
            font-size: 0.9rem;
            font-weight: 500;
            transition: background 0.3s ease, transform 0.2s ease;
        }
        .logout-btn:hover {
            background: #D97706;
            transform: scale(1.03);
        }

        /* Table Section */
        .table-section {
            background: var(--card-bg);
            padding: 2rem;
            border-radius: var(--border-radius);
            box-shadow: var(--shadow);
        }
        .table-header {
            display: flex;
            justify-content: space-between;
            align-items: center;
            margin-bottom: 2rem;
        }
        .table-header h2 {
            font-size: 1.6rem;
            font-weight: 600;
            color: var(--primary);
        }
        .table-actions {
            display: flex;
            gap: 1rem;
            align-items: center;
        }
        .search-bar {
            background: #FFFFFF;
            border: 1px solid #E2E8F0;
            border-radius: 10px;
            padding: 0.5rem 1rem;
            display: flex;
            align-items: center;
            transition: border-color 0.3s ease;
        }
        .search-bar:focus-within {
            border-color: var(--primary);
            box-shadow: 0 0 8px rgba(59, 130, 246, 0.2);
        }
        .search-bar input {
            border: none;
            padding: 0.5rem;
            font-size: 0.95rem;
            width: 220px;
            background: transparent;
        }
        .search-bar input:focus { outline: none; }
        .search-bar i { color: var(--text-dark); }
        .add-btn {
            padding: 0.7rem 1.5rem;
            background: var(--secondary);
            color: #FFFFFF;
            border: none;
            border-radius: 10px;
            cursor: pointer;
            display: flex;
            align-items: center;
            gap: 0.5rem;
            font-weight: 500;
            transition: all 0.3s ease;
        }
        .add-btn:hover {
            background: #059669;
            transform: translateY(-2px);
        }

        /* Data Table */
        .data-table {
            width: 100%;
            border-collapse: separate;
            border-spacing: 0;
        }
        .data-table th,
        .data-table td {
            padding: 1.25rem;
            text-align: left;
            border-bottom: 1px solid #EDF2F7;
        }
        .data-table th {
            background: var(--primary);
            color: #FFFFFF;
            font-weight: 600;
            position: sticky;
            top: 0;
            z-index: 10;
        }
        .data-table th:hover {
            background: var(--primary-light);
            cursor: pointer;
        }
        .data-table tr:hover { background: var(--hover-bg); }
        .action-btn {
            padding: 0.5rem 1rem;
            border: none;
            border-radius: 8px;
            cursor: pointer;
            transition: all 0.3s ease;
            font-size: 0.9rem;
            font-weight: 500;
        }
        .edit-btn { background: var(--primary-light); color: #FFFFFF; }
        .edit-btn:hover { background: #2563EB; transform: translateY(-2px); }
        .delete-btn { background: var(--danger); color: #FFFFFF; }
        .delete-btn:hover { background: #DC2626; transform: translateY(-2px); }

        /* Modal */
        .modal {
            display: none;
            position: fixed;
            top: 0;
            left: 0;
            width: 100%;
            height: 100%;
            background: rgba(0, 0, 0, 0.5);
            justify-content: center;
            align-items: center;
            z-index: 1000;
            animation: fadeIn 0.3s ease;
        }
        .modal-content {
            background: var(--card-bg);
            padding: 2rem;
            border-radius: var(--border-radius);
            width: 450px;
            max-width: 90%;
            box-shadow: var(--shadow);
            position: relative;
            animation: slideUp 0.3s ease;
        }
        .modal-content h2 {
            font-size: 1.5rem;
            margin-bottom: 1.5rem;
            color: var(--primary);
        }
        .modal-content form {
            display: flex;
            flex-direction: column;
            gap: 1rem;
        }
        .modal-content .form-group {
            display: flex;
            flex-direction: column;
            gap: 0.5rem;
        }
        .modal-content label {
            font-size: 0.9rem;
            font-weight: 500;
            color: var(--text-dark);
        }
        .modal-content input,
        .modal-content select {
            padding: 0.8rem;
            border: 1px solid #E2E8F0;
            border-radius: 8px;
            font-size: 1rem;
            transition: border-color 0.3s ease;
        }
        .modal-content input:focus,
        .modal-content select:focus {
            border-color: var(--primary);
            outline: none;
        }
        .modal-content .error {
            color: var(--danger);
            font-size: 0.85rem;
            display: none;
        }
        .modal-content .button-group {
            display: flex;
            gap: 1rem;
            margin-top: 1rem;
        }
        .modal-content button {
            padding: 0.8rem;
            border: none;
            border-radius: 8px;
            cursor: pointer;
            font-weight: 500;
            transition: all 0.3s ease;
        }
        .modal-content .submit-btn {
            background: var(--secondary);
            color: #FFFFFF;
            flex: 1;
        }
        .modal-content .submit-btn:hover { background: #059669; }
        .modal-content .cancel-btn {
            background: var(--hover-bg);
            color: var(--text-dark);
            flex: 1;
        }
        .modal-content .cancel-btn:hover { background: #D1D5DB; }
        .modal-content .delete-confirm-btn {
            background: var(--danger);
            color: #FFFFFF;
            flex: 1;
        }
        .modal-content .delete-confirm-btn:hover { background: #DC2626; }

        /* Notifications */
        .notification {
            padding: 1rem;
            border-radius: 8px;
            margin-bottom: 1.5rem;
            display: flex;
            align-items: center;
            gap: 0.8rem;
            font-weight: 500;
            font-size: 0.9rem;
            animation: slideIn 0.5s ease;
        }
        .error-message {
            background: #FEE2E2;
            color: var(--danger);
        }
        .success-message {
            background: #D1FAE5;
            color: var(--secondary);
        }

        /* Animations */
        @keyframes fadeIn {
            from { opacity: 0; }
            to { opacity: 1; }
        }
        @keyframes slideIn {
            from { transform: translateX(-20px); opacity: 0; }
            to { transform: translateX(0); opacity: 1; }
        }
        @keyframes slideUp {
            from { transform: translateY(20px); opacity: 0; }
            to { transform: translateY(0); opacity: 1; }
        }

        /* Responsive Design */
        @media (max-width: 768px) {
            .sidebar { width: 80px; }
            .sidebar .logo span,
            .sidebar ul li a span { display: none; }
            .main-content { margin-left: 80px; padding: 1rem; }
            .table-actions { flex-direction: column; align-items: flex-start; }
            .search-bar input { width: 100%; }
            .data-table th, .data-table td { padding: 0.8rem; font-size: 0.9rem; }
        }
        @media (max-width: 480px) {
            .header { flex-direction: column; gap: 1rem; text-align: center; }
            .user-menu { width: 100%; justify-content: center; }
            .logout-btn { width: 100%; text-align: center; }
            .modal-content { width: 95%; }
        }
    </style>
</head>
<body>
<%
    String username = (String) session.getAttribute("username");
    if (username == null || !"admin".equals(session.getAttribute("role"))) {
        response.sendRedirect(request.getContextPath() + "/pages/login.jsp?role=admin");
        return;
    }
%>
<div class="sidebar" id="sidebar">
    <button class="toggle-btn" onclick="toggleSidebar()"><i class="fas fa-bars"></i></button>
    <div class="logo"><i class="fas fa-taxi"></i><span>RideEasy</span></div>
    <ul>
        <li><a href="<%=request.getContextPath()%>/AdminServlet"><i class="fas fa-tachometer-alt"></i><span>Dashboard</span></a></li>
        <li><a href="<%=request.getContextPath()%>/ManageDriversServlet"><i class="fas fa-user-tie"></i><span>Manage Drivers</span></a></li>
        <li><a href="<%=request.getContextPath()%>/ManageRidersServlet" class="active"><i class="fas fa-users"></i><span>Manage Riders</span></a></li>
        <li><a href="<%=request.getContextPath()%>/ManageBookingsServlet"><i class="fas fa-car"></i><span>Manage Bookings</span></a></li>
        <li><a href="<%=request.getContextPath()%>/ManageVehiclesServlet"><i class="fas fa-car-side"></i><span>Manage Vehicles</span></a></li>

    </ul>
</div>

<div class="main-content" id="main-content">
    <div class="header">
        <h1>Manage Riders</h1>
        <div class="user-menu">
            <div class="avatar"><%= username.charAt(0) %></div>
            <form action="<%=request.getContextPath()%>/LogoutServlet" method="post">
                <button type="submit" class="logout-btn"><i class="fas fa-sign-out-alt"></i> Logout</button>
            </form>
        </div>
    </div>

    <c:if test="${not empty error}">
        <div class="notification error-message">
            <i class="fas fa-exclamation-circle"></i> <c:out value="${error}" />
        </div>
    </c:if>
    <c:if test="${not empty success}">
        <div class="notification success-message">
            <i class="fas fa-check-circle"></i> <c:out value="${success}" />
        </div>
    </c:if>

    <div class="table-section">
        <div class="table-header">
            <h2>Riders List</h2>
            <div class="table-actions">
                <div class="search-bar">
                    <input type="text" id="searchInput" placeholder="Search riders..." onkeyup="searchTable()">
                    <i class="fas fa-search"></i>
                </div>
                <button class="add-btn" onclick="openModal('addRiderModal')"><i class="fas fa-plus"></i> Add Rider</button>
            </div>
        </div>
        <table class="data-table" id="ridersTable">
            <thead>
            <tr>
                <th onclick="sortTable(0)">ID <i class="fas fa-sort"></i></th>
                <th onclick="sortTable(1)">Username <i class="fas fa-sort"></i></th>
                <th onclick="sortTable(2)">Email <i class="fas fa-sort"></i></th>
                <th onclick="sortTable(3)">Role <i class="fas fa-sort"></i></th>
                <th>Actions</th>
            </tr>
            </thead>
            <tbody id="ridersBody">
            <c:forEach var="rider" items="${riders}">
                <tr>
                    <td>${rider.riderId}</td>
                    <td>${rider.username}</td>
                    <td>${rider.email}</td>
                    <td>${rider.role}</td>
                    <td>
                        <button class="action-btn edit-btn" onclick="openEditModal('${rider.riderId}', '${rider.username}', '${rider.email}', '${rider.role}')"><i class="fas fa-edit"></i> Edit</button>
                        <button class="action-btn delete-btn" onclick="openDeleteModal('${rider.riderId}', '${rider.username}')"><i class="fas fa-trash"></i> Delete</button>
                    </td>
                </tr>
            </c:forEach>
            </tbody>
        </table>
    </div>

    <!-- Add Rider Modal -->
    <div class="modal" id="addRiderModal">
        <div class="modal-content">
            <h2>Add New Rider</h2>
            <form id="addRiderForm" action="<%=request.getContextPath()%>/ManageRidersServlet" method="post" onsubmit="return validateAddForm()">
                <input type="hidden" name="action" value="addRider">
                <div class="form-group">
                    <label for="riderId">Rider ID</label>
                    <input type="text" id="riderId" name="riderId" placeholder="Enter Rider ID" required>
                    <span class="error" id="riderIdError">Rider ID must be unique</span>
                </div>
                <div class="form-group">
                    <label for="username">Username</label>
                    <input type="text" id="username" name="username" placeholder="Enter Username" required>
                    <span class="error" id="usernameError">Username must be at least 3 characters</span>
                </div>
                <div class="form-group">
                    <label for="password">Password</label>
                    <input type="password" id="password" name="password" placeholder="Enter Password" required>
                    <span class="error" id="passwordError">Password must be at least 6 characters</span>
                </div>
                <div class="form-group">
                    <label for="email">Email</label>
                    <input type="email" id="email" name="email" placeholder="Enter Email" required>
                    <span class="error" id="emailError">Please enter a valid email address</span>
                </div>
                <div class="form-group">
                    <label for="role">Role</label>
                    <select id="role" name="role" required>
                        <option value="active">Active</option>
                        <option value="pending">Pending</option>
                    </select>
                </div>
                <div class="button-group">
                    <button type="submit" class="submit-btn">Add Rider</button>
                    <button type="button" class="cancel-btn" onclick="closeModal('addRiderModal')">Cancel</button>
                </div>
            </form>
        </div>
    </div>

    <!-- Edit Rider Modal -->
    <div class="modal" id="editRiderModal">
        <div class="modal-content">
            <h2>Edit Rider</h2>
            <form id="editRiderForm" action="<%=request.getContextPath()%>/ManageRidersServlet" method="post" onsubmit="return validateEditForm()">
                <input type="hidden" name="action" value="editRider">
                <div class="form-group">
                    <label for="editRiderId">Rider ID</label>
                    <input type="text" id="editRiderId" name="riderId" readonly>
                </div>
                <div class="form-group">
                    <label for="editUsername">Username</label>
                    <input type="text" id="editUsername" name="username" placeholder="Enter Username" required>
                    <span class="error" id="editUsernameError">Username must be at least 3 characters</span>
                </div>
                <div class="form-group">
                    <label for="editEmail">Email</label>
                    <input type="email" id="editEmail" name="email" placeholder="Enter Email" required>
                    <span class="error" id="editEmailError">Please enter a valid email address</span>
                </div>
                <div class="form-group">
                    <label for="editPassword">New Password (optional)</label>
                    <input type="password" id="editPassword" name="password" placeholder="New Password (optional)">
                    <span class="error" id="editPasswordError">Password must be at least 6 characters</span>
                </div>
                <div class="form-group">
                    <label for="editRole">Role</label>
                    <select id="editRole" name="role" required>
                        <option value="active">Active</option>
                        <option value="pending">Pending</option>
                    </select>
                </div>
                <div class="button-group">
                    <button type="submit" class="submit-btn">Update Rider</button>
                    <button type="button" class="cancel-btn" onclick="closeModal('editRiderModal')">Cancel</button>
                </div>
            </form>
        </div>
    </div>

    <!-- Delete Confirmation Modal -->
    <div class="modal" id="deleteRiderModal">
        <div class="modal-content">
            <h2>Confirm Deletion</h2>
            <p id="deleteConfirmationText">Are you sure you want to delete this rider?</p>
            <form id="deleteRiderForm" action="<%=request.getContextPath()%>/ManageRidersServlet" method="post">
                <input type="hidden" name="action" value="deleteRider">
                <input type="hidden" name="riderId" id="deleteRiderId">
                <div class="button-group">
                    <button type="submit" class="delete-confirm-btn">Delete</button>
                    <button type="button" class="cancel-btn" onclick="closeModal('deleteRiderModal')">Cancel</button>
                </div>
            </form>
        </div>
    </div>
</div>

<script>
    function toggleSidebar() {
        const sidebar = document.getElementById('sidebar');
        const mainContent = document.getElementById('main-content');
        sidebar.classList.toggle('collapsed');
        mainContent.classList.toggle('expanded');
    }

    function searchTable() {
        const input = document.getElementById('searchInput').value.toLowerCase();
        const rows = document.getElementById('ridersBody').getElementsByTagName('tr');
        for (let row of rows) {
            const cells = row.getElementsByTagName('td');
            let found = false;
            for (let cell of cells) {
                if (cell.innerText.toLowerCase().includes(input)) {
                    found = true;
                    break;
                }
            }
            row.style.display = found ? '' : 'none';
        }
    }

    function sortTable(n) {
        const table = document.getElementById('ridersTable');
        let rows, switching = true, i, shouldSwitch, dir = "asc", switchcount = 0;
        while (switching) {
            switching = false;
            rows = table.rows;
            for (i = 1; i < (rows.length - 1); i++) {
                shouldSwitch = false;
                const x = rows[i].getElementsByTagName("td")[n];
                const y = rows[i + 1].getElementsByTagName("td")[n];
                let cmpX = x.innerHTML.toLowerCase();
                let cmpY = y.innerHTML.toLowerCase();
                if (dir === "asc" ? cmpX > cmpY : cmpX < cmpY) {
                    shouldSwitch = true;
                    break;
                }
            }
            if (shouldSwitch) {
                rows[i].parentNode.insertBefore(rows[i + 1], rows[i]);
                switching = true;
                switchcount++;
            } else if (switchcount === 0 && dir === "asc") {
                dir = "desc";
                switching = true;
            }
        }
    }

    function openModal(modalId) {
        document.getElementById(modalId).style.display = 'flex';
    }

    function closeModal(modalId) {
        document.getElementById(modalId).style.display = 'none';
        clearFormErrors(modalId);
    }

    function openEditModal(riderId, username, email, role) {
        document.getElementById('editRiderId').value = riderId;
        document.getElementById('editUsername').value = username;
        document.getElementById('editEmail').value = email;
        document.getElementById('editRole').value = role;
        document.getElementById('editPassword').value = '';
        openModal('editRiderModal');
    }

    function openDeleteModal(riderId, username) {
        document.getElementById('deleteRiderId').value = riderId;
        document.getElementById('deleteConfirmationText').innerText = `Are you sure you want to delete ${username}?`;
        openModal('deleteRiderModal');
    }

    function clearFormErrors(modalId) {
        const errors = document.getElementById(modalId).querySelectorAll('.error');
        errors.forEach(error => error.style.display = 'none');
    }

    function validateAddForm() {
        let isValid = true;
        clearFormErrors('addRiderModal');

        const riderId = document.getElementById('riderId').value;
        const username = document.getElementById('username').value;
        const password = document.getElementById('password').value;
        const email = document.getElementById('email').value;

        if (!riderId) {
            document.getElementById('riderIdError').style.display = 'block';
            isValid = false;
        }
        if (username.length < 3) {
            document.getElementById('usernameError').style.display = 'block';
            isValid = false;
        }
        if (password.length < 6) {
            document.getElementById('passwordError').style.display = 'block';
            isValid = false;
        }
        const emailRegex = /^[^\s@]+@[^\s@]+\.[^\s@]+$/;
        if (!emailRegex.test(email)) {
            document.getElementById('emailError').style.display = 'block';
            isValid = false;
        }

        return isValid;
    }

    function validateEditForm() {
        let isValid = true;
        clearFormErrors('editRiderModal');

        const username = document.getElementById('editUsername').value;
        const email = document.getElementById('editEmail').value;
        const password = document.getElementById('editPassword').value;

        if (username.length < 3) {
            document.getElementById('editUsernameError').style.display = 'block';
            isValid = false;
        }
        const emailRegex = /^[^\s@]+@[^\s@]+\.[^\s@]+$/;
        if (!emailRegex.test(email)) {
            document.getElementById('editEmailError').style.display = 'block';
            isValid = false;
        }
        if (password && password.length < 6) {
            document.getElementById('editPasswordError').style.display = 'block';
            isValid = false;
        }

        return isValid;
    }
</script>
</body>
</html>