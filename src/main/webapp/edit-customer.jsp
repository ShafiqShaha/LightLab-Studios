<%@ page contentType="text/html;charset=UTF-8" import="java.sql.*,util.DBConnection"%>

<%
String fullName=(String)session.getAttribute("fullName");
String role=(String)session.getAttribute("role");

if(fullName==null || role==null || !"ADMIN".equals(role)){
    response.sendRedirect("authentication.jsp");
    return;
}

int id=Integer.parseInt(request.getParameter("id"));

Connection conn=null;
PreparedStatement ps=null;
ResultSet rs=null;

try{

    conn=DBConnection.getConnection();

    ps=conn.prepareStatement(
    "SELECT * FROM users WHERE UserID=?"
    );

    ps.setInt(1,id);

    rs=ps.executeQuery();

    rs.next();

}catch(Exception e){

    out.println(e.getMessage());
}
%>

<!DOCTYPE html>
<html>
<head>

<meta charset="UTF-8">
<meta name="viewport"
content="width=device-width,initial-scale=1.0">

<title>Edit Customer</title>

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

            <li>
                <a href="packages.jsp">
                    <i data-feather="image"></i>
                    Packages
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


    <main class="admin-main">

        <div class="admin-topbar">

            <h1>Edit <span>Customer</span></h1>

            <p>Welcome, <%=fullName%></p>

        </div>


        <section class="admin-section">

            <form action="UpdateCustomerServlet"
                  method="post">

            <input
            type="hidden"
            name="id"
            value="<%=rs.getInt("UserID")%>">


            <div class="booking-form">

                <div class="input-box">

                    <label>First Name</label>

                    <input
                    type="text"
                    name="firstName"

                    value="<%=rs.getString("FirstName")%>"

                    required>

                </div>


                <div class="input-box">

                    <label>Last Name</label>

                    <input
                    type="text"
                    name="lastName"

                    value="<%=rs.getString("LastName")%>"

                    required>

                </div>


                <div class="input-box">

                    <label>Email</label>

                    <input
                    type="email"
                    name="email"

                    value="<%=rs.getString("Email")%>"

                    required>

                </div>


                <div class="input-box">

                    <label>Phone Number</label>

                    <input
                    type="text"
                    name="phone"

                    value="<%=rs.getString("PhoneNumber")%>"

                    required>

                </div>


                <div class="input-box">

                    <label>Status</label>

                    <select name="status">

                        <option value="ACTIVE"
                        <%=rs.getString("AccountStatus")
                        .equals("ACTIVE")
                        ?"selected":""
                        %>>

                        ACTIVE

                        </option>

                        <option value="INACTIVE"
                        <%=rs.getString("AccountStatus")
                        .equals("INACTIVE")
                        ?"selected":""
                        %>>

                        INACTIVE

                        </option>

                    </select>

                </div>

            </div>


            <button
            class="submit-btn"
            type="submit">

            Update Customer

            </button>

            <a href="customer-management.jsp"
            class="back-btn">

            Back

            </a>

            </form>

        </section>

    </main>

</div>

<script>
feather.replace();
</script>

</body>
</html>

<%
try{

if(rs!=null)rs.close();
if(ps!=null)ps.close();
if(conn!=null)conn.close();

}catch(Exception ex){}
%>