package model;

import java.io.Serializable;

public class Vehicle implements Serializable {
    private String vehicleId;
    private String model;
    private int passengerCapacity;
    private String driverId;

    public Vehicle(String vehicleId, String model, int passengerCapacity, String driverId) {
        this.vehicleId = vehicleId;
        this.model = model;
        this.passengerCapacity = passengerCapacity;
        this.driverId = driverId;
    }

    public String getVehicleId() { return vehicleId; }
    public void setVehicleId(String vehicleId) { this.vehicleId = vehicleId; }
    public String getModel() { return model; }
    public void setModel(String model) { this.model = model; }
    public int getPassengerCapacity() { return passengerCapacity; }
    public void setPassengerCapacity(int passengerCapacity) { this.passengerCapacity = passengerCapacity; }
    public String getDriverId() { return driverId; }
    public void setDriverId(String driverId) { this.driverId = driverId; }

    @Override
    public String toString() {
        return vehicleId + "," + model + "," + passengerCapacity + "," + driverId;
    }
}