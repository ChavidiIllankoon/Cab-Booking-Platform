<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>RideEasy - Admin Dashboard</title>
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

        /* Dashboard Grid */
        .dashboard-grid {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(250px, 1fr));
            gap: 1.5rem;
            margin-bottom: 2rem;
        }
        .card {
            background: var(--card-bg);
            padding: 1.5rem;
            border-radius: var(--border-radius);
            box-shadow: var(--shadow);
            text-align: left;
            transition: transform 0.3s ease, box-shadow 0.3s ease;
            cursor: pointer;
            position: relative;
            overflow: hidden;
        }
        .card::before {
            content: '';
            position: absolute;
            top: 0;
            left: 0;
            width: 100%;
            height: 4px;
            background: var(--gradient);
        }
        .number-card:hover {
            transform: translateY(-5px);
            box-shadow: 0 8px 20px rgba(0, 0, 0, 0.08);
        }
        .number-card i {
            font-size: 2.2rem;
            color: var(--primary-light);
            margin-bottom: 1rem;
            transition: transform 0.3s ease;
        }
        .number-card:hover i { transform: scale(1.1); }
        .number-card h3 {
            font-size: 1.1rem;
            font-weight: 500;
            margin-bottom: 0.8rem;
            color: var(--text-dark);
        }
        .number-card p {
            font-size: 2rem;
            font-weight: 700;
            color: var(--primary);
        }

        /* Admin Section */
        .admin-bg {
            background: var(--gradient);
            padding: 3rem 0;
            border-radius: var(--border-radius);
            margin-top: 2rem;
            box-shadow: var(--shadow);
        }
        .admin-bg h1 {
            font-size: 2rem;
            font-weight: 600;
            color: #FFFFFF;
            text-align: center;
            margin-bottom: 2rem;
        }
        .card-hover {
            background: var(--card-bg);
            padding: 1.5rem;
            border-radius: var(--border-radius);
            box-shadow: var(--shadow);
            transition: transform 0.3s ease, box-shadow 0.3s ease;
            text-align: left;
        }
        .card-hover:hover {
            transform: translateY(-5px);
            box-shadow: 0 8px 20px rgba(0, 0, 0, 0.08);
        }
        .card-hover i {
            font-size: 2.5rem;
            color: var(--primary-light);
            margin-bottom: 1rem;
        }
        .card-hover h3 {
            font-size: 1.2rem;
            font-weight: 600;
            color: var(--text-dark);
            margin-bottom: 0.5rem;
        }
        .card-hover p {
            font-size: 0.9rem;
            color: #6B7280;
            margin-bottom: 1rem;
        }
        .card-hover a {
            display: inline-block;
            background: var(--primary);
            color: #FFFFFF;
            padding: 0.5rem 1.5rem;
            border-radius: 20px;
            text-decoration: none;
            font-size: 0.9rem;
            font-weight: 500;
            transition: background 0.3s ease, transform 0.2s ease;
        }
        .card-hover a:hover {
            background: var(--primary-light);
            transform: scale(1.03);
        }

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
        @keyframes slideIn {
            from { transform: translateX(-20px); opacity: 0; }
            to { transform: translateX(0); opacity: 1; }
        }

        /* Responsive Design */
        @media (max-width: 768px) {
            .sidebar { width: 80px; }
            .sidebar .logo span,
            .sidebar ul li a span { display: none; }
            .main-content { margin-left: 80px; padding: 1rem; }
            .dashboard-grid { grid-template-columns: 1fr; }
            .header h1 { font-size: 1.4rem; }
        }
        @media (max-width: 480px) {
            .header { flex-direction: column; gap: 1rem; text-align: center; }
            .user-menu { width: 100%; justify-content: center; }
            .logout-btn { width: 100%; text-align: center; }
            .number-card p { font-size: 1.8rem; }
            .admin-bg { padding: 2rem 0; }
            .admin-bg h1 { font-size: 1.6rem; }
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
        <li><a href="<%=request.getContextPath()%>/AdminServlet" class="active"><i class="fas fa-tachometer-alt"></i><span>Dashboard</span></a></li>
        <li><a href="<%=request.getContextPath()%>/ManageDriversServlet"><i class="fas fa-user-tie"></i><span>Manage Drivers</span></a></li>
        <li><a href="<%=request.getContextPath()%>/ManageRidersServlet"><i class="fas fa-users"></i><span>Manage Riders</span></a></li>
        <li><a href="<%=request.getContextPath()%>/ManageBookingsServlet"><i class="fas fa-car"></i><span>Manage Bookings</span></a></li>
        <li><a href="<%=request.getContextPath()%>/ManageVehiclesServlet"><i class="fas fa-car-side"></i><span>Manage Vehicles</span></a></li>

    </ul>
</div>

<div class="main-content" id="main-content">
    <div class="header">
        <h1>Welcome, <%= username %>!</h1>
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

    <div class="dashboard-grid">
        <div class="card number-card" onclick="window.location.href='<%=request.getContextPath()%>/AdminServlet'">
            <i class="fas fa-car"></i>
            <h3>Completed Rides</h3>
            <p>${completedBookings}</p>
        </div>
        <div class="card number-card" onclick="window.location.href='<%=request.getContextPath()%>/ManageDriversServlet'">
            <i class="fas fa-user-tie"></i>
            <h3>Active Drivers</h3>
            <p>${activeDrivers}</p>
        </div>
        <div class="card number-card" onclick="window.location.href='<%=request.getContextPath()%>/ManageRidersServlet'">
            <i class="fas fa-users"></i>
            <h3>Active Riders</h3>
            <p>${activeRiders}</p>
        </div>
        <div class="card number-card" onclick="alert('Pending Bookings: ${pendingBookings}')">
            <i class="fas fa-exclamation-triangle"></i>
            <h3>Pending Bookings</h3>
            <p>${pendingBookings}</p>
        </div>
    </div>

    <section class="admin-bg text-white py-12 rounded-lg">
        <div class="max-w-7xl mx-auto px-4 sm:px-6 lg:px-8">
            <h1 class="text-3xl font-bold mb-8 text-center">Admin Dashboard</h1>
            <div class="grid grid-cols-1 sm:grid-cols-2 lg:grid-cols-5 gap-6">
                <div class="card-hover bg-white text-gray-800 p-6 rounded-lg shadow-md transition duration-300">
                    <i class="fas fa-car-side text-4xl text-blue-600 mb-4" aria-hidden="true"></i>
                    <h3 class="text-xl font-semibold mb-2">Manage Vehicles</h3>
                    <p class="text-gray-600 mb-4">Add, update, or remove vehicles from the fleet.</p>
                    <a href="<%=request.getContextPath()%>/ManageVehiclesServlet" class="bg-blue-600 text-white px-4 py-2 rounded-full hover:bg-blue-700 transition focus:outline-none focus:ring-2 focus:ring-blue-600">Go to Vehicles</a>
                </div>
                <div class="card-hover bg-white text-gray-800 p-6 rounded-lg shadow-md transition duration-300">
                    <i class="fas fa-clipboard-list text-4xl text-blue-600 mb-4" aria-hidden="true"></i>
                    <h3 class="text-xl font-semibold mb-2">View Bookings</h3>
                    <p class="text-gray-600 mb-4">Check and manage ride bookings.</p>
                    <a href="<%=request.getContextPath()%>/ManageBookingsServlet" class="bg-blue-600 text-white px-4 py-2 rounded-full hover:bg-blue-700 transition focus:outline-none focus:ring-2 focus:ring-blue-600">Go to Bookings</a>
                </div>
                <div class="card-hover bg-white text-gray-800 p-6 rounded-lg shadow-md transition duration-300">
                    <i class="fas fa-users text-4xl text-blue-600 mb-4" aria-hidden="true"></i>
                    <h3 class="text-xl font-semibold mb-2">Manage Users</h3>
                    <p class="text-gray-600 mb-4">View and manage user accounts.</p>
                    <a href="<%=request.getContextPath()%>/ManageUsersServlet" class="bg-blue-600 text-white px-4 py-2 rounded-full hover:bg-blue-700 transition focus:outline-none focus:ring-2 focus:ring-blue-600">Go to Users</a>
                </div>
                <div class="card-hover bg-white text-gray-800 p-6 rounded-lg shadow-md transition duration-300">
                    <i class="fas fa-comment-dots text-4xl text-blue-600 mb-4" aria-hidden="true"></i>
                    <h3 class="text-xl font-semibold mb-2">Manage Feedback</h3>
                    <p class="text-gray-600 mb-4">Review and respond to customer feedback.</p>
                    <a href="<%=request.getContextPath()%>/ManageFeedbackServlet" class="bg-blue-600 text-white px-4 py-2 rounded-full hover:bg-blue-700 transition focus:outline-none focus:ring-2 focus:ring-blue-600">Go to Feedback</a>
                </div>
                <div class="card-hover bg-white text-gray-800 p-6 rounded-lg shadow-md transition duration-300">
                    <i class="fas fa-file-alt text-4xl text-blue-600 mb-4" aria-hidden="true"></i>
                    <h3 class="text-xl font-semibold mb-2">Audit Logs</h3>
                    <p class="text-gray-600 mb-4">View system activity and audit logs.</p>
                    <a href="<%=request.getContextPath()%>/ManageAuditServlet" class="bg-blue-600 text-white px-4 py-2 rounded-full hover:bg-blue-700 transition focus:outline-none focus:ring-2 focus:ring-blue-600">Go to Audits</a>
                </div>
            </div>
        </div>
    </section>
</div>

<script>
    function toggleSidebar() {
        const sidebar = document.getElementById('sidebar');
        const mainContent = document.getElementById('main-content');
        sidebar.classList.toggle('collapsed');
        mainContent.classList.toggle('expanded');
    }
</script>
</body>
</html>