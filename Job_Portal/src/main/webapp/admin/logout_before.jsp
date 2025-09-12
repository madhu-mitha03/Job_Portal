<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%
    // Invalidate session
    if (session != null) {
        session.invalidate();
    }
    // Redirect to main page
    response.sendRedirect(request.getContextPath() + "/index.jsp");  
    // if your main page is index.jsp in Job_Portal root
%>
