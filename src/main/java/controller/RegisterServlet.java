package controller;

import jakarta.servlet.ServletException;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import model.Rider;
import service.FileHandle;

import java.io.IOException;
import java.util.UUID;

public class RegisterServlet extends HttpServlet {
    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        String username = request.getParameter("username");
        String password = request.getParameter("password");
        String email = request.getParameter("email");
        String role = request.getParameter("role") != null ? request.getParameter("role") : "user";

        FileHandle fileHandle = new FileHandle();
        String contextPath = getServletContext().getRealPath("/");

        // Check if username exists
        Rider existingUser = fileHandle.getUserByUsername(username, contextPath);
        if (existingUser != null) {
            request.setAttribute("error", "Username already exists.");
            request.getRequestDispatcher("pages/register.jsp").forward(request, response);
            return;
        }

        // Create new user
        String riderId = UUID.randomUUID().toString();
        Rider user = new Rider(riderId, username, password, email, role);
        fileHandle.saveUser(user, contextPath);

        // Redirect to login
        request.setAttribute("success", "Registration successful! Please log in.");
        request.getRequestDispatcher("pages/index.jsp").forward(request, response);
    }
}