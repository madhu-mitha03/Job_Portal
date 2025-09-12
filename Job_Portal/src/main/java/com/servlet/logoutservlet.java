package com.servlet;

import java.io.IOException;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

import com.entity.User;

@WebServlet("/logout")
public class logoutservlet extends HttpServlet {
    private static final long serialVersionUID = 1L;

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        // Prevent caching after logout
        response.setHeader("Cache-Control", "no-cache, no-store, must-revalidate");
        response.setHeader("Pragma", "no-cache");
        response.setDateHeader("Expires", 0);

        HttpSession session = request.getSession(false);

        if (session == null || session.getAttribute("userobj") == null) {
            // 🔹 Logout clicked without an active session
            response.sendRedirect(request.getContextPath() + "/index.jsp");
        } else {
            // 🔹 Logged-in user or admin
            User u = (User) session.getAttribute("userobj");
            String role = u.getRole();

            // Invalidate session
            session.invalidate();

            if ("admin".equalsIgnoreCase(role)) {
                // 🔹 Admin logout → go to admin login page
                response.sendRedirect(request.getContextPath() + "/admin/login.jsp");
            } else if ("user".equalsIgnoreCase(role)) {
                // 🔹 User logout → go to user login page
                response.sendRedirect(request.getContextPath() + "/user/login.jsp");
            } else {
                // 🔹 Fallback: any other role → go to main portal
                response.sendRedirect(request.getContextPath() + "/index.jsp");
            }
        }
    }
}
