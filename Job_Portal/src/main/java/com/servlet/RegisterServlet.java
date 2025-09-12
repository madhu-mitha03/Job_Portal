package com.servlet;

import java.io.File;
import java.io.IOException;
import java.nio.file.Files;
import java.nio.file.StandardCopyOption;

import javax.servlet.ServletException;
import javax.servlet.annotation.MultipartConfig;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;
import javax.servlet.http.Part;

import com.DAO.UserDAO;
import com.db.DBConnect;
import com.entity.User;

@WebServlet("/register")
@MultipartConfig
public class RegisterServlet extends HttpServlet {
    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        try {
            // Get form fields
            String name = req.getParameter("name");
            String email = req.getParameter("email");
            String password = req.getParameter("password");
            String qualification = req.getParameter("qualification");
            String role = req.getParameter("role");

            // Handle file upload
            Part resumePart = req.getPart("resume");
            String resumeFileName = resumePart.getSubmittedFileName();

            // Save uploaded resume to folder
            String uploadPath = getServletContext().getRealPath("") + File.separator + "resumes";
            File uploadDir = new File(uploadPath);
            if (!uploadDir.exists()) {
				uploadDir.mkdir();
			}

            String resumePath = "resumes" + File.separator + resumeFileName;
            File file = new File(uploadDir, resumeFileName);
            Files.copy(resumePart.getInputStream(), file.toPath(), StandardCopyOption.REPLACE_EXISTING);

            // Set user object
            User u = new User();
            u.setName(name);
            u.setEmail(email);
            u.setPassword(password);
            u.setQualification(qualification);
            u.setRole(role);
            u.setResumePath(resumePath);

            // Save to DB
            HttpSession session = req.getSession();
            UserDAO dao = new UserDAO(DBConnect.getConn());
            boolean f = dao.register(u);

            if (f) {
                session.setAttribute("succMsg", "Registration successful! Please login.");
                // FIX: Use absolute path with context
                resp.sendRedirect(req.getContextPath() + "/user/login.jsp");
            } else {
                session.setAttribute("errorMsg", "Registration failed. Try again.");
                // FIX: Use absolute path with context
                resp.sendRedirect(req.getContextPath() + "/user/register.jsp");
            }

        } catch (Exception e) {
            e.printStackTrace();
            HttpSession session = req.getSession();
            session.setAttribute("errorMsg", "Registration error: " + e.getMessage());
            // FIX: Use absolute path with context
            resp.sendRedirect(req.getContextPath() + "/user/register.jsp");
        }
    }
}