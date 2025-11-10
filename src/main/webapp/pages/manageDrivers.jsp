<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>RideEasy - Manage Drivers</title>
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
            margin-bottom: 2rem;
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
            margin-right: 0.5rem;
        }
        .edit-btn { background: var(--accent); color: #FFFFFF; }
        .edit-btn:hover { background: #D97706; transform: translateY(-2px); }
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
        .modal-content .form-group {
            margin-bottom: 1rem;
        }
        .modal-content .form-group label {
            font-size: 0.9rem;
            font-weight: 500;
            color: var(--text-dark);
            margin-bottom: 0.5rem;
            display: block;
        }
        .modal-content .form-group input,
        .modal-content .form-group select {
            width: 100%;
            padding: 0.8rem;
            border: 1px solid #E2E8F0;
            border-radius: 8px;
            font-size: 1rem;
            transition: border-color 0.3s ease;
        }
        .modal-content .form-group input:focus,
        .modal-content .form-group select:focus {
            border-color: var(--primary);
            outline: none;
        }
        .modal-content .form-group .error {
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
            flex: 1;
        }
        .modal-content .submit-btn {
            background: var(--secondary);
            color: #FFFFFF;
        }
        .modal-content .submit-btn:hover { background: #059669; }
        .modal-content .close-btn {
            background: var(--hover-bg);
            color: var(--text-dark);
        }
        .modal-content .close-btn:hover { background: #D1D5DB; }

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
        <li><a href="<%=request.getContextPath()%>/ManageDriversServlet" class="active"><i class="fas fa-user-tie"></i><span>Manage Drivers</span></a></li>
        <li><a href="<%=request.getContextPath()%>/ManageRidersServlet"><i class="fas fa-users"></i><span>Manage Riders</span></a></li>
        <li><a href="<%=request.getContextPath()%>/ManageBookingsServlet"><i class="fas fa-book"></i><span>Manage Bookings</span></a></li>
        <li><a href="<%=request.getContextPath()%>/ManageVehiclesServlet"><i class="fas fa-car-side"></i><span>Manage Vehicles</span></a></li>

    </ul>
</div>

<div class="main-content" id="main-content">
    <div class="header">
        <h1>Manage Drivers</h1>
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
            <h2>Drivers</h2>
            <div class="table-actions">
                <div class="search-bar">
                    <input type="text" id="searchInput" placeholder="Search drivers..." onkeyup="searchTable()">
                    <i class="fas fa-search"></i>
                </div>
                <button class="add-btn" onclick="openModal('addDriverModal')"><i class="fas fa-plus"></i> Add Driver</button>
            </div>
        </div>
        <table class="data-table" id="driversTable">
            <thead>
            <tr>
                <th onclick="sortTable(0)">Driver ID <i class="fas fa-sort"></i></th>
                <th onclick="sortTable(1)">Name <i class="fas fa-sort"></i></th>
                <th onclick="sortTable(2)">Rating <i class="fas fa-sort"></i></th>
                <th onclick="sortTable(3)">Availability <i class="fas fa-sort"></i></th>
                <th>Actions</th>
            </tr>
            </thead>
            <tbody id="driversBody">
            <c:choose>
                <c:when test="${empty drivers}">
                    <tr>
                        <td colspan="5">No drivers found.</td>
                    </tr>
                </c:when>
                <c:otherwise>
                    <c:forEach var="driver" items="${drivers}">
                        <tr>
                            <td><c:out value="${driver.driverId}" /></td>
                            <td><c:out value="${driver.name}" /></td>
                            <td><c:out value="${driver.rating}" /></td>
                            <td><c:out value="${driver.available ? 'Available' : 'Unavailable'}" /></td>
                            <td>
                                <button class="action-btn edit-btn" onclick="openEditModal(
                                    '${driver.driverId}',
                                    '${driver.name}',
                                    '${driver.password}',
                                    '${driver.rating}',
                                    '${driver.available}'
                                )"><i class="fas fa-edit"></i> Edit</button>
                                <form action="${pageContext.request.contextPath}/ManageDriversServlet" method="post" style="display:inline;">
                                    <input type="hidden" name="action" value="deleteDriver">
                                    <input type="hidden" name="driverId" value="${driver.driverId}">
                                    <button type="submit" class="action-btn delete-btn" onclick="return confirm('Are you sure you want to delete this driver?')"><i class="fas fa-trash"></i> Delete</button>
                                </form>
                            </td>
                        </tr>
                    </c:forEach>
                </c:otherwise>
            </c:choose>
            </tbody>
        </table>
    </div>

    <!-- Add Driver Modal -->
    <div class="modal" id="addDriverModal">
        <div class="modal-content">
            <h2>Add Driver</h2>
            <form action="${pageContext.request.contextPath}/ManageDriversServlet" method="post" onsubmit="return validateAddDriverForm()">
                <input type="hidden" name="action" value="addDriver">
                <div class="form-group">
                    <label for="addName">Name</label>
                    <input type="text" id="addName" name="name" required>
                    <span class="error" id="addNameError">Name is required</span>
                </div>
                <div class="form-group">
                    <label for="addPassword">Password</label>
                    <input type="password" id="addPassword" name="password" required>
                    <span class="error" id="addPasswordError">Password is required</span>
                </div>
                <div class="form-group">
                    <label for="addRating">Rating</label>
                    <input type="number" id="addRating" name="rating" step="0.1" min="0" max="5" required>
                    <span class="error" id="addRatingError">Rating must be between 0 and 5</span>
                </div>
                <div class="form-group">
                    <label for="addIsAvailable">Availability</label>
                    <select id="addIsAvailable" name="isAvailable" required>
                        <option value="true">Available</option>
                        <option value="false">Unavailable</option>
                    </select>
                </div>
                <div class="button-group">
                    <button type="submit" class="submit-btn"><i class="fas fa-plus"></i> Add</button>
                    <button type="button" class="close-btn" onclick="closeModal('addDriverModal')"><i class="fas fa-times"></i> Cancel</button>
                </div>
            </form>
        </div>
    </div>

    <!-- Edit Driver Modal -->
    <div class="modal" id="editDriverModal">
        <div class="modal-content">
            <h2>Edit Driver</h2>
            <form action="${pageContext.request.contextPath}/ManageDriversServlet" method="post" onsubmit="return validateEditDriverForm()">
                <input type="hidden" name="action" value="editDriver">
                <input type="hidden" id="editDriverId" name="driverId">
                <div class="form-group">
                    <label for="editName">Name</label>
                    <input type="text" id="editName" name="name" required>
                    <span class="error" id="editNameError">Name is required</span>
                </div>
                <div class="form-group">
                    <label for="editPassword">Password</label>
                    <input type="password" id="editPassword" name="password" required>
                    <span class="error" id="editPasswordError">Password is required</span>
                </div>
                <div class="form-group">
                    <label for="editRating">Rating</label>
                    <input type="number" id="editRating" name="rating" step="0.1" min="0" max="5" required>
                    <span class="error" id="editRatingError">Rating must be between 0 and 5</span>
                </div>
                <div class="form-group">
                    <label for="editIsAvailable">Availability</label>
                    <select id="editIsAvailable" name="isAvailable" required>
                        <option value="true">Available</option>
                        <option value="false">Unavailable</option>
                    </select>
                </div>
                <div class="button-group">
                    <button type="submit" class="submit-btn"><i class="fas fa-save"></i> Save</button>
                    <button type="button" class="close-btn" onclick="closeModal('editDriverModal')"><i class="fas fa-times"></i> Cancel</button>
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
        const rows = document.getElementById('driversBody').getElementsByTagName('tr');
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
        const table = document.getElementById('driversTable');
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
                if (n === 2) {
                    cmpX = parseFloat(cmpX) || 0;
                    cmpY = parseFloat(cmpY) || 0;
                }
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
    }

    function openEditModal(driverId, name, password, rating, isAvailable) {
        document.getElementById('editDriverId').value = driverId;
        document.getElementById('editName').value = name;
        document.getElementById('editPassword').value = password;
        document.getElementById('editRating').value = rating;
        document.getElementById('editIsAvailable').value = isAvailable;
        openModal('editDriverModal');
    }

    function validateAddDriverForm() {
        let isValid = true;
        const name = document.getElementById('addName').value.trim();
        const password = document.getElementById('addPassword').value.trim();
        const rating = parseFloat(document.getElementById('addRating').value);

        document.getElementById('addNameError').style.display = 'none';
        document.getElementById('addPasswordError').style.display = 'none';
        document.getElementById('addRatingError').style.display = 'none';

        if (!name) {
            document.getElementById('addNameError').style.display = 'block';
            isValid = false;
        }
        if (!password) {
            document.getElementById('addPasswordError').style.display = 'block';
            isValid = false;
        }
        if (isNaN(rating) || rating < 0 || rating > 5) {
            document.getElementById('addRatingError').style.display = 'block';
            isValid = false;
        }

        return isValid;
    }

    function validateEditDriverForm() {
        let isValid = true;
        const name = document.getElementById('editName').value.trim();
        const password = document.getElementById('editPassword').value.trim();
        const rating = parseFloat(document.getElementById('editRating').value);

        document.getElementById('editNameError').style.display = 'none';
        document.getElementById('editPasswordError').style.display = 'none';
        document.getElementById('editRatingError').style.display = 'none';

        if (!name) {
            document.getElementById('editNameError').style.display = 'block';
            isValid = false;
        }
        if (!password) {
            document.getElementById('editPasswordError').style.display = 'block';
            isValid = false;
        }
        if (isNaN(rating) || rating < 0 || rating > 5) {
            document.getElementById('editRatingError').style.display = 'block';
            isValid = false;
        }

        return isValid;
    }
</script>
</body>
</html>