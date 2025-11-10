package model;

public class Rider {
    private String riderId;
    private String username;
    private String password;
    private String email;
    private String role;

    public Rider(String riderId, String username, String password, String email, String role) {
        this.riderId = riderId;
        this.username = username;
        this.password = password;
        this.email = email;
        this.role = role;
    }

    public String getRiderId() { return riderId; }
    public String getUsername() { return username; }
    public String getPassword() { return password; }
    public String getEmail() { return email; }
    public String getRole() { return role; }

    @Override
    public String toString() {
        return riderId + "," + username + "," + password + "," + email + "," + role;
    }
}