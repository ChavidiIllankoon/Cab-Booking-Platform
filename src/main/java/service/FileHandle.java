package service;

import model.Driver;
import model.Rider;
import model.RideBooking;
import model.Schedule;
import model.Vehicle;

import java.io.*;
import java.time.LocalDateTime;
import java.util.ArrayList;
import java.util.List;
import java.util.UUID;

public class FileHandle {
    private static final String USERS_FILE = "users.txt";
    private static final String DRIVERS_FILE = "drivers.txt";
    private static final String BOOKINGS_FILE = "bookings.txt";
    private static final String AVAILABILITY_FILE = "driver_availability.txt";
    private static final String VEHICLES_FILE = "vehicles.txt";
    private static final String AUDIT_FILE = "audit.txt";

    private String getFilePath(String fileName, String contextPath) {
        return contextPath + "/data/" + fileName;
    }

    private void logAudit(String action, String details, String contextPath) {
        try (BufferedWriter writer = new BufferedWriter(new FileWriter(getFilePath(AUDIT_FILE, contextPath), true))) {
            writer.write(LocalDateTime.now() + "," + action + "," + details);
            writer.newLine();
        } catch (IOException e) {
            e.printStackTrace();
        }
    }

    // --- Vehicles CRUD ---
    public List<Vehicle> getAllVehicles(String contextPath) {
        List<Vehicle> vehicles = new ArrayList<>();
        try (BufferedReader reader = new BufferedReader(new FileReader(getFilePath(VEHICLES_FILE, contextPath)))) {
            String line;
            while ((line = reader.readLine()) != null) {
                String[] parts = line.split(",");
                if (parts.length == 4) {
                    vehicles.add(new Vehicle(parts[0], parts[1], Integer.parseInt(parts[2]), parts[3]));
                }
            }
        } catch (IOException e) {
            e.printStackTrace();
        }
        return vehicles;
    }

    public void saveVehicle(Vehicle vehicle, String contextPath) {
        try (BufferedWriter writer = new BufferedWriter(new FileWriter(getFilePath(VEHICLES_FILE, contextPath), true))) {
            writer.write(vehicle.getVehicleId() + "," + vehicle.getModel() + "," + vehicle.getPassengerCapacity() + "," + vehicle.getDriverId());
            writer.newLine();
            logAudit("SAVE_VEHICLE", "Vehicle ID: " + vehicle.getVehicleId(), contextPath);
        } catch (IOException e) {
            e.printStackTrace();
        }
    }

    public void updateVehicle(Vehicle vehicle, String contextPath) {
        List<Vehicle> vehicles = getAllVehicles(contextPath);
        try (BufferedWriter writer = new BufferedWriter(new FileWriter(getFilePath(VEHICLES_FILE, contextPath)))) {
            for (Vehicle v : vehicles) {
                if (v.getVehicleId().equals(vehicle.getVehicleId())) {
                    v = vehicle;
                }
                writer.write(v.getVehicleId() + "," + v.getModel() + "," + v.getPassengerCapacity() + "," + v.getDriverId());
                writer.newLine();
            }
            logAudit("UPDATE_VEHICLE", "Vehicle ID: " + vehicle.getVehicleId(), contextPath);
        } catch (IOException e) {
            e.printStackTrace();
        }
    }

    public void deleteVehicle(String vehicleId, String contextPath) {
        List<Vehicle> vehicles = getAllVehicles(contextPath);
        try (BufferedWriter writer = new BufferedWriter(new FileWriter(getFilePath(VEHICLES_FILE, contextPath)))) {
            for (Vehicle vehicle : vehicles) {
                if (!vehicle.getVehicleId().equals(vehicleId)) {
                    writer.write(vehicle.getVehicleId() + "," + vehicle.getModel() + "," + vehicle.getPassengerCapacity() + "," + vehicle.getDriverId());
                    writer.newLine();
                }
            }
            logAudit("DELETE_VEHICLE", "Vehicle ID: " + vehicleId, contextPath);
        } catch (IOException e) {
            e.printStackTrace();
        }
    }

