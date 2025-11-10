package model;

public class Driver {
    private String driverId;
    private String name;
    private String password;
    private double rating;
    private boolean isAvailable;

    public Driver(String driverId, String name, String password, double rating, boolean isAvailable) {
        this.driverId = driverId;
        this.name = name;
        this.password = password;
        this.rating = rating;
        this.isAvailable = isAvailable;
    }

    public String getDriverId() { return driverId; }
    public String getId() { return driverId; } // Alias for BookingServlet
    public String getName() { return name; }
    public String getPassword() { return password; }
    public double getRating() { return rating; }
    public boolean isAvailable() { return isAvailable; }

    @Override
    public String toString() {
        return driverId + "," + name + "," + password + "," + rating + "," + isAvailable;
    }
}