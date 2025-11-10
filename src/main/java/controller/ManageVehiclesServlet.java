package controller;

import jakarta.servlet.ServletException;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import model.Vehicle;
import model.Driver;
import service.FileHandle;

import java.io.IOException;
import java.util.List;

public class ManageVehiclesServlet extends HttpServlet {
    private FileHandle fileHandle;

    @Override
    public void init() throws ServletException {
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
            String contextPath = getServletContext().getRealPath("");
            List<Vehicle> vehicles = fileHandle.getAllVehicles(contextPath);
            List<Driver> drivers = fileHandle.getAllDrivers(contextPath);
            request.setAttribute("vehicles", vehicles);
            request.setAttribute("drivers", drivers);
            request.getRequestDispatcher("/pages/manageVehicles.jsp").forward(request, response);
        } catch (Exception e) {
            request.setAttribute("error", "Error loading vehicles: " + e.getMessage());
            request.getRequestDispatcher("/pages/manageVehicles.jsp").forward(request, response);
        }
    }

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        String action = request.getParameter("action");
        String contextPath = getServletContext().getRealPath("");

        try {
            if ("addVehicle".equals(action)) {
                String vehicleId = request.getParameter("vehicleId");
                String type = request.getParameter("type");
                int capacity = Integer.parseInt(request.getParameter("capacity"));
                String driverId = request.getParameter("driverId");
                Vehicle vehicle = new Vehicle(vehicleId, type, capacity, driverId);
                fileHandle.saveVehicle(vehicle, contextPath);
                request.setAttribute("success", "Vehicle added successfully.");
            } else if ("editVehicle".equals(action)) {
                String vehicleId = request.getParameter("vehicleId");
                String type = request.getParameter("type");
                int capacity = Integer.parseInt(request.getParameter("capacity"));
                String driverId = request.getParameter("driverId");
                Vehicle vehicle = new Vehicle(vehicleId, type, capacity, driverId);
                fileHandle.updateVehicle(vehicle, contextPath);
                request.setAttribute("success", "Vehicle updated successfully.");
            } else if ("deleteVehicle".equals(action)) {
                String vehicleId = request.getParameter("vehicleId");
                fileHandle.deleteVehicle(vehicleId, contextPath);
                request.setAttribute("success", "Vehicle deleted successfully.");
            }

            doGet(request, response);
        } catch (Exception e) {
            request.setAttribute("error", "Error processing action: " + e.getMessage());
            doGet(request, response);
        }
    }
}