<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>RideEasy - Cab Booking Dashboard</title>
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.6.0/css/all.min.css">
    <link href="https://fonts.googleapis.com/css2?family=Poppins:wght@300;400;500;600;700&display=swap" rel="stylesheet">
    <style>
        :root {
            --primary-color: #2563eb;
            --secondary-color: #1e40af;
            --accent-color: #3b82f6;
            --text-color: #1f2937;
            --light-text: #6b7280;
            --card-bg: #ffffff;
            --gradient-start: #2563eb;
            --gradient-end: #1e40af;
        }

        body {
            font-family: 'Poppins', sans-serif;
            background-color: #f3f4f6;
            color: var(--text-color);
            margin: 0;
            padding: 0;
            overflow-x: hidden;
        }

        .navbar {
            background-color: rgba(255, 255, 255, 0.95);
            padding: 15px 0;
            box-shadow: 0 2px 10px rgba(0, 0, 0, 0.1);
            position: fixed;
            width: 100%;
            top: 0;
            z-index: 1000;
            backdrop-filter: blur(10px);
        }

        .navbar-brand {
            font-size: 1.8rem;
            font-weight: 600;
            color: var(--primary-color) !important;
            display: flex;
            align-items: center;
        }

        .navbar-brand i {
            font-size: 2rem;
            margin-right: 10px;
            color: var(--accent-color);
        }

        .nav-link {
            color: var(--text-color) !important;
            font-weight: 500;
            padding: 8px 15px;
            transition: all 0.3s ease;
            position: relative;
        }

        .nav-link::after {
            content: '';
            position: absolute;
            width: 0;
            height: 2px;
            bottom: 0;
            left: 50%;
            background-color: var(--primary-color);
            transition: all 0.3s ease;
            transform: translateX(-50%);
        }

        .nav-link:hover::after {
            width: 100%;
        }

        .book-ride {
            background: linear-gradient(135deg, var(--gradient-start), var(--gradient-end));
            color: white !important;
            border-radius: 25px;
            padding: 10px 25px;
            border: none;
            transition: all 0.3s ease;
            font-weight: 500;
        }

        .book-ride:hover {
            transform: translateY(-2px);
            box-shadow: 0 4px 15px rgba(37, 99, 235, 0.3);
        }

        .hero-section {
            background: linear-gradient(rgba(0, 0, 0, 0.6), rgba(0, 0, 0, 0.6)),
            url('https://images.unsplash.com/photo-1449965408869-eaa3f722e40d?ixlib=rb-1.2.1&auto=format&fit=crop&w=1950&q=80');
            background-size: cover;
            background-position: center;
            color: white;
            text-align: center;
            padding: 150px 20px 100px;
            margin-top: 0;
            border-radius: 0;
        }

        .hero-section h1 {
            font-size: 3.5rem;
            font-weight: 700;
            margin-bottom: 20px;
            animation: fadeInUp 1s ease;
        }

        .hero-section p {
            font-size: 1.2rem;
            opacity: 0.9;
            max-width: 600px;
            margin: 0 auto 30px;
            animation: fadeInUp 1s ease 0.2s;
        }

        .features-section {
            padding: 80px 0;
            background: white;
        }

        .feature-card {
            text-align: center;
            padding: 30px;
            border-radius: 15px;
            background: white;
            box-shadow: 0 4px 20px rgba(0, 0, 0, 0.05);
            transition: all 0.3s ease;
            height: 100%;
        }

        .feature-card:hover {
            transform: translateY(-10px);
            box-shadow: 0 8px 30px rgba(0, 0, 0, 0.1);
        }

        .feature-icon {
            font-size: 2.5rem;
            color: var(--primary-color);
            margin-bottom: 20px;
        }

        .feature-card h3 {
            font-size: 1.5rem;
            font-weight: 600;
            margin-bottom: 15px;
            color: var(--text-color);
        }

        .feature-card p {
            color: var(--light-text);
            font-size: 1rem;
            line-height: 1.6;
        }

        .dashboard-container {
            padding: 80px 15px;
        }

        .section-title {
            font-size: 2.2rem;
            color: var(--text-color);
            margin-bottom: 40px;
            font-weight: 600;
            text-align: center;
        }

        .car-card {
            background: white;
            border: none;
            border-radius: 15px;
            overflow: hidden;
            transition: all 0.3s ease;
            margin-bottom: 30px;
            box-shadow: 0 4px 20px rgba(0, 0, 0, 0.05);
        }

        .car-card:hover {
            transform: translateY(-10px);
            box-shadow: 0 8px 30px rgba(0, 0, 0, 0.1);
        }

        .car-card img {
            height: 200px;
            object-fit: cover;
            width: 100%;
        }

        .car-card .card-body {
            padding: 25px;
        }

        .car-card h4 {
            font-size: 1.5rem;
            color: var(--text-color);
            margin-bottom: 15px;
            font-weight: 600;
        }

        .car-card ul {
            list-style: none;
            padding: 0;
            margin: 0 0 20px;
        }

        .car-card ul li {
            color: var(--light-text);
            margin-bottom: 8px;
            font-size: 0.95rem;
        }

        .car-card ul li i {
            color: var(--primary-color);
            margin-right: 8px;
        }

        .btn-book {
            background: linear-gradient(135deg, var(--gradient-start), var(--gradient-end));
            color: white;
            border-radius: 25px;
            padding: 10px 25px;
            border: none;
            transition: all 0.3s ease;
            font-weight: 500;
            width: 100%;
        }

        .btn-book:hover {
            transform: translateY(-2px);
            box-shadow: 0 4px 15px rgba(37, 99, 235, 0.3);
        }

        footer {
            background: var(--text-color);
            color: white;
            padding: 60px 0 30px;
        }

        .footer-content {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(250px, 1fr));
            gap: 40px;
            margin-bottom: 40px;
        }

        .footer-section h3 {
            font-size: 1.3rem;
            margin-bottom: 20px;
            font-weight: 600;
        }

        .footer-section p {
            color: #9ca3af;
            line-height: 1.6;
        }

        .footer-section ul {
            list-style: none;
            padding: 0;
        }

        .footer-section ul li {
            margin-bottom: 10px;
        }

        .footer-section ul li a {
            color: #9ca3af;
            text-decoration: none;
            transition: color 0.3s ease;
        }

        .footer-section ul li a:hover {
            color: white;
        }

        .social-links {
            display: flex;
            gap: 15px;
        }

        .social-links a {
            color: white;
            font-size: 1.5rem;
            transition: color 0.3s ease;
        }

        .social-links a:hover {
            color: var(--accent-color);
        }

        .footer-bottom {
            text-align: center;
            padding-top: 30px;
            border-top: 1px solid rgba(255, 255, 255, 0.1);
            color: #9ca3af;
        }

        @keyframes fadeInUp {
            from {
                opacity: 0;
                transform: translateY(20px);
            }
            to {
                opacity: 1;
                transform: translateY(0);
            }
        }

        @media (max-width: 768px) {
            .hero-section {
                padding: 120px 20px 80px;
            }

            .hero-section h1 {
                font-size: 2.5rem;
            }

            .hero-section p {
                font-size: 1.1rem;
            }

            .section-title {
                font-size: 1.8rem;
            }

            .feature-card {
                margin-bottom: 30px;
            }
        }
    </style>