    // --- Users (Riders) CRUD ---
    public void saveUser(Rider user, String contextPath) {
        try (BufferedWriter writer = new BufferedWriter(new FileWriter(getFilePath(USERS_FILE, contextPath), true))) {
            writer.write(user.getRiderId() + "," + user.getUsername() + "," + user.getPassword() + "," +
                    user.getEmail() + "," + user.getRole());
            writer.newLine();
            logAudit("SAVE_USER", "User ID: " + user.getRiderId(), contextPath);
        } catch (IOException e) {
            e.printStackTrace();
        }
    }

    public Rider getUserByUsername(String username, String contextPath) {
        try (BufferedReader reader = new BufferedReader(new FileReader(getFilePath(USERS_FILE, contextPath)))) {
            String line;
            while ((line = reader.readLine()) != null) {
                String[] parts = line.split(",");
                if (parts.length == 5 && parts[1].equals(username)) {
                    return new Rider(parts[0], parts[1], parts[2], parts[3], parts[4]);
                }
            }
        } catch (IOException e) {
            e.printStackTrace();
        }
        return null;
    }

    public Rider getRiderById(String riderId, String contextPath) {
        try (BufferedReader reader = new BufferedReader(new FileReader(getFilePath(USERS_FILE, contextPath)))) {
            String line;
            while ((line = reader.readLine()) != null) {
                String[] parts = line.split(",");
                if (parts.length == 5 && parts[0].equals(riderId)) {
                    return new Rider(parts[0], parts[1], parts[2], parts[3], parts[4]);
                }
            }
        } catch (IOException e) {
            e.printStackTrace();
        }
        return null;
    }

    public List<Rider> getAllUsers(String contextPath) {
        List<Rider> users = new ArrayList<>();
        try (BufferedReader reader = new BufferedReader(new FileReader(getFilePath(USERS_FILE, contextPath)))) {
            String line;
            while ((line = reader.readLine()) != null) {
                String[] parts = line.split(",");
                if (parts.length == 5) {
                    users.add(new Rider(parts[0], parts[1], parts[2], parts[3], parts[4]));
                }
            }
        } catch (IOException e) {
            e.printStackTrace();
        }
        return users;
    }

    public void updateRiderProfile(String riderId, String username, String email, String password, String contextPath) {
        List<Rider> users = getAllUsers(contextPath);
        try (BufferedWriter writer = new BufferedWriter(new FileWriter(getFilePath(USERS_FILE, contextPath)))) {
            for (Rider user : users) {
                if (user.getRiderId().equals(riderId)) {
                    user = new Rider(riderId, username, password != null && !password.isEmpty() ? password : user.getPassword(),
                            email, user.getRole());
                }
                writer.write(user.getRiderId() + "," + user.getUsername() + "," + user.getPassword() + "," +
                        user.getEmail() + "," + user.getRole());
                writer.newLine();
            }
            logAudit("UPDATE_RIDER_PROFILE", "Rider ID: " + riderId, contextPath);
        } catch (IOException e) {
            e.printStackTrace();
        }
    }

    public void updateRiderStatus(String riderId, String status, String contextPath) {
        List<Rider> users = getAllUsers(contextPath);
        try (BufferedWriter writer = new BufferedWriter(new FileWriter(getFilePath(USERS_FILE, contextPath)))) {
            for (Rider user : users) {
                if (user.getRiderId().equals(riderId)) {
                    user = new Rider(user.getRiderId(), user.getUsername(), user.getPassword(), user.getEmail(), status);
                }
                writer.write(user.getRiderId() + "," + user.getUsername() + "," + user.getPassword() + "," +
                        user.getEmail() + "," + user.getRole());
                writer.newLine();
            }
            logAudit("UPDATE_RIDER_STATUS", "Rider ID: " + riderId + ", Status: " + status, contextPath);
        } catch (IOException e) {
            e.printStackTrace();
        }
    }

