<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>RideEasy - User Dashboard</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet" integrity="sha384-QWTKZyjpPEjISv5WaRU9OFeRpok6YctnYmDr5pNlyT2bRjXh0JMhjY6hW+ALEwIH" crossorigin="anonymous">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.6.0/css/all.min.css" integrity="sha512-Kc323vGBEqzTmouAECnVceyQqyqdsSiqLQISBL29aUW4U/M7pSPA/gEUZQqv1cwx4OnYxTxve5UMg5GT6L4JJg==" crossorigin="anonymous" referrerpolicy="no-referrer" />
    <link rel="stylesheet" href="../assets/styles.css">
    <style>
        body {
            background: #f4f7fc;
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
        }
        .sidebar {
            background: #1a73e8;
            height: 100vh;
            padding: 2rem 1rem;
            position: fixed;
            width: 250px;
            color: white;
        }
        .sidebar h4 {
            font-weight: 600;
            margin-bottom: 2rem;
        }
        .sidebar a {
            color: white;
            display: block;
            padding: 0.75rem;
            border-radius: 8px;
            margin-bottom: 0.5rem;
            text-decoration: none;
            transition: background 0.3s;
        }
        .sidebar a:hover, .sidebar a.active {
            background: rgba(255, 255, 255, 0.2);
        }
        .main-content {
            margin-left: 250px;
            padding: 2rem;
        }
        .card {
            border: none;
            border-radius: 10px;
            box-shadow: 0 4px 20px rgba(0, 0, 0, 0.05);
            transition: transform 0.3s;
        }
        .card:hover {
            transform: translateY(-5px);
        }
        .card-header {
            background: #1a73e8;
            color: white;
            border-radius: 10px 10px 0 0;
        }
        .table {
            background: white;
            border-radius: 10px;
            overflow: hidden;
        }
        .table th, .table td {
            vertical-align: middle;
        }
        .btn-action {
            padding: 0.25rem 0.75rem;
            border-radius: 6px;
        }
        .notification {
            padding: 1rem;
            border-radius: 8px;
            margin-bottom: 1rem;
        }
        .notification.error {
            background: #ffe6e6;
            color: #d32f2f;
        }
        .notification.success {
            background: #e6ffed;
            color: #2e7d32;
        }
        .form-group {
            margin-bottom: 1rem;
        }
        .form-group label {
            font-weight: 500;
            color: #333;
        }
        .form-group input, .form-group select {
            width: 100%;
            padding: 0.75rem;
            border: 1px solid #ddd;
            border-radius: 8px;
            font-size: 1rem;
        }
        .nav-tabs .nav-link {
            border-radius: 8px 8px 0 0;
            color: #555;
        }
        .nav-tabs .nav-link.active {
            background: #1a73e8;
            color: white;
        }
        @media (max-width: 768px) {
            .sidebar {
                width: 100%;
                height: auto;
                position: relative;
            }
            .main-content {
                margin-left: 0;
            }
        }
    </style>
</head>
<body>
<!-- Sidebar -->
<div class="sidebar">
    <h4><i class="fas fa-taxi me-2"></i> RideEasy</h4>
    <a href="#book-ride" class="active"><i class="fas fa-car me-2"></i> Book Ride</a>
    <a href="#ride-history"><i class="fas fa-history me-2"></i> Ride History</a>
    <a href="#profile"><i class="fas fa-user me-2"></i> Profile</a>
    <a href="#drivers"><i class="fas fa-user-tie me-2"></i> Available Drivers</a>
    <a href="../LoginServlet?logout=true"><i class="fas fa-sign-out-alt me-2"></i> Logout</a>
</div>

