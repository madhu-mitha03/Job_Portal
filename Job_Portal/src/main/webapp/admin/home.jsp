<%@ page session="true" %>
<%
    String user = (String) session.getAttribute("userName");  // or "email", etc.
    if(user == null){
        response.sendRedirect(request.getContextPath() + "/login.jsp");
        return;
    }
%>

<!DOCTYPE html>
<html>
<head>
    <title>Home - Admin</title>
</head>
<body>
    <h1>Welcome Admin, <%= user %></h1>
    <!-- Add admin links or dashboard content here -->
</body>
</html>
