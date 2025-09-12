<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Login Page</title>
<%@ include file="../all_components/all_css.jsp" %>





</head>
<body style="background-color: #f0f1f2;">
    <%@include file="../all_components/navbar.jsp" %>
    <div class="container-fluid">
      <div class="row p-5">
        <div class="col-md-4 offset-md-4">
          <div class="card">
            <div class="card-body">
              <div class="text-center">
                <i class="fa fa-user-plus fa-2x" aria-hidden="true"></i>
                 <h5>Login Page</h5>
              </div>
              
              <%-- Display error message if present --%>
              <%
                String errorMsg = (String) session.getAttribute("errorMsg");
                if (errorMsg != null) {
              %>
                <h4 class="text-center text-danger"><%= errorMsg %></h4>
              <%
                  session.removeAttribute("errorMsg");
                }
              %>
         <%---     <c:if test="${not empty succMsg }">
               <h4 class="text-center text-danger">${succMsg}</h4>
               <c:remove var="succMsg"/>
              </c:if>  --%>
          <%--     <form action="login" method="post">> --%>
              <form action="<%= request.getContextPath() %>/LoginServlet" method="post">
                <input type="hidden" name="role" value="admin">
                
                 <div class="form-group">
                  <label>Enter Email</label> <input type="email" required="required" class="form-control"
                          id="exampleInputEmail" aria-describedby="emailHelp" name="email" placeholder="Enter your email">
                 </div>              
                 <div class="form-group">
                   <label for="exampleInputPassword1">Enter Password</label> <input required="required"
                      type="password" class="form-control" id="exampleInputPassword1" name="password" placeholder="Enter your password">
                 </div>
                 
                
                 
                 <button type="submit" class="btn btn-primary badge-pill btn-block">Login</button>
              </form>
              
              <div class="text-center mt-3">
                <a href="register.jsp">Don't have an account? Register</a>
              </div>
              
            </div>
          </div>
        </div>
      </div>   
    </div>
</body>
</html>