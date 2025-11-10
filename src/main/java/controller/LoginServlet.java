package controller;

import jakarta.servlet.ServletException;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import model.Driver;
import model.Rider;
import service.FileHandle;

import java.io.IOException;

public class LoginServlet extends HttpServlet {
    private FileHandle fileHandle;

    @Override
    public void init() throws ServletException {
        fileHandle = new FileHandle();
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        String username = request.getParameter("username");
        String password = request.getParameter("password");
        String role = request.getParameter("role");
        String contextPath = getServletContext().getRealPath("/");

        HttpSession session = request.getSession();
        String redirectPage;

        // Determine the JSP to redirect to based on role
        switch (role.toLowerCase()) {
            case "admin":
                redirectPage = "/pages/admin_login.jsp";
                break;
            case "driver":
                redirectPage = "/pages/driver_login.jsp";
                break;
            case "user":
                redirectPage = "/pages/rider_login.jsp";
                break;
            default:
                request.setAttribute("error", "Invalid role selected.");
                request.getRequestDispatcher("/pages/login.jsp").forward(request, response);
                return;
        }

        if (username == null || username.trim().isEmpty() || password == null || password.trim().isEmpty() || role == null) {
            request.setAttribute("error", "All fields are required.");
            request.getRequestDispatcher(redirectPage).forward(request, response);
            return;
        }

        try {
            switch (role.toLowerCase()) {
                case "admin":
                    if (username.equals("admin") && password.equals("admin123")) {
                        session.setAttribute("username", username);
                        session.setAttribute("role", "admin");
                        response.sendRedirect(request.getContextPath() + "/AdminServlet");
                    } else {
                        request.setAttribute("error", "Invalid admin credentials.");
                        request.getRequestDispatcher(redirectPage).forward(request, response);
                    }
                    break;

                case "driver":
                    Driver driver = fileHandle.getDriverByUsernameAndPassword(username, password, contextPath);
                    if (driver != null) {
                        session.setAttribute("username", driver.getName());
                        session.setAttribute("driverId", driver.getDriverId());
                        session.setAttribute("role", "driver");
                        response.sendRedirect(request.getContextPath() + "/DriverServlet");
                    } else {
                        request.setAttribute("error", "Invalid driver credentials.");
                        request.getRequestDispatcher(redirectPage).forward(request, response);
                    }
                    break;

                case "user":
                    Rider rider = fileHandle.getUserByUsername(username, contextPath);
                    if (rider != null && rider.getPassword().equals(password)) {
                        if (rider.getRole().equals("pending")) {
                            request.setAttribute("error", "Your account is pending approval.");
                            request.getRequestDispatcher(redirectPage).forward(request, response);
                        } else {
                            session.setAttribute("username", rider.getUsername());
                            session.setAttribute("riderId", rider.getRiderId());
                            session.setAttribute("role", "user");
                            response.sendRedirect(request.getContextPath() + "/vehicles");
                        }
                    } else {
                        request.setAttribute("error", "Invalid rider credentials.");
                        request.getRequestDispatcher(redirectPage).forward(request, response);
                    }
                    break;

                default:
                    request.setAttribute("error", "Invalid role selected.");
                    request.getRequestDispatcher(redirectPage).forward(request, response);
                    break;
            }
        } catch (Exception e) {
            e.printStackTrace();
            request.setAttribute("error", "Login failed: " + e.getMessage());
            request.getRequestDispatcher(redirectPage).forward(request, response);
        }
    }
}