    public void deleteRider(String riderId, String contextPath) {
        List<Rider> users = getAllUsers(contextPath);
        try (BufferedWriter writer = new BufferedWriter(new FileWriter(getFilePath(USERS_FILE, contextPath)))) {
            for (Rider user : users) {
                if (!user.getRiderId().equals(riderId)) {
                    writer.write(user.getRiderId() + "," + user.getUsername() + "," + user.getPassword() + "," +
                            user.getEmail() + "," + user.getRole());
                    writer.newLine();
                }
            }
            logAudit("DELETE_RIDER", "Rider ID: " + riderId, contextPath);
        } catch (IOException e) {
            e.printStackTrace();
        }
    }

    // --- Drivers CRUD ---
    public void saveDriver(Driver driver, String contextPath) {
        try (BufferedWriter writer = new BufferedWriter(new FileWriter(getFilePath(DRIVERS_FILE, contextPath), true))) {
            writer.write(driver.getDriverId() + "," + driver.getName() + "," + driver.getPassword() + "," +
                    driver.getRating() + "," + driver.isAvailable());
            writer.newLine();
            logAudit("SAVE_DRIVER", "Driver ID: " + driver.getDriverId(), contextPath);
        } catch (IOException e) {
            e.printStackTrace();
        }
    }

    public Driver getDriverById(String driverId, String contextPath) {
        try (BufferedReader reader = new BufferedReader(new FileReader(getFilePath(DRIVERS_FILE, contextPath)))) {
            String line;
            while ((line = reader.readLine()) != null) {
                String[] parts = line.split(",");
                if (parts.length == 5 && parts[0].equals(driverId)) {
                    return new Driver(parts[0], parts[1], parts[2], Double.parseDouble(parts[3]), Boolean.parseBoolean(parts[4]));
                }
            }
        } catch (IOException e) {
            e.printStackTrace();
        }
        return null;
    }

    public Driver getDriverByUsernameAndPassword(String username, String password, String contextPath) {
        try (BufferedReader reader = new BufferedReader(new FileReader(getFilePath(DRIVERS_FILE, contextPath)))) {
            String line;
            while ((line = reader.readLine()) != null) {
                String[] parts = line.split(",");
                if (parts.length == 5 && parts[1].equals(username) && parts[2].equals(password)) {
                    return new Driver(parts[0], parts[1], parts[2], Double.parseDouble(parts[3]), Boolean.parseBoolean(parts[4]));
                }
            }
        } catch (IOException e) {
            e.printStackTrace();
        }
        return null;
    }

    public List<Driver> getAllDrivers(String contextPath) {
        List<Driver> drivers = new ArrayList<>();
        try (BufferedReader reader = new BufferedReader(new FileReader(getFilePath(DRIVERS_FILE, contextPath)))) {
            String line;
            while ((line = reader.readLine()) != null) {
                String[] parts = line.split(",");
                if (parts.length == 5) {
                    drivers.add(new Driver(parts[0], parts[1], parts[2], Double.parseDouble(parts[3]), Boolean.parseBoolean(parts[4])));
                }
            }
        } catch (IOException e) {
            e.printStackTrace();
        }
        return drivers;
    }

    public List<Driver> getAvailableDrivers(String contextPath) {
        List<Driver> drivers = getAllDrivers(contextPath);
        List<Driver> availableDrivers = new ArrayList<>();
        for (Driver driver : drivers) {
            if (driver.isAvailable()) {
                availableDrivers.add(driver);
            }
        }
        return availableDrivers;
    }

    public void updateDriver(Driver driver, String contextPath) {
        List<Driver> drivers = getAllDrivers(contextPath);
        try (BufferedWriter writer = new BufferedWriter(new FileWriter(getFilePath(DRIVERS_FILE, contextPath)))) {
            for (Driver d : drivers) {
                if (d.getDriverId().equals(driver.getDriverId())) {
                    d = driver;
                }
                writer.write(d.getDriverId() + "," + d.getName() + "," + d.getPassword() + "," + d.getRating() + "," + d.isAvailable());
                writer.newLine();
            }
            logAudit("UPDATE_DRIVER", "Driver ID: " + driver.getDriverId(), contextPath);
        } catch (IOException e) {
            e.printStackTrace();
        }
    }

