package com.servlet;

import java.io.IOException;
import java.sql.SQLException;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

import com.DAO.UserDAO;
import com.db.DBConnect;
import com.entity.User;

@WebServlet("/LoginServlet")
public class LoginServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {
        // Redirect GET requests to appropriate login page
        String role = req.getParameter("role");
        redirectToLoginByRole(role, req, resp);
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {

        HttpSession session = req.getSession();
        session.removeAttribute("userobj"); // clear old login

        String email = req.getParameter("email");
        String password = req.getParameter("password");
        String role = req.getParameter("role");

        try {
            // Validate input
            if (email == null || password == null || role == null ||
                email.isEmpty() || password.isEmpty() || role.isEmpty()) {
                session.setAttribute("errorMsg", "All fields are required.");
                redirectToLoginByRole(role, req, resp);
                return;
            }

            // Only Admin & Jobseeker login here
            UserDAO dao = new UserDAO(DBConnect.getConn());
            User user = dao.login(email.trim(), password.trim());

            if (user != null && role.equalsIgnoreCase(user.getRole())) {
                session.setAttribute("userobj", user);

                if (user.getRole().equalsIgnoreCase("admin")) {
                    resp.sendRedirect("admin/sidebar.jsp");
                } else {
                    resp.sendRedirect("user/user_dashboard.jsp");
                }
            } else {
                session.setAttribute("errorMsg", "Invalid email or password.");
                redirectToLoginByRole(role, req, resp);
            }

        } catch (SQLException e) {
            e.printStackTrace();
            session.setAttribute("errorMsg", "DB Error: " + e.getMessage());
            redirectToLoginByRole(role, req, resp);
        } catch (Exception e) {
            e.printStackTrace();
            session.setAttribute("errorMsg", "Server Error: " + e.getMessage());
            redirectToLoginByRole(role, req, resp);
        }
    }

    private void redirectToLoginByRole(String role, HttpServletRequest req, HttpServletResponse resp) 
            throws IOException {
        if ("admin".equalsIgnoreCase(role)) {
            resp.sendRedirect("admin/login.jsp");
        } else {
            // default → jobseeker
            resp.sendRedirect("user/login.jsp");
        }
    }
}