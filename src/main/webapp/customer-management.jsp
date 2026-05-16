<%@ page contentType="text/html;charset=UTF-8" import="java.sql.*,util.DBConnection" %>

<%
String fullName = (String)session.getAttribute("fullName");
String role = (String)session.getAttribute("role");

if(fullName == null || role == null || !"ADMIN".equals(role)){
    response.sendRedirect("authentication.jsp");
    return;
}
%>

<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">

<title>Customer Management</title>

<link href="https://fonts.googleapis.com/css2?family=Poppins:wght@300;400;500;600;700&display=swap" rel="stylesheet">
<script src="https://unpkg.com/feather-icons"></script>
<link rel="stylesheet" href="css/style.css?v=12">

</head>

<body>

<div class="admin-container">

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
                <a class="active"
                   href="customer-management.jsp">
                    <i data-feather="users"></i>
                    Customers
                </a>
            </li>

        </ul>

    </aside>


    <main class="admin-main">

        <div class="admin-topbar">
            <h1>Customer <span>Management</span></h1>
            <p>Welcome, <%=fullName%></p>
        </div>

        <section class="admin-section">

            <div class="manage-header">

                <h2>Customer List</h2>

                <div class="search-box">
                    <input type="text" placeholder="Search customer...">
                </div>

            </div>

            <table class="admin-table">

                <thead>
                    <tr>
                        <th>Username</th>
                        <th>Name</th>
                        <th>Email</th>
                        <th>Phone</th>
                        <th>Status</th>
                        <th>Action</th>
                    </tr>
                </thead>

                <tbody>

                <%
                Connection conn = null;
                PreparedStatement ps = null;
                ResultSet rs = null;

                try{

                    conn = DBConnection.getConnection();

                    ps = conn.prepareStatement(
                        "SELECT * FROM users WHERE Role=?"
                    );

                    ps.setString(1,"CUSTOMER");

                    rs = ps.executeQuery();

                    while(rs.next()){
                %>

                    <tr>

                        <td>
                            <%=rs.getString("Username")%>
                        </td>

                        <td>
                            <%=rs.getString("FirstName")%>
                            <%=rs.getString("LastName")%>
                        </td>

                        <td>
                            <%=rs.getString("Email")%>
                        </td>

                        <td>
                            <%=rs.getString("PhoneNumber")%>
                        </td>

                        <td>
                            <span class="<%= "ACTIVE".equals(rs.getString("AccountStatus")) ? "status-active" : "" %>">

                                <%=rs.getString("AccountStatus")%>

                            </span>
                        </td>

                        <td class="action-buttons">

                            <button class="edit-btn"
                            onclick="location.href='edit-customer.jsp?id=<%=rs.getInt("UserID")%>'">

                            Edit

                            </button>

                            <a href="DeleteCustomerServlet?id=<%=rs.getInt("UserID")%>"
                            class="delete-btn"
                            onclick="return confirm(
                            'Delete this customer?')">

                            Delete

                            </a>

                        </td>

                    </tr>

                <%
                    }

                }catch(Exception e){
                %>

                <tr>
                    <td colspan="6">
                        Error: <%=e.getMessage()%>
                    </td>
                </tr>

                <%
                }finally{

                    try{

                        if(rs!=null)
                            rs.close();

                        if(ps!=null)
                            ps.close();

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