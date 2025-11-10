package controller;

import model.Driver;
import model.Vehicle;
import service.FileHandle;

import jakarta.servlet.ServletException;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.util.ArrayList;
import java.util.List;

public class VehicleServlet extends HttpServlet {
    private FileHandle fileHandle;

    @Override
    public void init() throws ServletException {
        fileHandle = new FileHandle();
    }

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        try {
            // Fetch vehicles and available drivers
            List<Vehicle> vehicles = fileHandle.getAllVehicles(request.getServletContext().getRealPath("/"));
            List<Driver> availableDrivers = fileHandle.getAvailableDrivers(request.getServletContext().getRealPath("/"));

            // Create a list to store vehicle-driver pairs
            List<VehicleDriverPair> vehicleDriverPairs = new ArrayList<>();
            for (Vehicle vehicle : vehicles) {
                for (Driver driver : availableDrivers) {
                    if (vehicle.getDriverId().equals(driver.getDriverId())) {
                        vehicleDriverPairs.add(new VehicleDriverPair(vehicle, driver));
                    }
                }
            }

            // Set the vehicle-driver pairs as a request attribute
            request.setAttribute("vehicleDriverPairs", vehicleDriverPairs);
            // Forward to index.jsp
            request.getRequestDispatcher("/pages/index.jsp").forward(request, response);
        } catch (Exception e) {
            e.printStackTrace();
            request.setAttribute("error", "An error occurred while loading vehicles. Please try again.");
            request.getRequestDispatcher("/pages/error.jsp").forward(request, response);
        }
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        try {
            // Handle booking form submission
            String riderId = (String) request.getSession().getAttribute("riderId");
            if (riderId == null) {
                request.setAttribute("error", "Please log in to book a ride.");
                doGet(request, response); // Reload the page with error
                return;
            }

            String vehicleId = request.getParameter("vehicleId");
            String driverId = request.getParameter("driverId");
            String pickup = request.getParameter("pickup");
            String dropoff = request.getParameter("dropoff");

            if (pickup == null || pickup.trim().isEmpty() || dropoff == null || dropoff.trim().isEmpty()) {
                request.setAttribute("error", "Pickup and drop-off locations are required.");
                doGet(request, response);
                return;
            }

            // Create a booking
            fileHandle.createBooking(riderId, driverId, pickup, dropoff, request.getServletContext().getRealPath("/"));
            request.setAttribute("success", "Ride booked successfully!");
            doGet(request, response); // Reload the page with success message
        } catch (Exception e) {
            e.printStackTrace();
            request.setAttribute("error", "An error occurred while booking the ride. Please try again.");
            doGet(request, response);
        }
    }

    // Helper class to store vehicle-driver pairs
    public static class VehicleDriverPair {
        private Vehicle vehicle;
        private Driver driver;

        public VehicleDriverPair(Vehicle vehicle, Driver driver) {
            this.vehicle = vehicle;
            this.driver = driver;
        }

        public Vehicle getVehicle() { return vehicle; }
        public Driver getDriver() { return driver; }
    }
}