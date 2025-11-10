package controller;

import jakarta.servlet.ServletException;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import model.Rider;
import service.FileHandle;

import java.io.IOException;
import java.util.List;

public class ManageRidersServlet extends HttpServlet {
    private FileHandle fileHandle;

    @Override
    public void init() throws ServletException {
        fileHandle = new FileHandle();
    }

    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        // Check if user is admin
        String role = (String) request.getSession().getAttribute("role");
        if (!"admin".equals(role)) {
            response.sendRedirect(request.getContextPath() + "/pages/login.jsp?role=admin");
            return;
        }

        try {
            String contextPath = getServletContext().getRealPath("");
            List<Rider> riders = fileHandle.getAllUsers(contextPath);
            request.setAttribute("riders", riders);
            request.getRequestDispatcher("/pages/manageRiders.jsp").forward(request, response);
        } catch (Exception e) {
            request.setAttribute("error", "Error loading riders: " + e.getMessage());
            request.getRequestDispatcher("/pages/manageRiders.jsp").forward(request, response);
        }
    }

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        String action = request.getParameter("action");
        String contextPath = getServletContext().getRealPath("");

        try {
            if ("addRider".equals(action)) {
                String riderId = request.getParameter("riderId");
                String username = request.getParameter("username");
                String password = request.getParameter("password");
                String email = request.getParameter("email");
                String role = request.getParameter("role");
                Rider rider = new Rider(riderId, username, password, email, role);
                fileHandle.saveUser(rider, contextPath);
                request.setAttribute("success", "Rider added successfully.");
            } else if ("editRider".equals(action)) {
                String riderId = request.getParameter("riderId");
                String username = request.getParameter("username");
                String email = request.getParameter("email");
                String password = request.getParameter("password");
                String role = request.getParameter("role");
                fileHandle.updateRiderProfile(riderId, username, email, password, contextPath);
                if (!role.isEmpty()) {
                    fileHandle.updateRiderStatus(riderId, role, contextPath);
                }
                request.setAttribute("success", "Rider updated successfully.");
            } else if ("deleteRider".equals(action)) {
                String riderId = request.getParameter("riderId");
                fileHandle.deleteRider(riderId, contextPath);
                request.setAttribute("success", "Rider deleted successfully.");
            }

            doGet(request, response);
        } catch (Exception e) {
            request.setAttribute("error", "Error processing action: " + e.getMessage());
            doGet(request, response);
        }
    }
}