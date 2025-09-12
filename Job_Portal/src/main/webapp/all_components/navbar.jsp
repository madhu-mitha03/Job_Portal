 <%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ page isELIgnored="false" %>

<!-- Custom CSS for professional navbar color -->
<style>
  .navbar-custom {
    background-color: #2C3E50; /* dark navy blue */
  }
  .navbar-custom .nav-link,
  .navbar-custom .navbar-brand {
    color: #ECF0F1 !important; /* light gray text */
  }
  .navbar-custom .nav-link:hover {
    color: #1ABC9C !important; /* teal hover effect */
  }
</style>

<nav class="navbar navbar-expand-lg navbar-dark navbar-custom">
  <a class="navbar-brand" href="<%= request.getContextPath() %>/index.jsp">Job Portal</a>
  <button class="navbar-toggler" type="button" data-toggle="collapse" data-target="#navbarSupportedContent" aria-controls="navbarSupportedContent" aria-expanded="false" aria-label="Toggle navigation">
    <span class="navbar-toggler-icon"></span>
  </button>

  <div class="collapse navbar-collapse" id="navbarSupportedContent">
    <ul class="navbar-nav mr-auto">
      <li class="nav-item active">
        <a class="nav-link" href="<%= request.getContextPath() %>/index.jsp">Home </a>
      </li>
      
      <c:if test="${userobj.role eq 'admin' }">
      
       <li class="nav-item">
        <a class="nav-link" href="<%= request.getContextPath() %>/admin/add_job.jsp"><i class="fas fa-plus-circle"></i>Post Job</a>
      </li>
     
      <li class="nav-item">
        <a class="nav-link" href="<%= request.getContextPath() %>/admin/viewjobs.jsp"><i class="fa-solid fa-eye"></i>View Job</a>
      </li>
                 
      </c:if>
              
     
    </ul>
    <!-- <form class="form-inline my-2 my-lg-0">
      <a href="login.jsp" class="btn btn-light mr-1"><i class="fa-solid fa-right-to-bracket"></i>Login</a>
      <a href="signup.jsp" class="btn btn-light"><i class="fa-solid fa-user"></i>Sign Up</a>
      
    </form> -->
    
     <!-- Show only for Normal User -->
      <c:if test="${userobj.role eq 'user'}">
        <li class="nav-item">
          <a class="nav-link" href="<%= request.getContextPath() %>/user/view_jobs.jsp">
            <i class="fas fa-briefcase"></i> View Jobs
          </a>
        </li>
      </c:if>
    </ul>
    
    <!-- Right Side Buttons -->
    <c:if test="${not empty userobj}">
      <form class="form-inline my-2 my-lg-0">
        <span class="text-white mr-3">Welcome, ${userobj.name}</span>
         <a href="<%= request.getContextPath() %>/admin/logout_before.jsp" class="btn btn-light">
            <i class="fa-solid fa-right-from-bracket"></i> Logout
       </a>   
      </form>
    </c:if>
    
    <!-- Show when user is LOGGED IN -->
<%--    <c:if test="${not empty userobj}">
  <form class="form-inline my-2 my-lg-0">
    <span class="text-white mr-3">Welcome, ${userobj.name}</span>
    <a href="logout.jsp" class="btn btn-light"><i class="fa-solid fa-right-from-bracket"></i> Logout</a>
  </form>
  </c:if>  --%>

<!-- Show when user is NOT logged in -->
<%--    <c:if test="${empty userobj}">
      <form class="form-inline my-2 my-lg-0">
       <a href="<%= request.getContextPath() %>/login.jsp" class="btn btn-light mr-1"><i class="fas fa-sign-in-alt"></i> Login</a>
       <a href="<%= request.getContextPath() %>/signup.jsp" class="btn btn-light"><i class="fas fa-user"></i> Sign Up</a>
     </form>
   </c:if>   --%> 
        
  </div>
</nav>