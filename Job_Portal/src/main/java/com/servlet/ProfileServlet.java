package com.servlet;

import java.io.IOException;
import java.sql.Connection;

import javax.servlet.RequestDispatcher;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

import com.DAO.UserDAO;
import com.db.DBConnect;
import com.entity.User;

@WebServlet("/Profile")
public class ProfileServlet extends HttpServlet {
    private UserDAO userDao;

    @Override
    public void init() throws ServletException {
        super.init();
        try {
            Connection conn = DBConnect.getConn();
            userDao = new UserDAO(conn);
        } catch (Exception e) {
            throw new ServletException("Failed to initialize userDAO", e);
        }
    }

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession(false);
        if (session == null || session.getAttribute("userObj") == null) {
            response.sendRedirect("login.jsp");
            return;
        }

        try {
            User user = (User) session.getAttribute("userObj");

            // Check if user is a jobseeker (not employer)
            if (!"jobseeker".equals(user.getRole()) && !"user".equals(user.getRole())) {
                response.sendRedirect("access_denied.jsp");
                return;
            }

            // ALWAYS GET FRESH DATA FROM DATABASE
            User currentUser = userDao.getUserById(user.getId());

            if (currentUser != null) {
                // UPDATE SESSION WITH LATEST DATA
                session.setAttribute("userObj", currentUser);

                request.setAttribute("user", currentUser);
                RequestDispatcher dispatcher = request.getRequestDispatcher("update_profile.jsp");
                dispatcher.forward(request, response);
            } else {
                request.setAttribute("errorMessage", "User profile not found.");
                request.getRequestDispatcher("error.jsp").forward(request, response);
            }

        } catch (Exception e) {
            e.printStackTrace();
            request.setAttribute("errorMessage", "An error occurred while loading your profile.");
            request.getRequestDispatcher("error.jsp").forward(request, response);
        }
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession(false);
        if (session == null || session.getAttribute("userObj") == null) {
            response.sendRedirect("login.jsp");
            return;
        }

        try {
            User sessionUser = (User) session.getAttribute("userObj");
            int userId = sessionUser.getId();

            // Check if user is a jobseeker (not employer)
            if (!"jobseeker".equals(sessionUser.getRole()) && !"user".equals(sessionUser.getRole())) {
                response.sendRedirect("access_denied.jsp");
                return;
            }

            // Get form parameters
            String name = request.getParameter("name");
            String email = request.getParameter("email");
            String qualification = request.getParameter("qualification");

            // Basic validation
            if (name == null || name.trim().isEmpty() ||
                email == null || email.trim().isEmpty()) {

                request.setAttribute("errorMessage", "Name and email are required.");
                doGet(request, response);
                return;
            }

            // Get current user to preserve existing data
            User currentUser = userDao.getUserById(userId);
            if (currentUser == null) {
                request.setAttribute("errorMessage", "User not found.");
                doGet(request, response);
                return;
            }

            // Update user object with new data
            currentUser.setName(name.trim());
            currentUser.setEmail(email.trim());
            currentUser.setQualification(qualification != null ? qualification.trim() : null);

            // Update profile in database
            boolean success = userDao.updateUserProfile(currentUser);

            if (success) {
                // GET FRESH DATA FROM DATABASE AFTER UPDATE
                User updatedUser = userDao.getUserById(userId);

                // UPDATE SESSION WITH FRESH DATA
                session.setAttribute("userObj", updatedUser);
                session.setAttribute("successMessage", "Profile updated successfully!");

                response.sendRedirect("Profile"); // Redirect to GET to avoid form resubmission
            } else {
                request.setAttribute("errorMessage", "Failed to update profile. Please try again.");
                doGet(request, response);
            }

        } catch (Exception e) {
            e.printStackTrace();
            request.setAttribute("errorMessage", "An error occurred while updating your profile.");
            doGet(request, response);
        }
    }
}