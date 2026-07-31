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

    <link href="https://fonts.googleapis.com/css2?family=Playfair+Display:ital,wght@0,400..900;1,400..900&family=Poppins:wght@300;400;500;600;700&display=swap" rel="stylesheet">

    <!-- FEATHER ICONS -->

    <script src="https://unpkg.com/feather-icons"></script>

    <!-- CSS -->

    <link rel="stylesheet"
          href="css/style.css?v=20">

    <style>
        @media (max-width: 768px) {
            .booking-modal-img {
                display: none !important;
            }
        }
        h2 span {
            color: var(--primary);
        }
    </style>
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

            <h2>LightLab<span> Production</span></h2>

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
                <a href="customer-management.jsp">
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

        <div class="alert-box alert-success">
            User disabled successfully!
        </div>

        <%
            }

            if("enabled".equals(success)){
        %>

        <div class="alert-box alert-success">
            User enabled successfully!
        </div>

        <%
            }

            if("updated".equals(success)){
        %>

        <div class="alert-box alert-success">
            User updated successfully!
        </div>

        <%
            }

            if("added".equals(success)){
        %>

        <div class="alert-box alert-success">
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

            <div style="max-height: 480px; overflow-y: auto; border: 1px solid #2a2a2a; border-radius: 8px;">
                <table id="usersTable" class="admin-table" style="margin: 0; border: none; border-radius: 0;">

                <thead>

                <tr>

                    <th onclick="sortTable('usersTable', 0, false)" style="cursor: pointer; user-select: none;">Username <i data-feather="chevrons-up-down" style="width: 12px; height: 12px; margin-left: 4px; vertical-align: middle;"></i></th>

                    <th onclick="sortTable('usersTable', 1, false)" style="cursor: pointer; user-select: none;">First Name <i data-feather="chevrons-up-down" style="width: 12px; height: 12px; margin-left: 4px; vertical-align: middle;"></i></th>

                    <th onclick="sortTable('usersTable', 2, false)" style="cursor: pointer; user-select: none;">Email <i data-feather="chevrons-up-down" style="width: 12px; height: 12px; margin-left: 4px; vertical-align: middle;"></i></th>

                    <th onclick="sortTable('usersTable', 3, false)" style="cursor: pointer; user-select: none;">Role <i data-feather="chevrons-up-down" style="width: 12px; height: 12px; margin-left: 4px; vertical-align: middle;"></i></th>

                    <th onclick="sortTable('usersTable', 4, false)" style="cursor: pointer; user-select: none;">Status <i data-feather="chevrons-up-down" style="width: 12px; height: 12px; margin-left: 4px; vertical-align: middle;"></i></th>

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
                        <span class="status-active" style="display: inline-flex; align-items: center; justify-content: center; width: 100%; text-align: center;">ACTIVE</span>
                        <%
                            } else {
                        %>
                        <span class="status-disabled" style="color:#e74c3c; font-weight:600; display: inline-flex; align-items: center; justify-content: center; width: 100%; text-align: center;">DISABLED</span>
                        <%
                            }
                        %>
                    </td>

                    <td class="action-buttons">
                        <button class="edit-btn" onclick="openEditModal('<%= userID %>', '<%= firstName %>', '<%= lastName %>', '<%= username %>', '<%= email %>', '<%= userRole %>', '<%= status %>')">Edit</button>
                        <%
                            if(userRole.equals("ADMIN")){
                        %>
                        <span style="color:#888; font-weight:600; padding:0.5rem 1rem;">Protected</span>
                        <%
                            }
                            else if(status.equals("ACTIVE")){
                        %>
                        <button class="delete-btn" onclick="disableUser('<%= userID %>')">Disable</button>
                        <%
                            }
                            else {
                        %>
                        <button class="enable-btn" onclick="enableUser('<%= userID %>')">Enable</button>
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
            </div>
        </section>

        <!-- ========================================
             EDIT USER MODAL
        ======================================== -->
        <div id="editModal" style="
             display:none;
             position:fixed;
             inset:0;
             background:rgba(0,0,0,0.85);
             z-index:9999;
             justify-content:center;
             align-items:center;
             backdrop-filter:blur(10px);
        ">
            <div style="
                 background:rgba(18,18,18,0.98);
                 border:1px solid rgba(180,126,73,0.3);
                 border-radius:24px;
                 display:flex;
                 width:1050px;
                 max-width:92%;
                 height:650px;
                 max-height:90vh;
                 box-shadow: 0 0 50px rgba(0,0,0,0.8), 0 0 20px rgba(180,126,73,0.15);
                 position:relative;
                 overflow:hidden;
            ">
                <!-- Close Button -->
                <button onclick="closeEditModal()" style="
                        position:absolute;
                        top:20px;
                        right:20px;
                        background:rgba(0,0,0,0.5);
                        border:1px solid rgba(255,255,255,0.1);
                        color:white;
                        width:40px;
                        height:40px;
                        border-radius:50%;
                        display:flex;
                        justify-content:center;
                        align-items:center;
                        cursor:pointer;
                        z-index:10;
                        transition:0.3s;
                ">
                    <i data-feather="x" style="width:20px; height:20px;"></i>
                </button>

                <!-- Left Side: Image -->
                <div style="
                     flex:1;
                     background-image:url('img/popup-windows.jpg');
                     background-size:cover;
                     background-position:center;
                     position:relative;
                " class="booking-modal-img">
                    <div style="
                         position:absolute;
                         inset:0;
                         background:linear-gradient(to right, transparent, rgba(18,18,18,0.98));
                    "></div>
                    <div style="
                         position:absolute;
                         bottom:40px;
                         left:40px;
                         right:40px;
                         z-index:2;
                         text-align:left;
                    ">
                        <h3 style="font-family:'Playfair Display', serif; font-size:2.2rem; color:white; font-style:italic; line-height:1.2; margin-bottom:10px;">
                            Refine user <br><span>Access</span>
                        </h3>
                        <p style="color:#bbb; font-size:0.9rem; line-height:1.6; max-width:280px; font-weight:300;">
                            Configure authorization credentials and system access permissions.
                        </p>
                    </div>
                </div>

                <!-- Right Side: Form -->
                <div style="
                     flex:1.2;
                     padding:50px 60px;
                     overflow-y:auto;
                     display:flex;
                     flex-direction:column;
                     justify-content:center;
                ">
                    <h2 style="font-family:'Playfair Display', serif; font-size:2.2rem; color:white; margin-bottom:5px; text-align:left;">
                        Edit <span>User</span>
                    </h2>
                    <p style="color:#888; font-size:0.9rem; margin-bottom:25px; text-align:left;">
                        Update the user profile and authorization level.
                    </p>

                    <form action="UpdateUserServlet" method="post" style="display:grid; grid-template-columns:1fr; gap:1rem; text-align:left;">
                        <input type="hidden" name="userID" id="editUserID">

                        <div style="display:grid; grid-template-columns:1fr 1fr; gap:1rem;">
                            <div class="input-box" style="margin:0;">
                                <label style="display:block; color:#aaa; font-size:0.85rem; margin-bottom:6px; font-weight:500;">First Name</label>
                                <input type="text" name="firstName" id="editFirstName" required style="width:100%; padding:11px 15px; border-radius:8px; border:1px solid rgba(255,255,255,0.1); background:rgba(0,0,0,0.3); color:white; outline:none; transition:0.3s;" onfocus="this.style.borderColor='var(--primary)'" onblur="this.style.borderColor='rgba(255,255,255,0.1)'">
                            </div>
                            <div class="input-box" style="margin:0;">
                                <label style="display:block; color:#aaa; font-size:0.85rem; margin-bottom:6px; font-weight:500;">Last Name</label>
                                <input type="text" name="lastName" id="editLastName" required style="width:100%; padding:11px 15px; border-radius:8px; border:1px solid rgba(255,255,255,0.1); background:rgba(0,0,0,0.3); color:white; outline:none; transition:0.3s;" onfocus="this.style.borderColor='var(--primary)'" onblur="this.style.borderColor='rgba(255,255,255,0.1)'">
                            </div>
                        </div>

                        <div class="input-box" style="margin:0;">
                            <label style="display:block; color:#aaa; font-size:0.85rem; margin-bottom:6px; font-weight:500;">Username</label>
                            <input type="text" name="username" id="editUsername" required style="width:100%; padding:11px 15px; border-radius:8px; border:1px solid rgba(255,255,255,0.1); background:rgba(0,0,0,0.3); color:white; outline:none; transition:0.3s;" onfocus="this.style.borderColor='var(--primary)'" onblur="this.style.borderColor='rgba(255,255,255,0.1)'">
                        </div>

                        <div class="input-box" style="margin:0;">
                            <label style="display:block; color:#aaa; font-size:0.85rem; margin-bottom:6px; font-weight:500;">Email Address</label>
                            <input type="email" name="email" id="editEmail" required style="width:100%; padding:11px 15px; border-radius:8px; border:1px solid rgba(255,255,255,0.1); background:rgba(0,0,0,0.3); color:white; outline:none; transition:0.3s;" onfocus="this.style.borderColor='var(--primary)'" onblur="this.style.borderColor='rgba(255,255,255,0.1)'">
                        </div>

                        <div class="input-box" style="margin:0;">
                            <label style="display:block; color:#aaa; font-size:0.85rem; margin-bottom:6px; font-weight:500;">Reset Password <span style="color:#666; font-size:0.75rem;">(leave blank to keep current)</span></label>
                            <input type="password" name="password" id="editPassword" placeholder="Enter new password" style="width:100%; padding:11px 15px; border-radius:8px; border:1px solid rgba(255,255,255,0.1); background:rgba(0,0,0,0.3); color:white; outline:none; transition:0.3s;" onfocus="this.style.borderColor='var(--primary)'" onblur="this.style.borderColor='rgba(255,255,255,0.1)'">
                        </div>

                        <div style="display:grid; grid-template-columns:1fr 1fr; gap:1rem;">
                            <div class="input-box" style="margin:0;">
                                <label style="display:block; color:#aaa; font-size:0.85rem; margin-bottom:6px; font-weight:500;">Role</label>
                                <select name="role" id="editRole" style="width:100%; padding:11px 15px; border-radius:8px; border:1px solid rgba(255,255,255,0.1); background:rgba(0,0,0,0.9); color:white; outline:none; transition:0.3s;" onfocus="this.style.borderColor='var(--primary)'" onblur="this.style.borderColor='rgba(255,255,255,0.1)'">
                                    <option value="ADMIN">ADMIN</option>
                                    <option value="STAFF">STAFF</option>
                                    <option value="CUSTOMER">CUSTOMER</option>
                                </select>
                            </div>
                            <div class="input-box" style="margin:0;">
                                <label style="display:block; color:#aaa; font-size:0.85rem; margin-bottom:6px; font-weight:500;">Status</label>
                                <select name="status" id="editStatus" style="width:100%; padding:11px 15px; border-radius:8px; border:1px solid rgba(255,255,255,0.1); background:rgba(0,0,0,0.9); color:white; outline:none; transition:0.3s;" onfocus="this.style.borderColor='var(--primary)'" onblur="this.style.borderColor='rgba(255,255,255,0.1)'">
                                    <option value="ACTIVE">ACTIVE</option>
                                    <option value="DISABLED">DISABLED</option>
                                </select>
                            </div>
                        </div>

                        <div style="display:flex; gap:0.5rem; margin-top:10px;">
                            <button type="submit" class="edit-btn" style="flex:1; border-radius:50px; padding:14px; border:none; background:linear-gradient(135deg, #c69b63, #8d6238); color:white; font-weight:600; font-size:0.95rem; cursor:pointer;">
                                Update
                            </button>
                            <button type="button" onclick="deleteUserFromEditModal()" class="delete-btn" style="flex:1; border-radius:50px; padding:14px; border:none; background:#c0392b; color:white; font-weight:600; font-size:0.95rem; cursor:pointer;">
                                Delete
                            </button>
                            <button type="button" onclick="closeEditModal()" style="flex:0.8; border-radius:50px; padding:14px; border:1px solid #444; background:#2a2a2a; color:white; font-weight:600; font-size:0.95rem; cursor:pointer;">
                                Cancel
                            </button>
                        </div>
                    </form>
                </div>
            </div>
        </div>
        <!-- ========================================
             ADD USER MODAL
        ======================================== -->
        <div id="addModal" style="
             display:none;
             position:fixed;
             inset:0;
             background:rgba(0,0,0,0.85);
             z-index:9999;
             justify-content:center;
             align-items:center;
             backdrop-filter:blur(10px);
        ">
            <div style="
                 background:rgba(18,18,18,0.98);
                 border:1px solid rgba(180,126,73,0.3);
                 border-radius:24px;
                 display:flex;
                 width:1050px;
                 max-width:92%;
                 height:650px;
                 max-height:90vh;
                 box-shadow: 0 0 50px rgba(0,0,0,0.8), 0 0 20px rgba(180,126,73,0.15);
                 position:relative;
                 overflow:hidden;
            ">
                <!-- Close Button -->
                <button onclick="closeAddModal()" style="
                        position:absolute;
                        top:20px;
                        right:20px;
                        background:rgba(0,0,0,0.5);
                        border:1px solid rgba(255,255,255,0.1);
                        color:white;
                        width:40px;
                        height:40px;
                        border-radius:50%;
                        display:flex;
                        justify-content:center;
                        align-items:center;
                        cursor:pointer;
                        z-index:10;
                        transition:0.3s;
                ">
                    <i data-feather="x" style="width:20px; height:20px;"></i>
                </button>

                <!-- Left Side: Image -->
                <div style="
                     flex:1;
                     background-image:url('img/popup-windows.jpg');
                     background-size:cover;
                     background-position:center;
                     position:relative;
                " class="booking-modal-img">
                    <div style="
                         position:absolute;
                         inset:0;
                         background:linear-gradient(to right, transparent, rgba(18,18,18,0.98));
                    "></div>
                    <div style="
                         position:absolute;
                         bottom:40px;
                         left:40px;
                         right:40px;
                         z-index:2;
                         text-align:left;
                    ">
                        <h3 style="font-family:'Playfair Display', serif; font-size:2.2rem; color:white; font-style:italic; line-height:1.2; margin-bottom:10px;">
                            Grant new <br><span>Access</span>
                        </h3>
                        <p style="color:#bbb; font-size:0.9rem; line-height:1.6; max-width:280px; font-weight:300;">
                            Create a secure profile credential to allow dashboard operations.
                        </p>
                    </div>
                </div>

                <!-- Right Side: Form -->
                <div style="
                     flex:1.2;
                     padding:50px 60px;
                     overflow-y:auto;
                     display:flex;
                     flex-direction:column;
                     justify-content:center;
                ">
                    <h2 style="font-family:'Playfair Display', serif; font-size:2.2rem; color:white; margin-bottom:5px; text-align:left;">
                        Add New <span>User</span>
                    </h2>
                    <p style="color:#888; font-size:0.9rem; margin-bottom:25px; text-align:left;">
                        Register a new administrator, staff, or customer profile.
                    </p>

                    <form action="AddUserServlet" method="post" style="display:grid; grid-template-columns:1fr; gap:1rem; text-align:left;">
                        <div style="display:grid; grid-template-columns:1fr 1fr; gap:1rem;">
                            <div class="input-box" style="margin:0;">
                                <label style="display:block; color:#aaa; font-size:0.85rem; margin-bottom:6px; font-weight:500;">First Name</label>
                                <input type="text" name="firstName" required style="width:100%; padding:11px 15px; border-radius:8px; border:1px solid rgba(255,255,255,0.1); background:rgba(0,0,0,0.3); color:white; outline:none; transition:0.3s;" onfocus="this.style.borderColor='var(--primary)'" onblur="this.style.borderColor='rgba(255,255,255,0.1)'">
                            </div>
                            <div class="input-box" style="margin:0;">
                                <label style="display:block; color:#aaa; font-size:0.85rem; margin-bottom:6px; font-weight:500;">Last Name</label>
                                <input type="text" name="lastName" required style="width:100%; padding:11px 15px; border-radius:8px; border:1px solid rgba(255,255,255,0.1); background:rgba(0,0,0,0.3); color:white; outline:none; transition:0.3s;" onfocus="this.style.borderColor='var(--primary)'" onblur="this.style.borderColor='rgba(255,255,255,0.1)'">
                            </div>
                        </div>

                        <div style="display:grid; grid-template-columns:1fr 1fr; gap:1rem;">
                            <div class="input-box" style="margin:0;">
                                <label style="display:block; color:#aaa; font-size:0.85rem; margin-bottom:6px; font-weight:500;">Username</label>
                                <input type="text" name="username" required style="width:100%; padding:11px 15px; border-radius:8px; border:1px solid rgba(255,255,255,0.1); background:rgba(0,0,0,0.3); color:white; outline:none; transition:0.3s;" onfocus="this.style.borderColor='var(--primary)'" onblur="this.style.borderColor='rgba(255,255,255,0.1)'">
                            </div>
                            <div class="input-box" style="margin:0;">
                                <label style="display:block; color:#aaa; font-size:0.85rem; margin-bottom:6px; font-weight:500;">Password</label>
                                <input type="password" name="password" required style="width:100%; padding:11px 15px; border-radius:8px; border:1px solid rgba(255,255,255,0.1); background:rgba(0,0,0,0.3); color:white; outline:none; transition:0.3s;" onfocus="this.style.borderColor='var(--primary)'" onblur="this.style.borderColor='rgba(255,255,255,0.1)'">
                            </div>
                        </div>

                        <div class="input-box" style="margin:0;">
                            <label style="display:block; color:#aaa; font-size:0.85rem; margin-bottom:6px; font-weight:500;">Email Address</label>
                            <input type="email" name="email" required style="width:100%; padding:11px 15px; border-radius:8px; border:1px solid rgba(255,255,255,0.1); background:rgba(0,0,0,0.3); color:white; outline:none; transition:0.3s;" onfocus="this.style.borderColor='var(--primary)'" onblur="this.style.borderColor='rgba(255,255,255,0.1)'">
                        </div>

                        <div class="input-box" style="margin:0;">
                            <label style="display:block; color:#aaa; font-size:0.85rem; margin-bottom:6px; font-weight:500;">Assign Role</label>
                            <select name="role" style="width:100%; padding:11px 15px; border-radius:8px; border:1px solid rgba(255,255,255,0.1); background:rgba(0,0,0,0.9); color:white; outline:none; transition:0.3s;" onfocus="this.style.borderColor='var(--primary)'" onblur="this.style.borderColor='rgba(255,255,255,0.1)'">
                                <option value="ADMIN">ADMIN</option>
                                <option value="STAFF">STAFF</option>
                                <option value="CUSTOMER">CUSTOMER</option>
                            </select>
                        </div>

                        <div style="display:flex; gap:1rem; margin-top:10px;">
                            <button type="submit" class="edit-btn" style="flex:1.2; border-radius:50px; padding:14px; border:none; background:linear-gradient(135deg, #c69b63, #8d6238); color:white; font-weight:600; font-size:0.95rem; cursor:pointer;">
                                Add User
                            </button>
                            <button type="button" onclick="closeAddModal()" style="flex:0.8; border-radius:50px; padding:14px; border:1px solid #444; background:#2a2a2a; color:white; font-weight:600; font-size:0.95rem; cursor:pointer;">
                                Cancel
                            </button>
                        </div>
                    </form>
                </div>
            </div>
        </div>
        <!-- ========================================
             FOOTER
        ======================================== -->

        <footer>

            <div class="credit">

                <p>

                    © 2026 LightLab Production |
                    Manage Users

                </p>

            </div>

        </footer>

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
        document.getElementById(
        "editPassword").value = "";
    }

    function closeEditModal(){
        document.getElementById("editModal").style.display = "none";
        document.getElementById("editPassword").value = "";
    }

    // ========================================
    // ADD USER MODAL
    // ========================================

    function openAddModal(){
        document.getElementById("addModal").style.display = "flex";
    }

    function closeAddModal(){
        document.getElementById("addModal").style.display = "none";
    }

    function deleteUserFromEditModal() {
        var id = document.getElementById("editUserID").value;
        if (!id) return;
        deleteUser(id);
    }

    var confirmCallback = null;

    function showCinematicConfirm(title, message, iconName, bgGradient, shadowColor, callback) {
        document.getElementById("confirmModalTitle").innerHTML = title;
        document.getElementById("confirmModalMessage").innerHTML = message;
        
        var circle = document.getElementById("confirmModalCircle");
        circle.style.background = bgGradient;
        circle.style.boxShadow = "0 0 35px " + shadowColor;
        
        var icon = document.getElementById("confirmModalIcon");
        icon.setAttribute("data-feather", iconName);
        
        confirmCallback = callback;
        document.getElementById("cinematicConfirmModal").style.display = "flex";
        if (window.feather) {
            window.feather.replace();
        }
    }

    function closeConfirmModal() {
        document.getElementById("cinematicConfirmModal").style.display = "none";
    }

    window.addEventListener('DOMContentLoaded', function() {
        var btn = document.getElementById("confirmYesBtn");
        if (btn) {
            btn.onclick = function() {
                closeConfirmModal();
                if (confirmCallback) {
                    confirmCallback();
                }
            };
        }
    });

    window.alert = function(message) {
        var title = document.getElementById("successModalTitle");
        var desc = document.getElementById("successModalMessage");
        var circle = document.getElementById("successModalCircle");
        var icon = document.getElementById("successModalIcon");
        var modal = document.getElementById("cinematicSuccessModal");
        
        if (title && desc && circle && icon && modal) {
            title.innerHTML = "Notification";
            desc.innerHTML = message;
            
            if (message.toLowerCase().includes("fail") || message.toLowerCase().includes("error")) {
                circle.style.background = "linear-gradient(135deg, #e74c3c, #c0392b)";
                circle.style.boxShadow = "0 0 35px rgba(231, 76, 60, 0.45)";
                icon.setAttribute("data-feather", "alert-circle");
            } else {
                circle.style.background = "linear-gradient(135deg, #c69b63, #8d6238)";
                circle.style.boxShadow = "0 0 35px rgba(180, 126, 73, 0.45)";
                icon.setAttribute("data-feather", "info");
            }
            
            modal.style.display = "flex";
            if (window.feather) window.feather.replace();
        } else {
            console.warn("Custom alert modal elements not found: " + message);
        }
    };

    function deleteUser(id) {
        showCinematicConfirm(
            "Delete <span>User</span>",
            "Are you sure you want to permanently delete this user account and all their records?",
            "trash-2",
            "linear-gradient(135deg, #e74c3c, #c0392b)",
            "rgba(231, 76, 60, 0.45)",
            function() {
                fetch("DeleteUserServlet?id=" + id + "&ajax=true", { method: "POST" })
                .then(response => response.text())
                .then(data => {
                    if (data.trim() === "success") {
                        closeEditModal();
                        
                        // Red cinematic styling for delete action
                        var circle = document.getElementById("successModalCircle");
                        circle.style.background = "linear-gradient(135deg, #e74c3c, #c0392b)";
                        circle.style.boxShadow = "0 0 35px rgba(231, 76, 60, 0.45)";
                        
                        var icon = document.getElementById("successModalIcon");
                        icon.setAttribute("data-feather", "trash-2");
                        
                        document.getElementById("successModalTitle").innerHTML = "Deleted <span>Successfully</span>";
                        document.getElementById("successModalMessage").innerHTML = "User profile and all associated assignments have been permanently removed.";
                        
                        document.getElementById("cinematicSuccessModal").style.display = "flex";
                        if (window.feather) {
                            window.feather.replace();
                        }
                    } else {
                        alert("Delete failed: " + data);
                    }
                })
                .catch(err => {
                    console.error(err);
                    alert("Error deleting user.");
                });
            }
        );
    }

    function disableUser(id) {
        showCinematicConfirm(
            "Disable <span>User</span>",
            "Are you sure you want to suspend this user's account access?",
            "user-x",
            "linear-gradient(135deg, #e67e22, #d35400)",
            "rgba(230, 126, 34, 0.45)",
            function() {
                fetch("DisableUserServlet?id=" + id + "&ajax=true", { method: "POST" })
                .then(response => response.text())
                .then(data => {
                    if (data.trim() === "success") {
                        // Orange cinematic styling for disable action
                        var circle = document.getElementById("successModalCircle");
                        circle.style.background = "linear-gradient(135deg, #e67e22, #d35400)";
                        circle.style.boxShadow = "0 0 35px rgba(230, 126, 34, 0.45)";
                        
                        var icon = document.getElementById("successModalIcon");
                        icon.setAttribute("data-feather", "user-x");
                        
                        document.getElementById("successModalTitle").innerHTML = "Disabled <span>Successfully</span>";
                        document.getElementById("successModalMessage").innerHTML = "The user account access has been suspended.";
                        
                        document.getElementById("cinematicSuccessModal").style.display = "flex";
                        if (window.feather) {
                            window.feather.replace();
                        }
                    } else {
                        alert("Operation failed: " + data);
                    }
                })
                .catch(err => {
                    console.error(err);
                    alert("Error disabling user.");
                });
            }
        );
    }

    function enableUser(id) {
        showCinematicConfirm(
            "Enable <span>User</span>",
            "Are you sure you want to restore access to this user account?",
            "user-check",
            "linear-gradient(135deg, #2ecc71, #27ae60)",
            "rgba(46, 204, 113, 0.45)",
            function() {
                fetch("EnableUserServlet?id=" + id + "&ajax=true", { method: "POST" })
                .then(response => response.text())
                .then(data => {
                    if (data.trim() === "success") {
                        // Green cinematic styling for enable action
                        var circle = document.getElementById("successModalCircle");
                        circle.style.background = "linear-gradient(135deg, #2ecc71, #27ae60)";
                        circle.style.boxShadow = "0 0 35px rgba(46, 204, 113, 0.45)";
                        
                        var icon = document.getElementById("successModalIcon");
                        icon.setAttribute("data-feather", "user-check");
                        
                        document.getElementById("successModalTitle").innerHTML = "Enabled <span>Successfully</span>";
                        document.getElementById("successModalMessage").innerHTML = "The user account access has been fully restored.";
                        
                        document.getElementById("cinematicSuccessModal").style.display = "flex";
                        if (window.feather) {
                            window.feather.replace();
                        }
                    } else {
                        alert("Operation failed: " + data);
                    }
                })
                .catch(err => {
                    console.error(err);
                    alert("Error enabling user.");
                });
            }
        );
    }

    // Intercept Edit User Form submission with cinematic confirmation and AJAX success modals
    window.addEventListener('DOMContentLoaded', function() {
        var editForm = document.querySelector('#editModal form');
        if (editForm) {
            editForm.onsubmit = function(e) {
                e.preventDefault();
                var form = this;
                showCinematicConfirm(
                    "Update <span>User</span>",
                    "Are you sure you want to save modifications to this user profile?",
                    "user-check",
                    "linear-gradient(135deg, #c69b63, #8d6238)",
                    "rgba(180, 126, 73, 0.45)",
                    function() {
                        var formData = new FormData(form);
                        var params = new URLSearchParams(formData);
                        fetch("UpdateUserServlet", {
                            method: "POST",
                            headers: { "Content-Type": "application/x-www-form-urlencoded" },
                            body: params.toString()
                        })
                        .then(response => {
                            closeEditModal();
                            
                            var circle = document.getElementById("successModalCircle");
                            circle.style.background = "linear-gradient(135deg, #c69b63, #8d6238)";
                            circle.style.boxShadow = "0 0 35px rgba(180, 126, 73, 0.45)";
                            
                            var icon = document.getElementById("successModalIcon");
                            icon.setAttribute("data-feather", "check");
                            
                            document.getElementById("successModalTitle").innerHTML = "Updated <span>Successfully</span>";
                            document.getElementById("successModalMessage").innerHTML = "User profile changes have been saved to the database.";
                            
                            document.getElementById("cinematicSuccessModal").style.display = "flex";
                            if (window.feather) {
                                window.feather.replace();
                            }
                        })
                        .catch(err => {
                            console.error(err);
                            alert("Error updating user.");
                        });
                    }
                );
            };
        }
    });

    // Table Column Sorting Utility
    function sortTable(tableId, colIndex, isNumeric) {
        const table = document.getElementById(tableId);
        if (!table) return;
        const tbody = table.querySelector('tbody');
        const rows = Array.from(tbody.querySelectorAll('tr'));
        
        let dir = table.getAttribute('data-sort-dir') === 'asc' ? 'desc' : 'asc';
        table.setAttribute('data-sort-dir', dir);
        
        const sortedRows = rows.sort((a, b) => {
            let cellA = a.cells[colIndex];
            let cellB = b.cells[colIndex];
            if (!cellA || !cellB) return 0;
            
            let valA = cellA.innerText.trim();
            let valB = cellB.innerText.trim();
            
            if (isNumeric) {
                let numA = parseFloat(valA.replace(/[^\d.-]/g, ''));
                let numB = parseFloat(valB.replace(/[^\d.-]/g, ''));
                if (isNaN(numA)) numA = 0;
                if (isNaN(numB)) numB = 0;
                return dir === 'asc' ? numA - numB : numB - numA;
            } else {
                return dir === 'asc' ? valA.localeCompare(valB) : valB.localeCompare(valA);
            }
        });
        
        tbody.innerHTML = '';
        sortedRows.forEach(row => tbody.appendChild(row));
        if (window.feather) feather.replace();
    }