</head>
<body>
<!-- Redirect to VehicleServlet if no vehicle data -->
<c:if test="${empty vehicleDriverPairs}">
    <c:redirect url="/vehicles"/>
</c:if>

<!-- Navbar -->
<nav class="navbar navbar-expand-md">
    <div class="container">
        <a class="navbar-brand" href="#">
            <i class="fas fa-taxi"></i> RideEasy
        </a>
        <button class="navbar-toggler" type="button" data-bs-toggle="collapse" data-bs-target="#navcol-1">
            <span class="navbar-toggler-icon"></span>
        </button>
        <div class="collapse navbar-collapse" id="navcol-1">
            <ul class="navbar-nav me-auto">
                <li class="nav-item"><a class="nav-link active" href="#">Dashboard</a></li>
                <li class="nav-item"><a class="nav-link" href="#">About</a></li>
                <li class="nav-item"><a class="nav-link" href="#">Profile</a></li>
                <li class="nav-item"><a class="nav-link book-ride" href="#">Book Ride</a></li>
                <c:if test="${sessionScope.role eq 'driver'}">
                    <li class="nav-item"><a class="nav-link" href="driverDashboard.jsp">Driver Dashboard</a></li>
                </c:if>
                <c:if test="${sessionScope.role eq 'admin'}">
                    <li class="nav-item"><a class="nav-link" href="adminDashboard.jsp">Admin Dashboard</a></li>
                </c:if>
            </ul>
            <ul class="navbar-nav ms-auto">
                <c:choose>
                    <c:when test="${not empty sessionScope.username}">
                        <li class="nav-item dropdown">
                            <a class="nav-link dropdown-toggle" href="#" id="userDropdown" role="button" data-bs-toggle="dropdown">
                                Welcome, <c:out value="${sessionScope.username}" />
                            </a>
                            <ul class="dropdown-menu" aria-labelledby="userDropdown">
                                <li><a class="dropdown-item" href="profile.jsp">Profile</a></li>
                                <li><a class="dropdown-item" href="${pageContext.request.contextPath}/LogoutServlet">Logout</a></li>
                            </ul>
                        </li>
                    </c:when>
                    <c:otherwise>
                        <li class="nav-item dropdown">
                            <a class="nav-link dropdown-toggle" href="#" id="loginDropdown" role="button" data-bs-toggle="dropdown">
                                Login
                            </a>
                            <ul class="dropdown-menu" aria-labelledby="loginDropdown">
                                <li><a class="dropdown-item" href="pages/admin_login.jsp">Admin</a></li>
                                <li><a class="dropdown-item" href="pages/rider_login.jsp">User(Rider)</a></li>
                                <li><a class="dropdown-item" href="pages/driver_login.jsp">Driver</a></li>
                            </ul>
                        </li>
                        <li class="nav-item">
                            <a class="nav-link btn-register" href="pages/register.jsp">Register</a>
                        </li>
                    </c:otherwise>
                </c:choose>
            </ul>
        </div>
    </div>
