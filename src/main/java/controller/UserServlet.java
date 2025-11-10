package controller;

import jakarta.servlet.ServletException;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import model.Driver;
import model.RideBooking;
import model.Rider;
import service.DriverAvailServ;
import service.DriverServ;
import service.FileHandle;

import java.io.IOException;
import java.time.LocalDateTime;
import java.util.List;
import java.util.UUID;

public class UserServlet extends HttpServlet {
    private FileHandle fileHandle;
    private DriverServ driverServ;
    private DriverAvailServ driverAvailServ;

    @Override
    public void init() throws ServletException {
        fileHandle = new FileHandle();
        driverServ = new DriverServ();
        driverAvailServ = new DriverAvailServ();
    }

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        HttpSession session = request.getSession(false);
        // Check if user is logged in and is a rider
        if (session == null || !"user".equalsIgnoreCase((String) session.getAttribute("role"))) {
            response.sendRedirect("pages/login.jsp?role=user");
            return;
        }

        try {
            String riderId = (String) session.getAttribute("riderId");
            String contextPath = getServletContext().getRealPath("/");

            // Fetch user data
            Rider rider = fileHandle.getRiderById(riderId, contextPath);
            List<RideBooking> bookings = fileHandle.getBookingsByRider(riderId, contextPath);
            List<Driver> availableDrivers = fileHandle.getAvailableDrivers(contextPath);
            // Sort drivers by rating
            availableDrivers = driverServ.sortDriversByRating(availableDrivers);

            // Set attributes for JSP
            request.setAttribute("rider", rider);
            request.setAttribute("bookings", bookings);
            request.setAttribute("availableDrivers", availableDrivers);

            // Forward to dashboard
            request.getRequestDispatcher("pages/userDashboard.jsp").forward(request, response);
        } catch (Exception e) {
            request.setAttribute("error", "Failed to load dashboard data: " + e.getMessage());
            request.getRequestDispatcher("pages/userDashboard.jsp").forward(request, response);
        }
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        HttpSession session = request.getSession(false);
        if (session == null || !"user".equalsIgnoreCase((String) session.getAttribute("role"))) {
            response.sendRedirect("pages/login.jsp?role=user");
            return;
        }

        String action = request.getParameter("action");
        String riderId = (String) session.getAttribute("riderId");
        String contextPath = getServletContext().getRealPath("/");

        try {
            switch (action != null ? action : "") {
                case "bookRide":
                    String pickup = request.getParameter("pickup");
                    String dropoff = request.getParameter("dropoff");
                    String bookingDate = request.getParameter("bookingDate");
                    String bookingTime = request.getParameter("bookingTime");
                    String fareStr = request.getParameter("fare");
                    // Validate inputs
                    if (pickup == null || dropoff == null || bookingDate == null || bookingTime == null || fareStr == null ||
                            pickup.trim().isEmpty() || dropoff.trim().isEmpty() || bookingDate.trim().isEmpty() ||
                            bookingTime.trim().isEmpty() || fareStr.trim().isEmpty()) {
                        request.setAttribute("error", "Please fill in all booking details.");
                        doGet(request, response);
                        return;
                    }
                    try {
                        double fare = Double.parseDouble(fareStr);
                        // Get available drivers
                        List<Driver> availableDrivers = fileHandle.getAvailableDrivers(contextPath);
                        Driver assignedDriver = null;
                        // Check availability and sort by rating
                        for (Driver driver : driverServ.sortDriversByRating(availableDrivers)) {
                            if (driverAvailServ.isDriverAvailable(driver.getId(), bookingDate, bookingTime, contextPath)) {
                                assignedDriver = driver;
                                break;
                            }
                        }
                        if (assignedDriver == null) {
                            request.setAttribute("error", "No drivers available at the specified time.");
                            doGet(request, response);
                            return;
                        }
                        // Create booking
                        String bookingId = UUID.randomUUID().toString();
                        RideBooking booking = new RideBooking(bookingId, riderId, assignedDriver.getId(), pickup, dropoff,
                                fare, LocalDateTime.now(), "pending"); // Added LocalDateTime.now()
                        fileHandle.saveBooking(booking, contextPath); // Replaced createBooking
                        request.setAttribute("success", "Ride booked successfully with Driver: " + assignedDriver.getName());
                    } catch (NumberFormatException e) {
                        request.setAttribute("error", "Invalid fare format.");
                    }
                    break;

                case "updateProfile":
                    String username = request.getParameter("username");
                    String email = request.getParameter("email");
                    String password = request.getParameter("password");
                    // Validate inputs
                    if (username == null || email == null || username.trim().isEmpty() || email.trim().isEmpty()) {
                        request.setAttribute("error", "Please provide valid profile details.");
                        doGet(request, response);
                        return;
                    }
                    fileHandle.updateRiderProfile(riderId, username, email, password, contextPath);
                    session.setAttribute("username", username);
                    request.setAttribute("success", "Profile updated successfully!");
                    break;

                case "cancelBooking":
                    String bookingId = request.getParameter("bookingId");
                    if (bookingId == null || bookingId.trim().isEmpty()) {
                        request.setAttribute("error", "Invalid booking ID.");
                        doGet(request, response);
                        return;
                    }
                    fileHandle.updateBookingStatus(bookingId, "cancelled", contextPath);
                    request.setAttribute("success", "Booking cancelled successfully.");
                    break;

                default:
                    request.setAttribute("error", "Invalid action.");
            }
            doGet(request, response);
        } catch (Exception e) {
            request.setAttribute("error", "Action failed: " + e.getMessage());
            doGet(request, response);
        }
    }
}