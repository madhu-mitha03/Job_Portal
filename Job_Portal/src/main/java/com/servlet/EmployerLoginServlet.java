package com.servlet;

import java.io.IOException;
import java.sql.SQLException;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

import com.DAO.EmployerDAO;
import com.db.DBConnect;
import com.entity.Employer;

@WebServlet("/employerLogin")
public class EmployerLoginServlet extends HttpServlet { 
	
	private static final long serialVersionUID = 1L;

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {

        HttpSession session = req.getSession();
        session.removeAttribute("employerobj"); // clear old login

        String email = req.getParameter("email");
        String password = req.getParameter("password");

        try {
            if (email == null || password == null ||
                email.trim().isEmpty() || password.trim().isEmpty()) {
                session.setAttribute("errorMsg", "Email and password are required.");
                resp.sendRedirect(req.getContextPath() + "/employer/login.jsp");
                return;
            }

            EmployerDAO dao = new EmployerDAO(DBConnect.getConn());
            Employer emp = dao.login(email, password);

            if (emp != null) {
                // ✅ Successful login
                session.setAttribute("employerobj", emp);
                System.out.println("✅ Employer login successful: " + emp.getEmail());
                resp.sendRedirect(req.getContextPath() + "/employer/employer_dashboard.jsp");
            } else {
                // ❌ Invalid credentials
                session.setAttribute("errorMsg", "Invalid email or password.");
                resp.sendRedirect(req.getContextPath() + "/employer/login.jsp");
            }
        } catch (Exception e) {
            e.printStackTrace();
            session.setAttribute("errorMsg", "Unexpected error: " + e.getMessage());
            resp.sendRedirect(req.getContextPath() + "/employer/login.jsp");
        }
    }
}
