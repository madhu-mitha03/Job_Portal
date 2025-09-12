<%@ page import="java.sql.*, com.db.DBConnect" %>
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%
    String idStr = request.getParameter("id");
    int id = 0;
    if(idStr != null) {
        id = Integer.parseInt(idStr);
    }

    String title = "", description = "", location = "", skills = "";
    int salary = 0, experience = 0;

    try {
        Connection con = DBConnect.getConn();
        PreparedStatement ps = con.prepareStatement("SELECT * FROM jobs WHERE id=?");
        ps.setInt(1, id);
        ResultSet rs = ps.executeQuery();
        if(rs.next()) {
            title = rs.getString("title");
            description = rs.getString("description");
            location = rs.getString("location");
            salary = rs.getInt("salary");
            experience = rs.getInt("experience");
            skills = rs.getString("skills");
        }
        con.close();
    } catch(Exception e) {
        e.printStackTrace();
    }
%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Edit Job</title>
<link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css">
</head>
<body class="bg-light">

<div class="container mt-5">
    <div class="row justify-content-center">
        <div class="col-md-8">
            <div class="card shadow-lg rounded-3">
                <div class="card-header bg-warning text-white text-center">
                    <h3>Edit Job</h3>
                </div>
                <div class="card-body">
                    <form action="../EditJobServlet" method="post">
                        <!-- Hidden Job ID -->
                        <input type="hidden" name="id" value="<%=id%>">

                        <!-- Job Title -->
                        <div class="mb-3">
                            <label for="title" class="form-label">Job Title</label>
                            <input type="text" name="title" id="title" class="form-control" value="<%=title%>" required>
                        </div>

                        <!-- Job Description -->
                        <div class="mb-3">
                            <label for="description" class="form-label">Job Description</label>
                            <textarea name="description" id="description" class="form-control" rows="4" required><%=description%></textarea>
                        </div>

                        <!-- Location -->
                        <div class="mb-3">
                            <label for="location" class="form-label">Location</label>
                            <input type="text" name="location" id="location" class="form-control" value="<%=location%>" required>
                        </div>

                        <!-- Salary -->
                        <div class="mb-3">
                            <label for="salary" class="form-label">Salary (₹)</label>
                            <input type="number" name="salary" id="salary" class="form-control" value="<%=salary%>" required>
                        </div>

                        <!-- Experience -->
                        <div class="mb-3">
                            <label for="experience" class="form-label">Experience (in years)</label>
                            <input type="number" name="experience" id="experience" class="form-control" value="<%=experience%>" required>
                        </div>

                        <!-- Skills -->
                        <div class="mb-3">
                            <label for="skills" class="form-label">Required Skills</label>
                            <input type="text" name="skills" id="skills" class="form-control" value="<%=skills%>" required>
                        </div>

                        <!-- Submit -->
                        <div class="d-grid">
                            <button type="submit" class="btn btn-warning">Update Job</button>
                        </div>
                    </form>
                </div>
            </div>
        </div>
    </div>
</div>

</body>
</html>
