package controller;

import jakarta.servlet.ServletException;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import model.Driver;
import model.RideBooking;
import model.Rider;
import model.Schedule;
import service.FileHandle;

import java.io.IOException;
import java.time.LocalDateTime;
import java.time.format.DateTimeFormatter;
import java.time.format.DateTimeParseException;
import java.util.Collections;
import java.util.List;
import java.util.UUID;

public class DriverServlet extends HttpServlet {
    private FileHandle fileHandle;
    private static final int PAGE_SIZE = 10; // Number of bookings per page
    private static final DateTimeFormatter DATETIME_FORMAT = DateTimeFormatter.ISO_LOCAL_DATE_TIME;

    @Override
    public void init() throws ServletException {
        fileHandle = new FileHandle();
    }

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        HttpSession session = request.getSession(false);
        // Check if user is logged in and is a driver
        if (session == null || !"driver".equalsIgnoreCase((String) session.getAttribute("role"))) {
            response.sendRedirect(request.getContextPath() + "/pages/login.jsp?role=driver");
            return;
        }

        try {
            String contextPath = getServletContext().getRealPath("/");
            String driverId = (String) session.getAttribute("driverId");
            String pageParam = request.getParameter("page");
            int page = pageParam != null && !pageParam.isEmpty() ? Integer.parseInt(pageParam) : 1;
            if (page < 1) page = 1;

            // Fetch driver profile
            Driver driver = fileHandle.getDriverById(driverId, contextPath);
            if (driver == null) {
                request.setAttribute("error", "Driver profile not found.");
                request.getRequestDispatcher("/pages/login.jsp?role=driver").forward(request, response);
                return;
            }

            // Fetch schedules
            List<Schedule> schedules = fileHandle.getSchedulesByDriverId(driverId, contextPath);

            // Fetch assigned bookings
            List<RideBooking> allBookings = fileHandle.getBookingsByDriverId(driverId, contextPath);
            List<RideBooking> paginatedBookings = paginate(allBookings, page);
            int totalBookingPages = (int) Math.ceil((double) allBookings.size() / PAGE_SIZE);

            // Fetch all riders for booking details
            List<Rider> riders = fileHandle.getAllUsers(contextPath);

            // Set attributes for JSP
            request.setAttribute("driver", driver);
            request.setAttribute("schedules", schedules);
            request.setAttribute("bookings", paginatedBookings);
            request.setAttribute("riders", riders);
            request.setAttribute("currentPage", page);
            request.setAttribute("totalBookingPages", totalBookingPages);

            // Forward to driver dashboard
            request.getRequestDispatcher("/pages/driverDashboard.jsp").forward(request, response);
        } catch (NumberFormatException e) {
            request.setAttribute("error", "Invalid page number.");
            request.getRequestDispatcher("/pages/driverDashboard.jsp").forward(request, response);
        } catch (Exception e) {
            e.printStackTrace();
            request.setAttribute("error", "Failed to load driver data: " + e.getMessage());
            request.getRequestDispatcher("/pages/driverDashboard.jsp").forward(request, response);
        }
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        HttpSession session = request.getSession(false);
        if (session == null || !"driver".equalsIgnoreCase((String) session.getAttribute("role"))) {
            response.sendRedirect(request.getContextPath() + "/pages/login.jsp?role=driver");
            return;
        }

        String action = request.getParameter("action");
        String contextPath = getServletContext().getRealPath("/");
        String driverId = (String) session.getAttribute("driverId");

        try {
            if (action == null || action.trim().isEmpty()) {
                throw new IllegalArgumentException("No action specified.");
            }

            switch (action) {
                case "addSchedule":
                    Schedule schedule = validateSchedule(request, driverId);
                    fileHandle.saveSchedule(schedule, contextPath);
                    request.setAttribute("success", "Schedule added successfully.");
                    break;

                case "updateAvailability":
                    boolean available = validateAvailability(request.getParameter("available"));
                    Driver driver = fileHandle.getDriverById(driverId, contextPath);
                    if (driver != null) {
                        driver = new Driver(driver.getDriverId(), driver.getName(), driver.getPassword(), driver.getRating(), available);
                        fileHandle.updateDriver(driver, contextPath);
                        request.setAttribute("success", "Availability updated successfully.");
                    } else {
                        throw new IllegalArgumentException("Driver not found.");
                    }
                    break;

                case "acceptBooking":
                    String bookingId = validateId(request.getParameter("bookingId"), "Booking ID");
                    fileHandle.updateBookingStatus(bookingId, "accepted", contextPath);
                    request.setAttribute("success", "Booking accepted successfully.");
                    break;

                case "completeBooking":
                    bookingId = validateId(request.getParameter("bookingId"), "Booking ID");
                    fileHandle.updateBookingStatus(bookingId, "completed", contextPath);
                    request.setAttribute("success", "Booking completed successfully.");
                    break;

                default:
                    throw new IllegalArgumentException("Invalid action: " + action);
            }

            // Reload driver dashboard
            doGet(request, response);
        } catch (IllegalArgumentException e) {
            request.setAttribute("error", e.getMessage());
            doGet(request, response);
        } catch (Exception e) {
            e.printStackTrace();
            request.setAttribute("error", "Action failed: " + e.getMessage());
            doGet(request, response);
        }
    }

    // Helper method for pagination
    private <T> List<T> paginate(List<T> list, int page) {
        int start = (page - 1) * PAGE_SIZE;
        int end = Math.min(start + PAGE_SIZE, list.size());
        if (start >= list.size() || start < 0) {
            return Collections.emptyList();
        }
        return list.subList(start, end);
    }

    // Helper method for ID validation
    private String validateId(String id, String fieldName) {
        if (id == null || id.trim().isEmpty()) {
            throw new IllegalArgumentException(fieldName + " is required.");
        }
        return id;
    }

    // Helper method for availability validation
    private boolean validateAvailability(String available) {
        if (available == null || (!available.equals("true") && !available.equals("false"))) {
            throw new IllegalArgumentException("Availability must be 'true' or 'false'.");
        }
        return Boolean.parseBoolean(available);
    }

    // Helper method for schedule validation
    private Schedule validateSchedule(HttpServletRequest request, String driverId) {
        String startTimeStr = request.getParameter("startTime");
        String endTimeStr = request.getParameter("endTime");
        String available = request.getParameter("available");

        if (startTimeStr == null || endTimeStr == null || available == null) {
            throw new IllegalArgumentException("Start time, end time, and availability are required.");
        }

        try {
            LocalDateTime startTime = LocalDateTime.parse(startTimeStr, DATETIME_FORMAT);
            LocalDateTime endTime = LocalDateTime.parse(endTimeStr, DATETIME_FORMAT);
            boolean isAvailable = validateAvailability(available);

            if (startTime.isAfter(endTime)) {
                throw new IllegalArgumentException("Start time must be before end time.");
            }
            if (startTime.isBefore(LocalDateTime.now())) {
                throw new IllegalArgumentException("Start time cannot be in the past.");
            }

            String scheduleId = UUID.randomUUID().toString();
            return new Schedule(scheduleId, driverId, startTime, endTime, isAvailable);
        } catch (DateTimeParseException e) {
            throw new IllegalArgumentException("Invalid date format for start or end time. Use YYYY-MM-DDThh:mm:ss.");
        }
    }
}