</nav>

<!-- Hero Section -->
<section class="hero-section">
    <div class="container">
        <h1>Your Journey, Our Priority</h1>
        <p>
            <c:choose>
                <c:when test="${not empty sessionScope.username}">
                    Hello, <c:out value="${sessionScope.username}" />! Experience premium cab service with comfort and reliability.
                </c:when>
                <c:otherwise>
                    Experience premium cab service with comfort and reliability. Join us today for seamless travel.
                </c:otherwise>
            </c:choose>
        </p>
        <a href="#" class="btn btn-light btn-lg book-ride">Book Your Ride Now</a>
    </div>
</section>

<!-- Features Section -->
<section class="features-section">
    <div class="container">
        <h2 class="section-title">Why Choose RideEasy?</h2>
        <div class="row">
            <div class="col-md-4">
                <div class="feature-card">
                    <i class="fas fa-car feature-icon"></i>
                    <h3>Premium Vehicles</h3>
                    <p>Travel in comfort with our modern, well-maintained fleet of vehicles.</p>
                </div>
            </div>
            <div class="col-md-4">
                <div class="feature-card">
                    <i class="fas fa-clock feature-icon"></i>
                    <h3>24/7 Service</h3>
                    <p>Available round the clock to serve your transportation needs.</p>
                </div>
            </div>
            <div class="col-md-4">
                <div class="feature-card">
                    <i class="fas fa-shield-alt feature-icon"></i>
                    <h3>Safe & Secure</h3>
                    <p>Your safety is our top priority with verified drivers and secure rides.</p>
                </div>
            </div>
        </div>
    </div>