</script>

<!-- ========================================
     CINEMATIC CONFIRM MODAL
======================================== -->
<div id="cinematicConfirmModal" style="
     display:none;
     position:fixed;
     inset:0;
     background:rgba(0,0,0,0.85);
     z-index:99999;
     justify-content:center;
     align-items:center;
     backdrop-filter:blur(10px);
">
    <div class="payment-popup" style="
         background:rgba(18,18,18,.95);
         border:1px solid rgba(180,126,73,.35);
         padding:50px;
         border-radius:24px;
         text-align:center;
         width:520px;
         max-width:90%;
         box-shadow: 0 0 50px rgba(0,0,0,.65), 0 0 20px rgba(180,126,73,.18);
    ">
        <div id="confirmModalCircle" style="
             width:105px;
             height:105px;
             margin:auto;
             border-radius:50%;
             display:flex;
             justify-content:center;
             align-items:center;
             background:linear-gradient(135deg, #e74c3c, #c0392b);
             box-shadow: 0 0 35px rgba(231, 76, 60, 0.45);
        ">
             <i id="confirmModalIcon" data-feather="help-circle" style="width:55px; height:55px; color:white; stroke-width:3;"></i>
        </div>

        <h1 id="confirmModalTitle" style="margin-top:30px; font-size:2.2rem; color:white; letter-spacing:2px; text-transform:uppercase;">
            Confirm <span>Action</span>
        </h1>

        <p id="confirmModalMessage" style="color:#d3d3d3; line-height:1.9; margin-top:18px; font-size:1.05rem;">
            Are you sure you want to proceed?
        </p>

        <div class="popup-line" style="width:70%; height:1px; margin:35px auto; background: linear-gradient(to right, transparent, rgba(180,126,73,.7), transparent);"></div>

        <div style="display:flex; gap:1rem; justify-content:center;">
            <button id="confirmYesBtn" class="btn-success" style="padding:14px 35px; border-radius:50px; cursor:pointer; font-weight:600; font-size: 1rem; border: none; background: linear-gradient(135deg, #c69b63, #8d6238); color: white;">
                Confirm
            </button>
            <button onclick="closeConfirmModal()" class="btn-success" style="padding:14px 35px; border-radius:50px; cursor:pointer; font-weight:600; font-size: 1rem; border: 1px solid #444; background: #2a2a2a; color: white;">
                Cancel
            </button>
        </div>
    </div>
</div>

<!-- ========================================
     CINEMATIC ACTION SUCCESS MODAL
======================================== -->
<div id="cinematicSuccessModal" style="
     display:none;
     position:fixed;
     inset:0;
     background:rgba(0,0,0,0.85);
     z-index:99999;
     justify-content:center;
     align-items:center;
     backdrop-filter:blur(10px);
">
    <div class="payment-popup" style="
         background:rgba(18,18,18,.95);
         border:1px solid rgba(180,126,73,.35);
         padding:50px;
         border-radius:24px;
         text-align:center;
         width:520px;
         max-width:90%;
         box-shadow: 0 0 50px rgba(0,0,0,.65), 0 0 20px rgba(180,126,73,.18);
    ">
        <div id="successModalCircle" class="success-circle" style="
             width:105px;
             height:105px;
             margin:auto;
             border-radius:50%;
             display:flex;
             justify-content:center;
             align-items:center;
             background:linear-gradient(135deg, #c69b63, #8d6238);
             box-shadow: 0 0 35px rgba(180, 126, 73, 0.45);
        ">
             <i id="successModalIcon" data-feather="check" style="width:55px; height:55px; color:white; stroke-width:3;"></i>
        </div>

        <h1 id="successModalTitle" style="margin-top:30px; font-size:2.2rem; color:white; letter-spacing:2px; text-transform:uppercase;">
            Deleted <span>Successfully</span>
        </h1>

        <p id="successModalMessage" style="color:#d3d3d3; line-height:1.9; margin-top:18px; font-size:1.05rem;">
            User profile and all associated assignments have been permanently removed.
        </p>

        <div class="popup-line" style="width:70%; height:1px; margin:35px auto; background: linear-gradient(to right, transparent, rgba(180,126,73,.7), transparent);"></div>

        <button onclick="location.reload()" class="btn-success" style="padding:14px 45px; border-radius:50px; cursor:pointer; font-weight:600; font-size: 1rem; border: none; background: linear-gradient(135deg, #c69b63, #8d6238); color: white; transition: 0.3s;" onmouseover="this.style.transform='translateY(-2px)'" onmouseout="this.style.transform='translateY(0)'">
            OK
        </button>
    </div>
</div>

</body>
</html>