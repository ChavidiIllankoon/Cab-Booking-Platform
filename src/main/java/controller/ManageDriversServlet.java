package controller;

import jakarta.servlet.ServletException;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import model.Driver;
import service.FileHandle;

import java.io.IOException;
import java.util.List;
import java.util.UUID;

public class ManageDriversServlet extends HttpServlet {
    private FileHandle fileHandle;

    @Override
    public void init() throws ServletException {
        fileHandle = new FileHandle();
    }

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        // Check if user is admin
        String role = (String) request.getSession().getAttribute("role");
        if (!"admin".equals(role)) {
            response.sendRedirect(request.getContextPath() + "/pages/login.jsp?role=admin");
            return;
        }

        try {
            String contextPath = getServletContext().getRealPath("/");
            List<Driver> drivers = fileHandle.getAllDrivers(contextPath);
            request.setAttribute("drivers", drivers);
            request.getRequestDispatcher("/pages/manageDrivers.jsp").forward(request, response);
        } catch (Exception e) {
            request.setAttribute("error", "Error loading drivers: " + e.getMessage());
            request.getRequestDispatcher("/pages/manageDrivers.jsp").forward(request, response);
        }
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        String action = request.getParameter("action");
        String contextPath = getServletContext().getRealPath("/");

        try {
            if (action == null || action.trim().isEmpty()) {
                throw new IllegalArgumentException("No action specified.");
            }

            switch (action) {
                case "addDriver":
                    String name = validateString(request.getParameter("name"), "Name");
                    String password = validateString(request.getParameter("password"), "Password");
                    double rating = validateRating(request.getParameter("rating"));
                    boolean isAvailable = Boolean.parseBoolean(request.getParameter("isAvailable"));
                    String driverId = UUID.randomUUID().toString();
                    Driver newDriver = new Driver(driverId, name, password, rating, isAvailable);
                    fileHandle.saveDriver(newDriver, contextPath);
                    request.setAttribute("success", "Driver added successfully.");
                    break;

                case "editDriver":
                    String editDriverId = validateString(request.getParameter("driverId"), "Driver ID");
                    String editName = validateString(request.getParameter("name"), "Name");
                    String editPassword = validateString(request.getParameter("password"), "Password");
                    double editRating = validateRating(request.getParameter("rating"));
                    boolean editIsAvailable = Boolean.parseBoolean(request.getParameter("isAvailable"));
                    Driver updatedDriver = new Driver(editDriverId, editName, editPassword, editRating, editIsAvailable);
                    fileHandle.updateDriver(updatedDriver, contextPath);
                    request.setAttribute("success", "Driver updated successfully.");
                    break;

                case "deleteDriver":
                    String deleteDriverId = validateString(request.getParameter("driverId"), "Driver ID");
                    fileHandle.deleteDriver(deleteDriverId, contextPath);
                    request.setAttribute("success", "Driver deleted successfully.");
                    break;

                default:
                    throw new IllegalArgumentException("Invalid action: " + action);
            }

            doGet(request, response);
        } catch (IllegalArgumentException e) {
            request.setAttribute("error", e.getMessage());
            doGet(request, response);
        } catch (Exception e) {
            request.setAttribute("error", "Error processing action: " + e.getMessage());
            doGet(request, response);
        }
    }

    // Helper method to validate non-empty strings
    private String validateString(String value, String fieldName) {
        if (value == null || value.trim().isEmpty()) {
            throw new IllegalArgumentException(fieldName + " is required.");
        }
        return value.trim();
    }

    // Helper method to validate rating
    private double validateRating(String ratingStr) {
        try {
            double rating = Double.parseDouble(ratingStr);
            if (rating < 0 || rating > 5) {
                throw new IllegalArgumentException("Rating must be between 0 and 5.");
            }
            return rating;
        } catch (NumberFormatException e) {
            throw new IllegalArgumentException("Invalid rating format.");
        }
    }
}