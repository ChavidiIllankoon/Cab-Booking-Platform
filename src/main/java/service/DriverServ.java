package service;

import model.Driver;

import java.util.Comparator;
import java.util.List;
import java.util.stream.Collectors;

public class DriverServ {

    /**
     * Sorts a list of drivers by rating in descending order (highest rating first).
     *
     * @param drivers List of Driver objects to sort.
     * @return Sorted list of Driver objects.
     */
    public List<Driver> sortDriversByRating(List<Driver> drivers) {
        if (drivers == null) {
            return null;
        }
        return drivers.stream()
                .sorted(Comparator.comparingDouble(Driver::getRating).reversed())
                .collect(Collectors.toList());
    }
}