    public void updateDriverStatus(String driverId, String status, String contextPath) {
        List<Driver> drivers = getAllDrivers(contextPath);
        try (BufferedWriter writer = new BufferedWriter(new FileWriter(getFilePath(DRIVERS_FILE, contextPath)))) {
            for (Driver driver : drivers) {
                if (driver.getDriverId().equals(driverId)) {
                    driver = new Driver(driver.getDriverId(), driver.getName(), driver.getPassword(), driver.getRating(), "active".equalsIgnoreCase(status));
                }
                writer.write(driver.getDriverId() + "," + driver.getName() + "," + driver.getPassword() + "," + driver.getRating() + "," + driver.isAvailable());
                writer.newLine();
            }
            logAudit("UPDATE_DRIVER_STATUS", "Driver ID: " + driverId + ", Status: " + status, contextPath);
        } catch (IOException e) {
            e.printStackTrace();
        }
    }

    public void deleteDriver(String driverId, String contextPath) {
        List<Driver> drivers = getAllDrivers(contextPath);
        try (BufferedWriter writer = new BufferedWriter(new FileWriter(getFilePath(DRIVERS_FILE, contextPath)))) {
            for (Driver driver : drivers) {
                if (!driver.getDriverId().equals(driverId)) {
                    writer.write(driver.getDriverId() + "," + driver.getName() + "," + driver.getPassword() + "," +
                            driver.getRating() + "," + driver.isAvailable());
                    writer.newLine();
                }
            }
            logAudit("DELETE_DRIVER", "Driver ID: " + driverId, contextPath);
        } catch (IOException e) {
            e.printStackTrace();
        }
    }

    // --- Bookings CRUD ---
    public void saveBooking(RideBooking booking, String contextPath) {
        try (BufferedWriter writer = new BufferedWriter(new FileWriter(getFilePath(BOOKINGS_FILE, contextPath), true))) {
            writer.write(booking.getBookingId() + "," + booking.getRiderId() + "," + booking.getDriverId() + "," +
                    booking.getPickup() + "," + booking.getDrop() + "," + booking.getAmount() + "," +
                    booking.getCreatedAt() + "," + booking.getStatus());
            writer.newLine();
            logAudit("SAVE_BOOKING", "Booking ID: " + booking.getBookingId(), contextPath);
        } catch (IOException e) {
            e.printStackTrace();
        }
    }

    public void createBooking(String riderId, String driverId, String pickup, String dropoff, String contextPath) {
        String bookingId = UUID.randomUUID().toString();
        RideBooking booking = new RideBooking(bookingId, riderId, driverId, pickup, dropoff, 0.0, LocalDateTime.now(), "pending");
        saveBooking(booking, contextPath);
    }

    public List<RideBooking> getAllBookings(String contextPath) {
        List<RideBooking> bookings = new ArrayList<>();
        try (BufferedReader reader = new BufferedReader(new FileReader(getFilePath(BOOKINGS_FILE, contextPath)))) {
            String line;
            while ((line = reader.readLine()) != null) {
                String[] parts = line.split(",");
                if (parts.length == 8) {
                    bookings.add(new RideBooking(
                            parts[0], parts[1], parts[2], parts[3], parts[4],
                            Double.parseDouble(parts[5]), LocalDateTime.parse(parts[6]), parts[7]
                    ));
                }
            }
        } catch (IOException e) {
            e.printStackTrace();
        }
        return bookings;
    }

    public List<RideBooking> getBookingsByRider(String riderId, String contextPath) {
        List<RideBooking> bookings = new ArrayList<>();
        try (BufferedReader reader = new BufferedReader(new FileReader(getFilePath(BOOKINGS_FILE, contextPath)))) {
            String line;
            while ((line = reader.readLine()) != null) {
                String[] parts = line.split(",");
                if (parts.length == 8 && parts[1].equals(riderId)) {
                    bookings.add(new RideBooking(
                            parts[0], parts[1], parts[2], parts[3], parts[4],
                            Double.parseDouble(parts[5]), LocalDateTime.parse(parts[6]), parts[7]
                    ));
                }
            }
        } catch (IOException e) {
            e.printStackTrace();
        }
        return bookings;
    }