</section>

<!-- Dashboard Content -->
<div class="dashboard-container container">
    <h2 class="section-title">Available Vehicles</h2>
    <c:if test="${not empty error}">
        <div class="alert alert-danger" role="alert">
            <c:out value="${error}" />
        </div>
    </c:if>
    <c:if test="${not empty success}">
        <div class="alert alert-success" role="alert">
            <c:out value="${success}" />
        </div>
    </c:if>
    <div class="row">
        <c:forEach var="pair" items="${vehicleDriverPairs}">
            <div class="col-md-4">
                <div class="car-card">
                    <img src="https://images.unsplash.com/photo-1552519507-da3b142c6e3d?ixlib=rb-1.2.1&auto=format&fit=crop&w=1950&q=80" alt="${pair.vehicle.model}">
                    <div class="card-body">
                        <h4>${pair.vehicle.model}</h4>
                        <ul>
                            <li><i class="fas fa-users"></i> ${pair.vehicle.passengerCapacity} Passengers</li>
                            <li><i class="fas fa-user"></i> Driver: ${pair.driver.name} (Rating: ${pair.driver.rating})</li>
                            <li><i class="fas fa-check-circle"></i> ${pair.driver.available ? 'Available' : 'Not Available'}</li>
                        </ul>
                        <c:choose>
                            <c:when test="${not empty sessionScope.username}">
                                <form action="${pageContext.request.contextPath}/vehicles" method="post">
                                    <input type="hidden" name="vehicleId" value="${pair.vehicle.vehicleId}">
                                    <input type="hidden" name="driverId" value="${pair.driver.driverId}">
                                    <div class="mb-3">
                                        <input type="text" class="form-control" name="pickup" placeholder="Pickup Location" required>
                                    </div>
                                    <div class="mb-3">
                                        <input type="text" class="form-control" name="dropoff" placeholder="Drop-off Location" required>
                                    </div>
                                    <button type="submit" class="btn btn-book">Book Now</button>
                                </form>
                            </c:when>
                            <c:otherwise>
                                <a href="rider_login.jsp" class="btn btn-book">Login to Book</a>
                            </c:otherwise>
                        </c:choose>
                    </div>
                </div>
            </div>
        </c:forEach>
    </div>
</div>

<!-- Footer -->
<footer>
    <div class="container">
        <div class="footer-content">
            <div class="footer-section">
                <h3>About RideEasy</h3>
                <p>Your trusted partner for comfortable and reliable transportation services. We're committed to providing the best cab booking experience.</p>
            </div>
            <div class="footer-section">
                <h3>Quick Links</h3>
                <ul>
                    <li><a href="#">Home</a></li>
                    <li><a href="#">About Us</a></li>
                    <li><a href="#">Services</a></li>
                    <li><a href="#">Contact</a></li>
                </ul>
            </div>
            <div class="footer-section">
                <h3>Contact Us</h3>
                <ul>
                    <li><i class="fas fa-phone"></i> +1 234 567 890</li>
                    <li><i class="fas fa-envelope"></i> info@rideeasy.com</li>
                    <li><i class="fas fa-map-marker-alt"></i> 123 Street, City, Country</li>
                </ul>
            </div>
            <div class="footer-section">
                <h3>Follow Us</h3>
                <div class="social-links">
                    <a href="#"><i class="fab fa-facebook"></i></a>
                    <a href="#"><i class="fab fa-twitter"></i></a>
                    <a href="#"><i class="fab fa-instagram"></i></a>
                    <a href="#"><i class="fab fa-linkedin"></i></a>
                </div>
            </div>
        </div>
        <div class="footer-bottom">
            <p>© 2024 RideEasy. All rights reserved.</p>
        </div>
    </div>
</footer>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>