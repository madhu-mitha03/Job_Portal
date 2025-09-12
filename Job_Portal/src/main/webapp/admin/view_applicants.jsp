<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.util.*, com.DAO.ApplicationDAO, com.entity.Application, com.db.DBConnect" %>
<%
    ApplicationDAO dao = new ApplicationDAO(DBConnect.getConn());
    List<Application> applications = dao.getAllApplications();
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>View Applications - Job Portal</title>
    <style>
        body {
            font-family: "Segoe UI", Tahoma, Geneva, Verdana, sans-serif;
            background-color: #f4f6f9;
            margin: 0;
            padding: 0;
        }
        header {
            background: #2c3e50;
            padding: 15px 30px;
            color: white;
            font-size: 22px;
            font-weight: bold;
        }
        .container {
            padding: 30px;
        }
        h2 {
            text-align: center;
            margin-bottom: 20px;
            color: #34495e;
        }
        table {
            width: 100%;
            border-collapse: collapse;
            margin-top: 15px;
            background: white;
            box-shadow: 0 4px 8px rgba(0,0,0,0.1);
            border-radius: 8px;
            overflow: hidden;
        }
        thead {
            background: #2980b9;
            color: white;
        }
        thead th {
            padding: 12px;
            text-align: left;
            font-size: 15px;
        }
        tbody td {
            padding: 12px;
            border-bottom: 1px solid #e6e6e6;
        }
        tbody tr:hover {
            background: #f1f9ff;
            transition: 0.3s;
        }
        .status {
            padding: 5px 12px;
            border-radius: 20px;
            font-size: 13px;
            font-weight: bold;
        }
        .status.pending { background: #f39c12; color: white; }
        .status.accepted { background: #27ae60; color: white; }
        .status.rejected { background: #e74c3c; color: white; }
        .btn {
            padding: 6px 12px;
            border: none;
            border-radius: 5px;
            font-size: 13px;
            cursor: pointer;
        }
        .btn-view {
            background: #3498db;
            color: white;
            text-decoration: none;
        }
        .btn-view:hover {
            background: #2980b9;
        }
        .no-data {
            text-align: center;
            padding: 20px;
            font-size: 16px;
            color: #7f8c8d;
        }
    </style>
</head>
<body>

<header>Job Portal - View Applicants</header>

<div class="container">
    <h2>All Job Applications</h2>

    <table>
        <thead>
            <tr>
                <th>App ID</th>
                <th>Job Title</th>
                <th>Applicant Name</th>
                <th>Email</th>
                <th>Resume</th>
                <th>Status</th>
                <th>Applied On</th>
            </tr>
        </thead>
        <tbody>
        <%
            if (applications != null && !applications.isEmpty()) {
                for (Application app : applications) {
        %>
            <tr>
                <td><%= app.getId() %></td>
                <td><%= app.getJobTitle() %></td>
                <td><%= app.getApplicantName() %></td>
                <td><%= app.getEmail() %></td>
                <td>
                    <a href="uploads/<%= app.getResumeFile() %>" target="_blank" class="btn btn-view">View Resume</a>
                </td>
                <td>
                    <span class="status <%= app.getStatus().toLowerCase() %>">
                        <%= app.getStatus() %>
                    </span>
                </td>
                <td><%= app.getAppliedDate() %></td>
            </tr>
        <%
                }
            } else {
        %>
            <tr>
                <td colspan="7" class="no-data">No applications found</td>
            </tr>
        <%
            }
        %>
        </tbody>
    </table>
</div>

</body>
</html>
