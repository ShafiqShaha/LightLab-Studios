<%@ page contentType="text/html;charset=UTF-8" %>
<%@ page import="java.sql.*, util.DBConnection" %>

<%
String role = (String) session.getAttribute("role");

if (role == null || !role.equals("ADMIN")) {
    response.sendRedirect("authentication.jsp");
    return;
}

int id = Integer.parseInt(request.getParameter("id"));

Connection conn = DBConnection.getConnection();
PreparedStatement ps = conn.prepareStatement(
    "SELECT * FROM photo_package WHERE PackageID=?"
);
ps.setInt(1, id);

ResultSet rs = ps.executeQuery();

if (!rs.next()) {
    out.println("Package not found!");
    return;
}
%>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Edit Package</title>

    <!-- GOOGLE FONT -->
    <link href="https://fonts.googleapis.com/css2?family=Poppins&display=swap" rel="stylesheet">

    <!-- CSS -->
    <link rel="stylesheet" href="<%= request.getContextPath() %>/css/style.css">
</head>

<body>

<div class="admin-container">

    <!-- SIDEBAR -->
    <aside class="sidebar">
        <div class="sidebar-logo">
            <h2>LightLab</h2>
        </div>
    </aside>

    <!-- MAIN -->
    <main class="admin-main">

        <!-- TOPBAR -->
        <div class="admin-topbar"
             style="display:flex; justify-content:space-between; align-items:center; margin-bottom:1.5rem;">

            <h1>
                Edit Package
                <span>#<%= id %></span>
            </h1>

            <a href="packages.jsp" class="nav-btn">
                ← Back
            </a>
        </div>

        <!-- FORM -->
        <div class="admin-section">

            <form class="booking-form" action="UpdatePackageServlet" method="post">

                <input type="hidden" name="id" value="<%= id %>">

                <!-- NAME -->
                <div class="input-box">
                    <label>Name</label>
                    <input type="text" name="name"
                           value="<%= rs.getString("PackageName") %>" required>
                </div>

                <!-- PRICE -->
                <div class="input-box">
                    <label>Price (RM)</label>
                    <input type="number" step="0.01" name="price"
                           value="<%= rs.getDouble("PackagePrice") %>" required>
                </div>

                <!-- COVERAGE -->
                <div class="input-box">
                    <label>Coverage</label>
                    <input type="text" name="coverage"
                           value="<%= rs.getString("CoverageTime") %>" required>
                </div>

                <!-- DESCRIPTION -->
                <div class="input-box full-width">
                    <label>Description</label>
                    <textarea name="desc" required><%= rs.getString("PackageDescription") %></textarea>
                </div>

                <!-- STATUS -->
                <div class="input-box">

                    <label>Status</label>

                    <select name="status">

                        <option value="AVAILABLE"
                            <%= rs.getString("PackageStatus").equals("AVAILABLE")
                            ? "selected"
                            : "" %>>

                            AVAILABLE

                        </option>

                        <option value="UNAVAILABLE"
                            <%= rs.getString("PackageStatus").equals("UNAVAILABLE")
                            ? "selected"
                            : "" %>>

                            UNAVAILABLE

                        </option>

                    </select>

                </div>

                <!-- BUTTON -->
                <div class="full-width">
                    <button type="submit" class="submit-btn">
                        Update Package
                    </button>
                </div>

            </form>

        </div>

    </main>

</div>

</body>
</html>