<!-- Main Content -->
<div class="main-content">
    <!-- Notifications -->
    <c:if test="${not empty error}">
        <div class="notification error">${error}</div>
    </c:if>
    <c:if test="${not empty success}">
        <div class="notification success">${success}</div>
    </c:if>

    <!-- Tabs -->
    <ul class="nav nav-tabs mb-4" id="userTabs" role="tablist">
        <li class="nav-item" role="presentation">
            <a class="nav-link active" id="book-ride-tab" data-bs-toggle="tab" href="#book-ride" role="tab">Book Ride</a>
        </li>
        <li class="nav-item" role="presentation">
            <a class="nav-link" id="ride-history-tab" data-bs-toggle="tab" href="#ride-history" role="tab">Ride History</a>
        </li>
        <li class="nav-item" role="presentation">
            <a class="nav-link" id="profile-tab" data-bs-toggle="tab" href="#profile" role="tab">Profile</a>
        </li>
        <li class="nav-item" role="presentation">
            <a class="nav-link" id="drivers-tab" data-bs-toggle="tab" href="#drivers" role="tab">Drivers</a>
        </li>
    </ul>

    <div class="tab-content" id="userTabContent">
        <!-- Book Ride Tab -->
        <div class="tab-pane fade show active" id="book-ride" role="tabpanel">
            <div class="card">
                <div class="card-header">
                    <h5 class="mb-0">Book a Ride</h5>
                </div>
                <div class="card-body">
                    <form action="../UserServlet" method="post">
                        <input type="hidden" name="action" value="bookRide">
                        <div class="form-group">
                            <label for="driverId">Select Driver</label>
                            <select id="driverId" name="driverId" required>
                                <option value="">Choose a driver...</option>
                                <c:forEach var="driver" items="${availableDrivers}">
                                    <option value="${driver.driverId}">${driver.name} (${driver.vehicle.model}, Rating: ${driver.rating})</option>
                                </c:forEach>
                            </select>
                        </div>
                        <div class="form-group">
                            <label for="pickup">Pickup Location</label>
                            <input type="text" id="pickup" name="pickup" required placeholder="Enter pickup location">
                        </div>
                        <div class="form-group">
                            <label for="dropoff">Dropoff Location</label>
                            <input type="text" id="dropoff" name="dropoff" required placeholder="Enter dropoff location">
                        </div>
                        <button type="submit" class="btn btn-primary btn-action">Book Now</button>
                    </form>
                </div>
            </div>
        </div>

        <!-- Ride History Tab -->
        <div class="tab-pane fade" id="ride-history" role="tabpanel">
            <div class="card">
                <div class="card-header">
                    <h5 class="mb-0">Ride History</h5>
                </div>
                <div class="card-body">
                    <table class="table table-hover">
                        <thead>
                        <tr>
                            <th>ID</th>
                            <th>Driver</th>
                            <th>Pickup</th>
                            <th>Dropoff</th>
                            <th>Status</th>
                            <th>Action</th>
                        </tr>
                        </thead>
                        <tbody>
                        <c:forEach var="booking" items="${bookings}">
                            <tr>
                                <td>${booking.bookingId}</td>
                                <td>${booking.driver.name}</td>
                                <td>${booking.pickup}</td>
                                <td>${booking.dropoff}</td>
                                <td>${booking.status}</td>
                                <td>
                                    <c:if test="${booking.status != 'cancelled' && booking.status != 'completed'}">
                                        <form action="../UserServlet" method="post" style="display:inline;">
                                            <input type="hidden" name="action" value="cancelBooking">
                                            <input type="hidden" name="bookingId" value="${booking.bookingId}">
                                            <button type="submit" class="btn btn-warning btn-action">Cancel</button>
                                        </form>
                                    </c:if>
                                </td>
                            </tr>
                        </c:forEach>
                        </tbody>
                    </table>
                </div>
            </div>
        </div>

        <!-- Profile Tab -->
        <div class="tab-pane fade" id="profile" role="tabpanel">
            <div class="card">
                <div class="card-header">
                    <h5 class="mb-0">Manage Profile</h5>
                </div>
                <div class="card-body">
                    <form action="../UserServlet" method="post">
                        <input type="hidden" name="action" value="updateProfile">
                        <div class="form-group">
                            <label for="username">Username</label>
                            <input type="text" id="username" name="username" value="${rider.username}" required>
                        </div>
                        <div class="form-group">
                            <label for="email">Email</label>
                            <input type="email" id="email" name="email" value="${rider.email}" required>
                        </div>
                        <div class="form-group">
                            <label for="password">Password (leave blank to keep unchanged)</label>
                            <input type="password" id="password" name="password" placeholder="Enter new password">
                        </div>
                        <button type="submit" class="btn btn-primary btn-action">Update Profile</button>
                    </form>
                </div>
            </div>
        </div>

        <!-- Available Drivers Tab -->
        <div class="tab-pane fade" id="drivers" role="tabpanel">
            <div class="card">
                <div class="card-header">
                    <h5 class="mb-0">Available Drivers</h5>
                </div>
                <div class="card-body">
                    <table class="table table-hover">
                        <thead>
                        <tr>
                            <th>ID</th>
                            <th>Name</th>
                            <th>Vehicle</th>
                            <th>Rating</th>
                        </tr>
                        </thead>
                        <tbody>
                        <c:forEach var="driver" items="${availableDrivers}">
                            <tr>
                                <td>${driver.driverId}</td>
                                <td>${driver.name}</td>
                                <td>${driver.vehicle.model}</td>
                                <td>${driver.rating}</td>
                            </tr>
                        </c:forEach>
                        </tbody>
                    </table>
                </div>
            </div>
        </div>
    </div>
</div>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js" integrity="sha384-YvpcrYf0tY3lHB60NNkmXc5s9fDVZLESaAA55NDzOxhy9GkcIdslK1eN7N6jIeHz" crossorigin="anonymous"></script>
<script src="../assets/script.js"></script>
<script>
    // Sidebar navigation
    document.querySelectorAll('.sidebar a').forEach(link => {
        link.addEventListener('click', function(e) {
            e.preventDefault();
            document.querySelector('.sidebar a.active').classList.remove('active');
            this.classList.add('active');
            document.querySelector(this.getAttribute('href') + '-tab').click();
        });
    });
</script>
</body>
</html>