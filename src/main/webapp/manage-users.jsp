<%@ page contentType="text/html;charset=UTF-8" %>
<%@ page import="java.sql.*" %>
<%@ page import="util.DBConnection" %>

<%
    String role =
            (String) session.getAttribute("role");

    if(role == null || !role.equals("ADMIN")){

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

    <title>Manage Users</title>

    <!-- GOOGLE FONT -->

    <link href="https://fonts.googleapis.com/css2?family=Poppins:wght@300;400;500;600;700&display=swap"
          rel="stylesheet">

    <!-- FEATHER ICONS -->

    <script src="https://unpkg.com/feather-icons"></script>

    <!-- CSS -->

    <link rel="stylesheet"
          href="css/style.css?v=20">

</head>

<body>

<!-- ========================================
     ADMIN CONTAINER
======================================== -->

<div class="admin-container">

    <!-- ========================================
         SIDEBAR
    ======================================== -->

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
                <a href="packages.jsp">
                    <i data-feather="image"></i>
                    Packages
                </a>
            </li>

            <li>
                <a href="manage-users.jsp"
                   class="active">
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

    <!-- ========================================
         MAIN CONTENT
    ======================================== -->

    <main class="admin-main">

        <!-- PAGE HEADER -->

        <div class="admin-topbar">

        <%
            String success =
                    request.getParameter("success");

            if("disabled".equals(success)){
        %>

        <div style="
            background-color:#2ecc71;
            color:white;
            padding:1rem;
            border-radius:0.5rem;
            margin-bottom:1rem;
            font-weight:600;
        ">

            User disabled successfully!

        </div>

        <%
            }

            if("enabled".equals(success)){
        %>

        <div style="
            background-color:#3498db;
            color:white;
            padding:1rem;
            border-radius:0.5rem;
            margin-bottom:1rem;
            font-weight:600;
        ">

            User enabled successfully!

        </div>

        <%
            }

            if("updated".equals(success)){
        %>

        <div style="
            background-color:#f39c12;
            color:white;
            padding:1rem;
            border-radius:0.5rem;
            margin-bottom:1rem;
            font-weight:600;
        ">

            User updated successfully!

        </div>

        <%
            }

            if("added".equals(success)){
        %>

        <div style="
            background-color:#9b59b6;
            color:white;
            padding:1rem;
            border-radius:0.5rem;
            margin-bottom:1rem;
            font-weight:600;
        ">

            User added successfully!

        </div>

        <%
            }
        %>

            <h1>

                User Management

            </h1>

        </div>

        <!-- ========================================
             SEARCH + ADD USER
        ======================================== -->

        <div class="manage-header"
             style="
             display:flex;
             justify-content:space-between;
             align-items:center;
             gap:2rem;
             margin-bottom:2rem;
        ">

            <!-- SEARCH -->

            <div class="search-box">

                <input type="text"
                       placeholder="Search users...">

            </div>

            <!-- ADD USER -->

            <button class="btn"
                    onclick="openAddModal()"
                    style="
                    padding:1rem 2rem;
                    font-size:1rem;
                    font-weight:600;
                    border-radius:0.8rem;
                    min-width:180px;
                    box-shadow:
                    0 4px 12px rgba(0,0,0,0.3);
                    ">

                + Add User

            </button>

        </div>

        <!-- ========================================
             USERS TABLE
        ======================================== -->

        <section class="admin-section">

            <table class="admin-table">

                <thead>

                <tr>

                    <th>User ID</th>

                    <th>Username</th>

                    <th>First Name</th>

                    <th>Email</th>

                    <th>Role</th>

                    <th>Status</th>

                    <th>Actions</th>

                </tr>

                </thead>

                <tbody>

                <%
                    Connection conn = null;

                    PreparedStatement ps = null;

                    ResultSet rs = null;

                    try {

                        conn = DBConnection.getConnection();

                        String sql =
                                "SELECT * FROM USERS";

                        ps =
                                conn.prepareStatement(sql);

                        rs =
                                ps.executeQuery();

                        while(rs.next()) {

                            int userID =
                                    rs.getInt("UserID");

                            String username =
                                    rs.getString("Username");

                            String firstName =
                                    rs.getString("FirstName");

                            String lastName =
                                    rs.getString("LastName");

                            String email =
                                    rs.getString("Email");

                            String userRole =
                                    rs.getString("Role");

                            String status =
                                    rs.getString("AccountStatus");
                %>

                <tr>

                    <td>

                        <%= userID %>

                    </td>

                    <td>

                        <%= username %>

                    </td>

                    <td>

                        <%= firstName %>

                    </td>

                    <td>

                        <%= email %>

                    </td>

                    <td>

                        <%= userRole %>

                    </td>

                    <td>

                        <%
                            if(status.equals("ACTIVE")){
                        %>

                        <span class="status-active">

                            ACTIVE

                        </span>

                        <%
                            } else {
                        %>

                        <span style="
                            color:#e74c3c;
                            font-weight:600;
                            display:inline-block;
                            width:100%;
                            text-align:center;
                        ">

                            DISABLED

                        </span>

                        <%
                            }
                        %>

                    </td>

                    <td class="action-buttons">

                        <button class="edit-btn"
                                onclick="openEditModal(
                                '<%= userID %>',
                                '<%= firstName %>',
                                '<%= lastName %>',
                                '<%= username %>',
                                '<%= email %>',
                                '<%= userRole %>',
                                '<%= status %>'
                                )">

                            Edit

                        </button>

                        <%
                            if(userRole.equals("ADMIN")){
                        %>

                        <span style="
                            color:#888;
                            font-weight:600;
                            padding:0.5rem 1rem;
                        ">

                            Protected

                        </span>

                        <%
                            }
                            else if(status.equals("ACTIVE")){
                        %>

                        <a href="DisableUserServlet?id=<%= userID %>"
                           class="delete-btn"
                           onclick="return confirm(
                           'Are you sure you want to disable this user?')">

                            Disable

                        </a>

                        <%
                            }
                            else {
                        %>

                        <a href="EnableUserServlet?id=<%= userID %>"
                           class="enable-btn"
                           onclick="return confirm(
                           'Enable this user account?')">

                            Enable

                        </a>

                        <%
                            }
                        %>

                    </td>

                </tr>

                <%
                        }

                    } catch(Exception e){

                        e.printStackTrace();

                    } finally {

                        try {

                            if(rs != null){

                                rs.close();
                            }

                        } catch(Exception e){

                            e.printStackTrace();
                        }

                        try {

                            if(ps != null){

                                ps.close();
                            }

                        } catch(Exception e){

                            e.printStackTrace();
                        }

                        try {

                            if(conn != null){

                                conn.close();
                            }

                        } catch(Exception e){

                            e.printStackTrace();
                        }
                    }
                %>

                </tbody>

            </table>

        </section>

        <!-- ========================================
             EDIT USER MODAL
        ======================================== -->

        <div id="editModal"
             style="
             display:none;
             position:fixed;
             top:0;
             left:0;
             width:100%;
             height:100%;
             background:rgba(0,0,0,0.7);
             z-index:9999;
             justify-content:center;
             align-items:center;
        ">

            <div style="
                background:linear-gradient(
                135deg,
                #1f1f1f,
                #2b2b2b
                );
                padding:3rem;
                border-radius:1.5rem;
                width:550px;
                max-width:95%;
                border:1px solid #5c4127;
                box-shadow:
                0 0 25px rgba(0,0,0,0.6);
            ">

                <h2 style="
                    color:#fff;
                    margin-bottom:2rem;
                    text-align:center;
                    font-size:2rem;
                    font-weight:700;
                ">

                    Edit User

                </h2>

                <form action="UpdateUserServlet"
                      method="post">

                    <input type="hidden"
                           name="userID"
                           id="editUserID">

                    <div style="margin-bottom:1.2rem;">

                        <input type="text"
                               name="firstName"
                               id="editFirstName"
                               placeholder="First Name"
                               required
                               style="
                               width:100%;
                               padding:1rem 1.2rem;
                               background:#2d2d2d;
                               border:1px solid #5c4127;
                               border-radius:0.8rem;
                               color:white;
                               font-size:1rem;
                               outline:none;
                               box-sizing:border-box;
                               ">

                    </div>

                    <div style="margin-bottom:1.2rem;">

                        <input type="text"
                               name="lastName"
                               id="editLastName"
                               placeholder="Last Name"
                               required
                               style="
                               width:100%;
                               padding:1rem 1.2rem;
                               background:#2d2d2d;
                               border:1px solid #5c4127;
                               border-radius:0.8rem;
                               color:white;
                               font-size:1rem;
                               outline:none;
                               box-sizing:border-box;
                               ">

                    </div>

                    <div style="margin-bottom:1.2rem;">

                        <input type="text"
                               name="username"
                               id="editUsername"
                               placeholder="Username"
                               required
                               style="
                               width:100%;
                               padding:1rem 1.2rem;
                               background:#2d2d2d;
                               border:1px solid #5c4127;
                               border-radius:0.8rem;
                               color:white;
                               font-size:1rem;
                               outline:none;
                               box-sizing:border-box;
                               ">

                    </div>

                    <div style="margin-bottom:1.2rem;">

                        <input type="email"
                               name="email"
                               id="editEmail"
                               placeholder="Email"
                               required
                               style="
                               width:100%;
                               padding:1rem 1.2rem;
                               background:#2d2d2d;
                               border:1px solid #5c4127;
                               border-radius:0.8rem;
                               color:white;
                               font-size:1rem;
                               outline:none;
                               box-sizing:border-box;
                               ">

                    </div>

                    <div style="margin-bottom:1.2rem;">

                        <select name="role"
                                id="editRole"
                                style="
                                width:100%;
                                padding:1rem 1.2rem;
                                background:#2d2d2d;
                                border:1px solid #5c4127;
                                border-radius:0.8rem;
                                color:white;
                                font-size:1rem;
                                outline:none;
                                box-sizing:border-box;
                                ">

                            <option value="ADMIN">
                                ADMIN
                            </option>

                            <option value="STAFF">
                                STAFF
                            </option>

                            <option value="CUSTOMER">
                                CUSTOMER
                            </option>

                        </select>

                    </div>

                    <div style="margin-bottom:1.5rem;">

                        <select name="status"
                                id="editStatus"
                                style="
                                width:100%;
                                padding:1rem 1.2rem;
                                background:#2d2d2d;
                                border:1px solid #5c4127;
                                border-radius:0.8rem;
                                color:white;
                                font-size:1rem;
                                outline:none;
                                box-sizing:border-box;
                                ">

                            <option value="ACTIVE">
                                ACTIVE
                            </option>

                            <option value="DISABLED">
                                DISABLED
                            </option>

                        </select>

                    </div>

                    <div style="
                        display:flex;
                        gap:1rem;
                        margin-top:2rem;
                    ">

                        <button type="submit"
                                class="btn"
                                style="
                                flex:1;
                                "
                                onclick="return confirm(
                                'Update this user?')">

                            Update

                        </button>

                        <button type="button"
                                class="delete-btn"
                                style="
                                flex:1;
                                "
                                onclick="closeEditModal()">

                            Cancel

                        </button>

                    </div>

                </form>

            </div>

        </div>
        <!-- ========================================
             ADD USER MODAL
        ======================================== -->

        <div id="addModal"
             style="
             display:none;
             position:fixed;
             top:0;
             left:0;
             width:100%;
             height:100%;
             background:rgba(0,0,0,0.7);
             z-index:9999;
             justify-content:center;
             align-items:center;
        ">

            <div style="
                background:linear-gradient(
                135deg,
                #1f1f1f,
                #2b2b2b
                );
                padding:3rem;
                border-radius:1.5rem;
                width:550px;
                max-width:95%;
                border:1px solid #5c4127;
                box-shadow:
                0 0 25px rgba(0,0,0,0.6);
            ">

                <h2 style="
                    color:#fff;
                    margin-bottom:2rem;
                    text-align:center;
                    font-size:2rem;
                    font-weight:700;
                ">

                    Add New User

                </h2>

                <form action="AddUserServlet"
                      method="post">

                    <div style="margin-bottom:1.2rem;">

                        <input type="text"
                               name="firstName"
                               placeholder="First Name"
                               required
                               style="
                               width:100%;
                               padding:1rem 1.2rem;
                               background:#2d2d2d;
                               border:1px solid #5c4127;
                               border-radius:0.8rem;
                               color:white;
                               font-size:1rem;
                               box-sizing:border-box;
                               ">

                    </div>

                    <div style="margin-bottom:1.2rem;">

                        <input type="text"
                               name="lastName"
                               placeholder="Last Name"
                               required
                               style="
                               width:100%;
                               padding:1rem 1.2rem;
                               background:#2d2d2d;
                               border:1px solid #5c4127;
                               border-radius:0.8rem;
                               color:white;
                               font-size:1rem;
                               box-sizing:border-box;
                               ">

                    </div>

                    <div style="margin-bottom:1.2rem;">

                        <input type="text"
                               name="username"
                               placeholder="Username"
                               required
                               style="
                               width:100%;
                               padding:1rem 1.2rem;
                               background:#2d2d2d;
                               border:1px solid #5c4127;
                               border-radius:0.8rem;
                               color:white;
                               font-size:1rem;
                               box-sizing:border-box;
                               ">

                    </div>

                    <div style="margin-bottom:1.2rem;">

                        <input type="email"
                               name="email"
                               placeholder="Email"
                               required
                               style="
                               width:100%;
                               padding:1rem 1.2rem;
                               background:#2d2d2d;
                               border:1px solid #5c4127;
                               border-radius:0.8rem;
                               color:white;
                               font-size:1rem;
                               box-sizing:border-box;
                               ">

                    </div>

                    <div style="margin-bottom:1.2rem;">

                        <input type="password"
                               name="password"
                               placeholder="Password"
                               required
                               style="
                               width:100%;
                               padding:1rem 1.2rem;
                               background:#2d2d2d;
                               border:1px solid #5c4127;
                               border-radius:0.8rem;
                               color:white;
                               font-size:1rem;
                               box-sizing:border-box;
                               ">

                    </div>

                    <div style="margin-bottom:1.5rem;">

                        <select name="role"
                                style="
                                width:100%;
                                padding:1rem 1.2rem;
                                background:#2d2d2d;
                                border:1px solid #5c4127;
                                border-radius:0.8rem;
                                color:white;
                                font-size:1rem;
                                box-sizing:border-box;
                                ">

                            <option value="ADMIN">
                                ADMIN
                            </option>

                            <option value="STAFF">
                                STAFF
                            </option>

                            <option value="CUSTOMER">
                                CUSTOMER
                            </option>

                        </select>

                    </div>

                    <div style="
                        display:flex;
                        gap:1rem;
                        margin-top:2rem;
                    ">

                        <button type="submit"
                                class="btn"
                                style="flex:1;">

                            Add User

                        </button>

                        <button type="button"
                                class="delete-btn"
                                style="flex:1;"
                                onclick="closeAddModal()">

                            Cancel

                        </button>

                    </div>

                </form>

            </div>

        </div>
    </main>

</div>

<!-- FEATHER ICONS -->

<script>

    feather.replace();

    // ========================================
    // EDIT USER MODAL
    // ========================================

    function openEditModal(
        id,
        firstName,
        lastName,
        username,
        email,
        role,
        status
    ){

        document.getElementById(
        "editModal").style.display = "flex";

        document.getElementById(
        "editUserID").value = id;

        document.getElementById(
        "editFirstName").value = firstName;

        document.getElementById(
        "editLastName").value = lastName;

        document.getElementById(
        "editUsername").value = username;

        document.getElementById(
        "editEmail").value = email;

        document.getElementById(
        "editRole").value = role;

        document.getElementById(
        "editStatus").value = status;
    }

    function closeEditModal(){

        document.getElementById(
        "editModal").style.display = "none";
    }

    // ========================================
    // ADD USER MODAL
    // ========================================

    function openAddModal(){

        document.getElementById(
        "addModal").style.display = "flex";
    }

    function closeAddModal(){

        document.getElementById(
        "addModal").style.display = "none";
    }

</script>

</body>
</html>