    public List<RideBooking> getBookingsByDriverId(String driverId, String contextPath) {
        List<RideBooking> bookings = new ArrayList<>();
        try (BufferedReader reader = new BufferedReader(new FileReader(getFilePath(BOOKINGS_FILE, contextPath)))) {
            String line;
            while ((line = reader.readLine()) != null) {
                String[] parts = line.split(",");
                if (parts.length == 8 && parts[2].equals(driverId)) {
                    bookings.add(new RideBooking(
                            parts[0], parts[1], parts[2], parts[3], parts[4],
                            Double.parseDouble(parts[5]), LocalDateTime.parse(parts[6]), parts[7]
                    ));
                }
            }
        } catch (IOException e) {
            e.printStackTrace();
        }
        return bookings;
    }

    public void updateBookingStatus(String bookingId, String status, String contextPath) {
        List<RideBooking> bookings = getAllBookings(contextPath);
        try (BufferedWriter writer = new BufferedWriter(new FileWriter(getFilePath(BOOKINGS_FILE, contextPath)))) {
            for (RideBooking booking : bookings) {
                if (booking.getBookingId().equals(bookingId)) {
                    booking = new RideBooking(booking.getBookingId(), booking.getRiderId(), booking.getDriverId(),
                            booking.getPickup(), booking.getDrop(), booking.getAmount(),
                            booking.getCreatedAt(), status);
                }
                writer.write(booking.getBookingId() + "," + booking.getRiderId() + "," + booking.getDriverId() + "," +
                        booking.getPickup() + "," + booking.getDrop() + "," + booking.getAmount() + "," +
                        booking.getCreatedAt() + "," + booking.getStatus());
                writer.newLine();
            }
            logAudit("UPDATE_BOOKING_STATUS", "Booking ID: " + bookingId + ", Status: " + status, contextPath);
        } catch (IOException e) {
            e.printStackTrace();
        }
    }

    // --- Schedules CRUD ---
    public void saveSchedule(Schedule schedule, String contextPath) {
        try (BufferedWriter writer = new BufferedWriter(new FileWriter(getFilePath(AVAILABILITY_FILE, contextPath), true))) {
            writer.write(schedule.getScheduleId() + "," + schedule.getDriverId() + "," + schedule.getStartTime() + "," +
                    schedule.getEndTime() + "," + schedule.isAvailable());
            writer.newLine();
            logAudit("SAVE_SCHEDULE", "Schedule ID: " + schedule.getScheduleId(), contextPath);
        } catch (IOException e) {
            e.printStackTrace();
        }
    }

    public List<Schedule> getSchedulesByDriverId(String driverId, String contextPath) {
        List<Schedule> schedules = new ArrayList<>();
        try (BufferedReader reader = new BufferedReader(new FileReader(getFilePath(AVAILABILITY_FILE, contextPath)))) {
            String line;
            while ((line = reader.readLine()) != null) {
                String[] parts = line.split(",");
                if (parts.length == 5 && parts[1].equals(driverId)) {
                    schedules.add(new Schedule(
                            parts[0], parts[1], LocalDateTime.parse(parts[2]),
                            LocalDateTime.parse(parts[3]), Boolean.parseBoolean(parts[4])
                    ));
                }
            }
        } catch (IOException e) {
            e.printStackTrace();
        }
        return schedules;
    }

    public void saveDriverSchedule(String schedule, String contextPath) {
        try (BufferedWriter writer = new BufferedWriter(new FileWriter(getFilePath(AVAILABILITY_FILE, contextPath), true))) {
            writer.write(schedule);
            writer.newLine();
            logAudit("SAVE_DRIVER_SCHEDULE", "Schedule: " + schedule, contextPath);
        } catch (IOException e) {
            e.printStackTrace();
        }
    }

    public List<String> readDriverSchedules(String driverId, String contextPath) {
        List<String> schedules = new ArrayList<>();
        try (BufferedReader reader = new BufferedReader(new FileReader(getFilePath(AVAILABILITY_FILE, contextPath)))) {
            String line;
            while ((line = reader.readLine()) != null) {
                String[] parts = line.split(",");
                if (parts.length == 5 && parts[1].equals(driverId)) {
                    schedules.add(line);
                }
            }
        } catch (IOException e) {
            e.printStackTrace();
        }
        return schedules;
    }
}