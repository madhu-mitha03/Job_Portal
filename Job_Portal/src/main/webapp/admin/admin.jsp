<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ page isELIgnored="false" %>      
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Admin Dashboard</title>
<%@include file="../all_components/all_css.jsp" %>
<style type="text/css">
.back-img{
background: url("../img/img2.jpg");
height: 90vh;
width: 100%;
background-repeat: no-repeat;
background-size: cover;
}

.admin-card {
    background: rgba(255, 255, 255, 0.9);
    border-radius: 10px;
    padding: 20px;
    box-shadow: 0 4px 8px rgba(0, 0, 0, 0.1);
    margin-top: 50px;
}

.admin-menu {
    margin-top: 20px;
}

.admin-menu a {
    display: block;
    padding: 15px;
    margin: 10px 0;
    background: #3b5998;
    color: white;
    text-decoration: none;
    border-radius: 5px;
    text-align: center;
    transition: all 0.3s;
}

.admin-menu a:hover {
    background: #2d4373;
    transform: translateY(-2px);
}
</style>
</head>
<body>

<!-- Check if user is admin -->
<c:if test="${empty userobj or userobj.role ne 'admin'}">
    <c:redirect url="../login.jsp"></c:redirect>
</c:if>

<%@include file="../all_components/navbar.jsp" %>

<div class="container-fluid">
    <div class="row">
        <div class="col-md-12 text-center">
            <h1 class="text-primary mt-3">Welcome Admin, ${userobj.name}</h1>
            <p class="text-muted">Manage your job portal efficiently</p>
        </div>
    </div>
    
    <div class="row justify-content-center">
        <div class="col-md-8">
            <div class="admin-card">
                <h3 class="text-center mb-4">Admin Dashboard</h3>
                
                <div class="row admin-menu">
                    <div class="col-md-6">
                        <a href="${pageContext.request.contextPath}/admin/view_jobs.jsp">
                            <i class="fas fa-briefcase"></i> View All Jobs
                        </a>
                    </div>
                    <div class="col-md-6">
                        <a href="${pageContext.request.contextPath}/admin/view_applicants.jsp">
                            <i class="fas fa-users"></i> View Applicants
                        </a>
                    </div>
                    <div class="col-md-6">
                        <a href="${pageContext.request.contextPath}/admin/manage_users.jsp">
                            <i class="fas fa-user-cog"></i> Manage Users
                        </a>
                    </div>
                    <div class="col-md-6">
                        <a href="${pageContext.request.contextPath}/admin/manage_employers.jsp">
                            <i class="fas fa-building"></i> Manage Employers
                        </a>
                    </div>
                </div>
            </div>
        </div>
    </div>
</div>

<%@include file="../all_components/footer.jsp" %>

</body>
</html>