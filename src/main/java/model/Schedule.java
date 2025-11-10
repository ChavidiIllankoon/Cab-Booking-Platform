package model;

import java.io.Serializable;
import java.time.LocalDateTime;

public class Schedule implements Serializable {
    private String scheduleId;
    private String driverId;
    private LocalDateTime startTime;
    private LocalDateTime endTime;
    private boolean available;

    public Schedule(String scheduleId, String driverId, LocalDateTime startTime, LocalDateTime endTime, boolean available) {
        this.scheduleId = scheduleId;
        this.driverId = driverId;
        this.startTime = startTime;
        this.endTime = endTime;
        this.available = available;
    }

    public String getScheduleId() { return scheduleId; }
    public void setScheduleId(String scheduleId) { this.scheduleId = scheduleId; }
    public String getDriverId() { return driverId; }
    public void setDriverId(String driverId) { this.driverId = driverId; }
    public LocalDateTime getStartTime() { return startTime; }
    public void setStartTime(LocalDateTime startTime) { this.startTime = startTime; }
    public LocalDateTime getEndTime() { return endTime; }
    public void setEndTime(LocalDateTime endTime) { this.endTime = endTime; }
    public boolean isAvailable() { return available; }
    public void setAvailable(boolean available) { this.available = available; }

    @Override
    public String toString() {
        return scheduleId + "," + driverId + "," + startTime + "," + endTime + "," + available;
    }
}