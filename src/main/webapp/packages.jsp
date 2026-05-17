<%@ page contentType="text/html;charset=UTF-8" %>
<%@ page import="java.sql.*" %>
<%@ page import="util.DBConnection" %>

<%
String fullName=(String)session.getAttribute("fullName");
String role=(String)session.getAttribute("role");

if(fullName==null || role==null || !"ADMIN".equals(role)){
    response.sendRedirect("authentication.jsp");
    return;
}
%>

<!DOCTYPE html>
<html lang="en">

<head>

<meta charset="UTF-8">
<meta name="viewport"
content="width=device-width, initial-scale=1.0">

<title>Package Management</title>

<link href="https://fonts.googleapis.com/css2?family=Poppins:wght@300;400;500;600;700&display=swap"
rel="stylesheet">

<script src="https://unpkg.com/feather-icons"></script>

<link rel="stylesheet"
href="css/style.css?v=20">

</head>

<body>

<div class="admin-container">

    <!-- SIDEBAR -->

    <aside class="sidebar">

        <div class="sidebar-logo">

            <h2>LightLab</h2>

        </div>

        <ul class="sidebar-menu">

            <li>
                <a href="admin-dashboard.jsp#dashboard">
                    <i data-feather="home"></i>
                    Dashboard
                </a>
            </li>

            <li>
                <a href="admin-dashboard.jsp#bookings">
                    <i data-feather="calendar"></i>
                    Bookings
                </a>
            </li>

            <li>
                <a href="customer-management.jsp">
                    <i data-feather="users"></i>
                    Customers
                </a>
            </li>

            <li>
                <a href="admin-dashboard.jsp#staff">
                    <i data-feather="camera"></i>
                    Staff
                </a>
            </li>

            <li>
                <a href="admin-dashboard.jsp#payments">
                    <i data-feather="credit-card"></i>
                    Payments
                </a>
            </li>

            <li>
                <a href="packages.jsp"
                   class="active">

                    <i data-feather="image"></i>
                    Packages

                </a>
            </li>

            <li>
                <a href="manage-users.jsp">
                    <i data-feather="users"></i>
                    Manage Users
                </a>
            </li>

            <li>
                <a href="reports.jsp">
                    <i data-feather="bar-chart-2"></i>
                    Reports
                </a>
            </li>

            <li>
                <a href="LogoutServlet">
                    <i data-feather="log-out"></i>
                    Logout
                </a>
            </li>

        </ul>

    </aside>

    <!-- MAIN -->

    <main class="admin-main">

        <%

        String success =
        request.getParameter("success");

        if("updated".equals(success)){

        %>

        <div style="
            background-color:#2ecc71;
            color:white;
            padding:1rem;
            border-radius:0.5rem;
            margin-bottom:1.5rem;
            font-weight:600;
            text-align:center;
        ">

            Package updated successfully!

        </div>

        <%
        }
        %>

        <div class="admin-topbar">

            <h1>

                Package
                <span>Management</span>

            </h1>

            <p>

                Welcome,
                <%=fullName%>

            </p>

        </div>

        <!-- ADD PACKAGE -->

        <div class="manage-header">

            <h2>Package List</h2>

            <a href="add-package.jsp"
               class="submit-btn">

               + Add New Package

            </a>

        </div>

        <!-- TABLE -->

        <section class="admin-section">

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

                Connection conn=null;
                Statement stmt=null;
                ResultSet rs=null;

                try{

                    conn=
                    DBConnection.getConnection();

                    stmt=
                    conn.createStatement();

                    rs=
                    stmt.executeQuery(
                    "SELECT * FROM photo_package"
                    );

                    while(rs.next()){

                %>

                <tr>

                    <td>

                    <%=rs.getInt(
                    "PackageID"
                    )%>

                    </td>

                    <td>

                    <%=rs.getString(
                    "PackageName"
                    )%>

                    </td>

                    <td>

                    RM
                    <%=rs.getDouble(
                    "PackagePrice"
                    )%>

                    </td>

                    <td>

                    <%=rs.getString(
                    "CoverageTime"
                    )%>

                    </td>

                    <td>

                    <span class="<%=

                    "AVAILABLE".equals(
                    rs.getString("PackageStatus"))

                    ?

                    "status-active"

                    :

                    ""

                    %>">

                    <%=rs.getString(
                    "PackageStatus"
                    )%>

                    </span>

                    </td>

                    <td class="action-buttons">

                        <button
                        class="edit-btn"

                        onclick=
                        "location.href=
                        'edit-package.jsp?id=<%=rs.getInt("PackageID")%>'">

                        Edit

                        </button>

                        <a href=
                        "DeletePackageServlet?id=<%=rs.getInt("PackageID")%>"

                        class="delete-btn"

                        onclick=
                        "return confirm(
                        'Delete this package?')">

                        Delete

                        </a>

                    </td>

                </tr>

                <%
                    }

                }catch(Exception e){

                    e.printStackTrace();

                }finally{

                    try{

                    if(rs!=null)
                        rs.close();

                    if(stmt!=null)
                        stmt.close();

                    if(conn!=null)
                        conn.close();

                    }catch(Exception ex){}
                }

                %>

                </tbody>

            </table>

        </section>

    </main>

</div>

<script>

feather.replace();

</script>

</body>
</html>