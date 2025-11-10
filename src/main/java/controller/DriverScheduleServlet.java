package controller;

import jakarta.servlet.ServletException;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import service.DriverAvailServ;

import java.io.IOException;
import java.util.List;
import java.util.regex.Pattern;

public class DriverScheduleServlet extends HttpServlet {
    private DriverAvailServ driverAvailServ;

    @Override
    public void init() throws ServletException {
        driverAvailServ = new DriverAvailServ();
    }

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        HttpSession session = request.getSession(false);
        // Check if user is logged in and is an admin
        if (session == null || !"admin".equalsIgnoreCase((String) session.getAttribute("role"))) {
            response.sendRedirect("pages/login.jsp?role=admin");
            return;
        }

        try {
            String driverId = request.getParameter("driverId");
            if (driverId == null || driverId.trim().isEmpty()) {
                request.setAttribute("error", "Driver ID is required.");
                request.getRequestDispatcher("pages/manageDrivers.jsp").forward(request, response);
                return;
            }

            String contextPath = getServletContext().getRealPath("/");
            List<String> schedules = driverAvailServ.getDriverSchedules(driverId, contextPath);
            request.setAttribute("schedules", schedules);
            request.setAttribute("driverId", driverId);
            request.getRequestDispatcher("pages/driverSchedule.jsp").forward(request, response);
        } catch (Exception e) {
            request.setAttribute("error", "Failed to load schedules: " + e.getMessage());
            request.getRequestDispatcher("pages/driverSchedule.jsp").forward(request, response);
        }
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        HttpSession session = request.getSession(false);
        if (session == null || !"admin".equalsIgnoreCase((String) session.getAttribute("role"))) {
            response.sendRedirect("pages/login.jsp?role=admin");
            return;
        }

        String action = request.getParameter("action");
        String contextPath = getServletContext().getRealPath("/");

        try {
            if ("addSchedule".equals(action)) {
                String driverId = request.getParameter("driverId");
                String date = request.getParameter("date");
                String startTime = request.getParameter("startTime");
                String endTime = request.getParameter("endTime");

                // Validate inputs
                if (driverId == null || date == null || startTime == null || endTime == null ||
                        driverId.trim().isEmpty() || date.trim().isEmpty() ||
                        startTime.trim().isEmpty() || endTime.trim().isEmpty()) {
                    request.setAttribute("error", "Please fill in all schedule details.");
                    request.setAttribute("driverId", driverId);
                    doGet(request, response);
                    return;
                }

                // Validate date (YYYY-MM-DD) and time (HH:MM) formats
                Pattern datePattern = Pattern.compile("\\d{4}-\\d{2}-\\d{2}");
                Pattern timePattern = Pattern.compile("\\d{2}:\\d{2}");
                if (!datePattern.matcher(date).matches() ||
                        !timePattern.matcher(startTime).matches() ||
                        !timePattern.matcher(endTime).matches()) {
                    request.setAttribute("error", "Invalid date or time format. Use YYYY-MM-DD for date and HH:MM for time.");
                    request.setAttribute("driverId", driverId);
                    doGet(request, response);
                    return;
                }

                // Validate startTime < endTime
                if (startTime.compareTo(endTime) >= 0) {
                    request.setAttribute("error", "Start time must be before end time.");
                    request.setAttribute("driverId", driverId);
                    doGet(request, response);
                    return;
                }

                // Add schedule
                driverAvailServ.addDriverSchedule(driverId, date, startTime, endTime, contextPath);
                request.setAttribute("success", "Schedule added successfully.");
                request.setAttribute("driverId", driverId);
            } else {
                request.setAttribute("error", "Invalid action.");
            }
            doGet(request, response);
        } catch (Exception e) {
            request.setAttribute("error", "Action failed: " + e.getMessage());
            request.setAttribute("driverId", request.getParameter("driverId"));
            doGet(request, response);
        }
    }
}