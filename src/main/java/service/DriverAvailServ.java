package service;

import model.Schedule;

import java.time.LocalDateTime;
import java.time.format.DateTimeFormatter;
import java.util.List;
import java.util.UUID;

public class DriverAvailServ {
    private final FileHandle fileHandle;

    public DriverAvailServ() {
        this.fileHandle = new FileHandle();
    }

    /**
     * Checks if a driver is available at a given date and time.
     * @param driverId Driver ID.
     * @param date Date in format YYYY-MM-DD.
     * @param time Time in format HH:MM.
     * @param contextPath Path to data files.
     * @return True if driver is available, false otherwise.
     */
    public boolean isDriverAvailable(String driverId, String date, String time, String contextPath) {
        try {
            // Parse input date and time to LocalDateTime
            DateTimeFormatter formatter = DateTimeFormatter.ofPattern("yyyy-MM-dd'T'HH:mm");
            LocalDateTime requestedTime = LocalDateTime.parse(date + "T" + time, formatter);

            List<Schedule> schedules = fileHandle.getSchedulesByDriverId(driverId, contextPath);
            for (Schedule schedule : schedules) {
                if (schedule.isAvailable() &&
                        !requestedTime.isBefore(schedule.getStartTime()) &&
                        !requestedTime.isAfter(schedule.getEndTime())) {
                    return true;
                }
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        return false;
    }

    /**
     * Adds a driver schedule.
     * @param driverId Driver ID.
     * @param date Date in format YYYY-MM-DD.
     * @param startTime Start time in format HH:MM.
     * @param endTime End time in format HH:MM.
     * @param contextPath Path to data files.
     */
    public void addDriverSchedule(String driverId, String date, String startTime, String endTime, String contextPath) {
        try {
            // Parse date and times to LocalDateTime
            DateTimeFormatter formatter = DateTimeFormatter.ofPattern("yyyy-MM-dd'T'HH:mm");
            LocalDateTime startDateTime = LocalDateTime.parse(date + "T" + startTime, formatter);
            LocalDateTime endDateTime = LocalDateTime.parse(date + "T" + endTime, formatter);

            // Create Schedule object
            String scheduleId = UUID.randomUUID().toString();
            Schedule schedule = new Schedule(scheduleId, driverId, startDateTime, endDateTime, true);

            // Save using FileHandle
            fileHandle.saveSchedule(schedule, contextPath);

            // Also save raw string for compatibility
            String scheduleString = scheduleId + "," + driverId + "," + startDateTime + "," + endDateTime + ",true";
            fileHandle.saveDriverSchedule(scheduleString, contextPath);
        } catch (Exception e) {
            e.printStackTrace();
        }
    }

    /**
     * Gets all schedules for a driver.
     * @param driverId Driver ID.
     * @param contextPath Path to data files.
     * @return List of schedule strings.
     */
    public List<String> getDriverSchedules(String driverId, String contextPath) {
        return fileHandle.readDriverSchedules(driverId, contextPath);
    }
}