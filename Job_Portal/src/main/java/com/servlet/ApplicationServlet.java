package com.servlet;

import java.io.IOException;
import java.util.List;

import javax.servlet.RequestDispatcher;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import com.DAO.ApplicationDAO;
import com.db.DBConnect;
import com.entity.Application;

@WebServlet("/view_applicants")
public class ApplicationServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {

        try {
            ApplicationDAO dao = new ApplicationDAO(DBConnect.getConn());
            List<Application> list = dao.getAllApplications();

            // store list in request scope
            req.setAttribute("applications", list);

            // forward to JSP
            RequestDispatcher rd = req.getRequestDispatcher("/admin/view_applicants.jsp");
            rd.forward(req, resp);

        } catch (Exception e) {
            e.printStackTrace();
            resp.sendRedirect("error.jsp");
        }
    }
}

