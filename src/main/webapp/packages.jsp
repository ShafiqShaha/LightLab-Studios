<%@ page contentType="text/html;charset=UTF-8" %>
<%@ page import="java.sql.*" %>
<%@ page import="util.DBConnection" %>

<%
String fullName = (String) session.getAttribute("fullName");
String role = (String) session.getAttribute("role");

if (fullName == null || !role.equals("ADMIN")) {
    response.sendRedirect("authentication.jsp");
    return;
}
%>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Package Management</title>

    <link href="https://fonts.googleapis.com/css2?family=Poppins:wght@300;400;500;600;700&display=swap" rel="stylesheet">
    <script src="https://unpkg.com/feather-icons"></script>
    <link rel="stylesheet" href="css/style.css">
</head>

<body>

<div class="admin-container">

    <!-- SIDEBAR -->
    <aside class="sidebar">
        <div class="sidebar-logo">
            <h2>LightLab</h2>
        </div>

        <ul class="sidebar-menu">
            <li><a href="admin-dashboard.jsp"><i data-feather="home"></i> Dashboard</a></li>
            <li><a href="packages.jsp" class="active"><i data-feather="image"></i> Packages</a></li>
            <li><a href="LogoutServlet"><i data-feather="log-out"></i> Logout</a></li>
        </ul>
    </aside>

    <!-- MAIN -->
    <main class="admin-main">

        <div class="admin-topbar">
            <h1>Package Management</h1>
        </div>

        <!-- ADD BUTTON -->
        <div style="margin-bottom: 20px;">
            <a href="add-package.jsp" class="nav-btn">+ Add New Package</a>
        </div>

        <!-- PACKAGE TABLE -->
        <table class="admin-table">
            <thead>
                <tr>
                    <th>ID</th>
                    <th>Name</th>
                    <th>Price</th>
                    <th>Coverage</th>
                    <th>Status</th>
                    <th>Action</th>
                </tr>
            </thead>

            <tbody>
            <%
                try {
                    Connection conn = DBConnection.getConnection();
                    Statement stmt = conn.createStatement();
                    ResultSet rs = stmt.executeQuery("SELECT * FROM photo_package");

                    while (rs.next()) {
            %>
                <tr>
                    <td><%= rs.getInt("PackageID") %></td>
                    <td><%= rs.getString("PackageName") %></td>
                    <td>RM <%= rs.getDouble("PackagePrice") %></td>
                    <td><%= rs.getString("CoverageTime") %></td>
                    <td><%= rs.getString("PackageStatus") %></td>

                    <td>
                        <a href="edit-package.jsp?id=<%= rs.getInt("PackageID") %>">Edit</a> |
                        <a href="DeletePackageServlet?id=<%= rs.getInt("PackageID") %>"
                           onclick="return confirm('Delete this package?')">
                           Delete
                        </a>
                    </td>
                </tr>
            <%
                    }
                    conn.close();
                } catch(Exception e){
                    e.printStackTrace();
                }
            %>
            </tbody>
        </table>

    </main>
</div>

<script>
    feather.replace();
</script>

</body>
</html>