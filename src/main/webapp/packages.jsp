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
                <a href="admin-dashboard.jsp">
                    <i data-feather="home"></i>
                    Dashboard
                </a>
            </li>

            <li>
                <a href="packages.jsp"
                   class="active">

                    <i data-feather="image"></i>
                    Packages

                </a>
            </li>

        </ul>

    </aside>

    <!-- MAIN -->

    <main class="admin-main">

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

                    "ACTIVE".equals(
                    rs.getString(
                    "PackageStatus"
                    ))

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