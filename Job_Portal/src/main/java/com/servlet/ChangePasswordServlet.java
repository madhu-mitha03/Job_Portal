package com.servlet;

import java.io.IOException;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import com.db.DBConnect;

@WebServlet("/ChangePasswordServlet")
public class ChangePasswordServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;

    @Override
	protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        int employerId = Integer.parseInt(request.getParameter("id"));
        String currentPassword = request.getParameter("currentPassword");
        String newPassword = request.getParameter("newPassword");
        String confirmPassword = request.getParameter("confirmPassword");

        try {
            Connection con = DBConnect.getConn();

            // Step 1: Verify current password
            String checkSql = "SELECT password FROM employers WHERE id=?";
            PreparedStatement psCheck = con.prepareStatement(checkSql);
            psCheck.setInt(1, employerId);
            ResultSet rs = psCheck.executeQuery();

            if(rs.next()) {
                String dbPassword = rs.getString("password");

                if(!dbPassword.equals(currentPassword)) {
                    response.sendRedirect("employer/change_password.jsp?msg=Current password is incorrect");
                    return;
                }

                if(!newPassword.equals(confirmPassword)) {
                    response.sendRedirect("employer/change_password.jsp?msg=New passwords do not match");
                    return;
                }

                // Step 2: Update password
                String updateSql = "UPDATE employers SET password=? WHERE id=?";
                PreparedStatement psUpdate = con.prepareStatement(updateSql);
                psUpdate.setString(1, newPassword);
                psUpdate.setInt(2, employerId);

                int updated = psUpdate.executeUpdate();
                con.close();

                if(updated > 0) {
                    response.sendRedirect("employer/change_password.jsp?msg=Password updated successfully");
                } else {
                    response.sendRedirect("employer/change_password.jsp?msg=Error updating password");
                }

            } else {
                con.close();
                response.sendRedirect("employer/change_password.jsp?msg=Employer not found");
            }

        } catch(Exception e) {
            e.printStackTrace();
            response.sendRedirect("employer/change_password.jsp?msg=Exception occurred: " + e.getMessage());
        }
    }
}

