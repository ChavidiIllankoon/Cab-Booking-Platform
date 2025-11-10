<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>RideEasy - Driver Dashboard</title>
    <link href="https://cdn.jsdelivr.net/npm/tailwindcss@2.2.19/dist/tailwind.min.css" rel="stylesheet">
    <link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css" rel="stylesheet">
    <style>
        body { font-family: 'Inter', sans-serif; }
        .sidebar { background: #1E3A8A; }
        .sidebar a:hover, .sidebar a.active { background: #3B82F6; }
        .header { background: linear-gradient(135deg, #1E3A8A, #3B82F6); }
        .card { background: #FFFFFF; box-shadow: 0 4px 12px rgba(0, 0, 0, 0.05); }
    </style>
</head>
<body class="bg-gray-100">
<%
    String role = (String) session.getAttribute("role");
    if (session == null || !"driver".equals(role)) {
        response.sendRedirect(request.getContextPath() + "/pages/login.jsp?role=driver");
        return;
    }
%>
<div class="flex min-h-screen">
    <!-- Sidebar -->
    <div class="sidebar w-64 text-white p-6 fixed h-full">
        <div class="flex items-center mb-8">
            <i class="fas fa-taxi text-2xl mr-2"></i>
            <span class="text-xl font-semibold">RideEasy</span>
        </div>
        <nav>
            <a href="${pageContext.request.contextPath}/DriverServlet" class="flex items-center p-2 rounded active"><i class="fas fa-tachometer-alt mr-2"></i> Dashboard</a>
            <a href="${pageContext.request.contextPath}/ManageBookingsServlet" class="flex items-center p-2 rounded"><i class="fas fa-car mr-2"></i> Bookings</a>
            <form action="${pageContext.request.contextPath}/LogoutServlet" method="post">
                <button type="submit" class="flex items-center p-2 rounded w-full text-left"><i class="fas fa-sign-out-alt mr-2"></i> Logout</button>
            </form>
        </nav>
    </div>

    <!-- Main Content -->
    <div class="flex-1 ml-64 p-8">
        <!-- Header -->
        <div class="header text-white p-6 rounded-lg mb-8">
            <div class="flex justify-between items-center">
                <h1 class="text-2xl font-semibold">Welcome, ${sessionScope.username}</h1>
                <div class="flex items-center space-x-4">
                    <div class="bg-blue-200 text-blue-800 rounded-full w-10 h-10 flex items-center justify-center">
                        <%= ((String) session.getAttribute("username")).charAt(0) %>
                    </div>
                </div>
            </div>
        </div>

        <!-- Error/Success Messages -->
        <c:if test="${not empty error}">
            <div class="bg-red-100 text-red-700 p-4 rounded-lg mb-6 flex items-center">
                <i class="fas fa-exclamation-circle mr-2"></i> <c:out value="${error}" />
            </div>
        </c:if>
        <c:if test="${not empty success}">
            <div class="bg-green-100 text-green-700 p-4 rounded-lg mb-6 flex items-center">
                <i class="fas fa-check-circle mr-2"></i> <c:out value="${success}" />
            </div>
        </c:if>

        <!-- Add Schedule Form -->
        <div class="card p-6 rounded-lg mb-8">
            <h2 class="text-xl font-semibold text-gray-800 mb-4">Add New Schedule</h2>
            <form action="${pageContext.request.contextPath}/DriverServlet" method="post" class="space-y-4">
                <input type="hidden" name="action" value="addSchedule">
                <div class="flex space-x-4">
                    <div class="flex-1">
                        <label class="block text-gray-700">Start Time</label>
                        <input type="datetime-local" name="startTime" required class="w-full p-2 border rounded">
                    </div>
                    <div class="flex-1">
                        <label class="block text-gray-700">End Time</label>
                        <input type="datetime-local" name="endTime" required class="w-full p-2 border rounded">
                    </div>
                    <div class="flex-1">
                        <label class="block text-gray-700">Availability</label>
                        <select name="available" required class="w-full p-2 border rounded">
                            <option value="true">Available</option>
                            <option value="false">Unavailable</option>
                        </select>
                    </div>
                </div>
                <button type="submit" class="bg-blue-600 text-white px-4 py-2 rounded hover:bg-blue-700">Add Schedule</button>
            </form>
        </div>

        <!-- Current Schedules -->
        <div class="card p-6 rounded-lg mb-8">
            <h2 class="text-xl font-semibold text-gray-800 mb-4">Current Schedules</h2>
            <c:choose>
                <c:when test="${empty schedules}">
                    <p class="text-gray-600">No schedules found.</p>
                </c:when>
                <c:otherwise>
                    <table class="w-full table-auto">
                        <thead>
                        <tr class="bg-blue-600 text-white">
                            <th class="p-3">Schedule ID</th>
                            <th class="p-3">Start Time</th>
                            <th class="p-3">End Time</th>
                            <th class="p-3">Availability</th>
                        </tr>
                        </thead>
                        <tbody>
                        <c:forEach var="schedule" items="${schedules}">
                            <tr class="border-b">
                                <td class="p-3">${schedule.scheduleId}</td>
                                <td class="p-3">${schedule.startTime}</td>
                                <td class="p-3">${schedule.endTime}</td>
                                <td class="p-3">${schedule.available ? 'Available' : 'Unavailable'}</td>
                            </tr>
                        </c:forEach>
                        </tbody>
                    </table>
                </c:otherwise>
            </c:choose>
        </div>

        <!-- Assigned Bookings -->
        <div class="card p-6 rounded-lg">
            <h2 class="text-xl font-semibold text-gray-800 mb-4">Assigned Bookings</h2>
            <c:choose>
                <c:when test="${empty bookings}">
                    <p class="text-gray-600">No bookings assigned.</p>
                </c:when>
                <c:otherwise>
                    <table class="w-full table-auto">
                        <thead>
                        <tr class="bg-blue-600 text-white">
                            <th class="p-3">Booking ID</th>
                            <th class="p-3">Rider</th>
                            <th class="p-3">Pickup</th>
                            <th class="p-3">Dropoff</th>
                            <th class="p-3">Status</th>
                            <th class="p-3">Actions</th>
                        </tr>
                        </thead>
                        <tbody>
                        <c:forEach var="booking" items="${bookings}">
                            <tr class="border-b">
                                <td class="p-3">${booking.bookingId}</td>
                                <td class="p-3">
                                    <c:forEach var="rider" items="${riders}">
                                        <c:if test="${rider.riderId == booking.riderId}">
                                            ${rider.username}
                                        </c:if>
                                    </c:forEach>
                                </td>
                                <td class="p-3">${booking.pickup}</td>
                                <td class="p-3">${booking.drop}</td>
                                <td class="p-3">${booking.status}</td>
                                <td class="p-3">
                                    <c:if test="${booking.status == 'pending'}">
                                        <form action="${pageContext.request.contextPath}/DriverServlet" method="post" class="inline">
                                            <input type="hidden" name="action" value="acceptBooking">
                                            <input type="hidden" name="bookingId" value="${booking.bookingId}">
                                            <button type="submit" class="bg-green-600 text-white px-3 py-1 rounded hover:bg-green-700">Accept</button>
                                        </form>
                                    </c:if>
                                    <c:if test="${booking.status == 'accepted'}">
                                        <form action="${pageContext.request.contextPath}/DriverServlet" method="post" class="inline">
                                            <input type="hidden" name="action" value="completeBooking">
                                            <input type="hidden" name="bookingId" value="${booking.bookingId}">
                                            <button type="submit" class="bg-blue-600 text-white px-3 py-1 rounded hover:bg-blue-700">Complete</button>
                                        </form>
                                    </c:if>
                                </td>
                            </tr>
                        </c:forEach>
                        </tbody>
                    </table>
                    <!-- Pagination -->
                    <c:if test="${totalBookingPages > 1}">
                        <div class="mt-4 flex justify-center space-x-2">
                            <c:if test="${currentPage > 1}">
                                <a href="${pageContext.request.contextPath}/DriverServlet?page=${currentPage - 1}" class="px-3 py-1 bg-blue-600 text-white rounded hover:bg-blue-700">Previous</a>
                            </c:if>
                            <c:forEach begin="1" end="${totalBookingPages}" var="i">
                                <a href="${pageContext.request.contextPath}/DriverServlet?page=${i}" class="px-3 py-1 ${currentPage == i ? 'bg-blue-800' : 'bg-blue-600'} text-white rounded hover:bg-blue-700">${i}</a>
                            </c:forEach>
                            <c:if test="${currentPage < totalBookingPages}">
                                <a href="${pageContext.request.contextPath}/DriverServlet?page=${currentPage + 1}" class="px-3 py-1 bg-blue-600 text-white rounded hover:bg-blue-700">Next</a>
                            </c:if>
                        </div>
                    </c:if>
                </c:otherwise>
            </c:choose>
        </div>
    </div>
</div>
</body>
</html>