<%@ page import="javax.servlet.http.HttpSession" %>
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%
    HttpSession sess = request.getSession(false);
    if(sess == null || sess.getAttribute("employerId") == null){
        response.sendRedirect("../login.jsp"); // redirect if not logged in
        return;
    }
%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Change Password</title>
<link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css">
</head>
<body class="bg-light">

<div class="container mt-5">
    <div class="row justify-content-center">
        <div class="col-md-6">
            <div class="card shadow-lg rounded-3">
                <div class="card-header bg-warning text-white text-center">
                    <h3>Change Password</h3>
                </div>
                <div class="card-body">
                    <form action="../ChangePasswordServlet" method="post">
                        <input type="hidden" name="id" value="<%=session.getAttribute("employerId")%>">

                        <!-- Current Password -->
                        <div class="mb-3">
                            <label class="form-label">Current Password</label>
                            <input type="password" name="currentPassword" class="form-control" required>
                        </div>

                        <!-- New Password -->
                        <div class="mb-3">
                            <label class="form-label">New Password</label>
                            <input type="password" name="newPassword" class="form-control" required>
                        </div>

                        <!-- Confirm Password -->
                        <div class="mb-3">
                            <label class="form-label">Confirm New Password</label>
                            <input type="password" name="confirmPassword" class="form-control" required>
                        </div>

                        <div class="d-grid">
                            <button type="submit" class="btn btn-success">Update Password</button>
                        </div>

                        <br>
                        <% 
                            String msg = request.getParameter("msg");
                            if(msg != null){
                        %>
                            <div class="alert alert-info text-center"><%=msg%></div>
                        <% } %>
                    </form>
                </div>
            </div>
        </div>
    </div>
</div>

</body>
</html>
