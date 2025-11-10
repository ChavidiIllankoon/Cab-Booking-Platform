package controller;

import jakarta.servlet.ServletException;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import model.Driver;
import model.Rider;
import model.RideBooking;
import service.FileHandle;

import java.io.IOException;
import java.util.List;

public class AdminServlet extends HttpServlet {
    private FileHandle fileHandle;

    @Override
    public void init() throws ServletException {
        // Initialize FileHandle (could be injected via dependency injection in a real app)
        fileHandle = new FileHandle();
    }

    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        // Check if user is admin
        String role = (String) request.getSession().getAttribute("role");
        if (!"admin".equals(role)) {
            response.sendRedirect(request.getContextPath() + "/pages/login.jsp?role=admin");
            return;
        }

        try {
            // Get data using FileHandle
            String contextPath = getServletContext().getRealPath("");
            List<Rider> riders = fileHandle.getAllUsers(contextPath);
            List<Driver> drivers = fileHandle.getAllDrivers(contextPath);
            List<RideBooking> bookings = fileHandle.getAllBookings(contextPath);

            // Calculate metrics
            long activeRiders = riders.stream()
                    .filter(r -> "active".equalsIgnoreCase(r.getRole()))
                    .count();
            long activeDrivers = drivers.stream()
                    .filter(Driver::isAvailable)
                    .count();
            long completedBookings = bookings.stream()
                    .filter(b -> "completed".equalsIgnoreCase(b.getStatus()))
                    .count();
            long pendingBookings = bookings.stream()
                    .filter(b -> "pending".equalsIgnoreCase(b.getStatus()))
                    .count();

            // Set request attributes
            request.setAttribute("activeRiders", activeRiders);
            request.setAttribute("activeDrivers", activeDrivers);
            request.setAttribute("completedBookings", completedBookings);
            request.setAttribute("pendingBookings", pendingBookings);
            request.setAttribute("riders", riders);
            request.setAttribute("drivers", drivers);
            request.setAttribute("bookings", bookings);

            // Forward to adminDashboard.jsp
            request.getRequestDispatcher("/pages/adminDashboard.jsp").forward(request, response);

        } catch (Exception e) {
            request.setAttribute("error", "Error loading dashboard: " + e.getMessage());
            request.getRequestDispatcher("/pages/adminDashboard.jsp").forward(request, response);
        }
    }

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        String action = request.getParameter("action");
        String contextPath = getServletContext().getRealPath("");

        try {
            if ("approveDriver".equals(action)) {
                String driverId = request.getParameter("driverId");
                fileHandle.updateDriverStatus(driverId, "active", contextPath);
                request.setAttribute("success", "Driver ID " + driverId + " approved.");
            } else if ("deleteDriver".equals(action)) {
                String driverId = request.getParameter("driverId");
                fileHandle.deleteDriver(driverId, contextPath);
                request.setAttribute("success", "Driver ID " + driverId + " deleted.");
            } else if ("approveRider".equals(action)) {
                String riderId = request.getParameter("riderId");
                fileHandle.updateRiderStatus(riderId, "active", contextPath);
                request.setAttribute("success", "Rider ID " + riderId + " approved.");
            } else if ("deleteRider".equals(action)) {
                String riderId = request.getParameter("riderId");
                fileHandle.deleteRider(riderId, contextPath);
                request.setAttribute("success", "Rider ID " + riderId + " deleted.");
            } else if ("cancelBooking".equals(action)) {
                String bookingId = request.getParameter("bookingId");
                fileHandle.updateBookingStatus(bookingId, "cancelled", contextPath);
                request.setAttribute("success", "Booking ID " + bookingId + " cancelled.");
            }

            // Refresh dashboard
            doGet(request, response);

        } catch (Exception e) {
            request.setAttribute("error", "Error processing action: " + e.getMessage());
            doGet(request, response);
        }
    }
}