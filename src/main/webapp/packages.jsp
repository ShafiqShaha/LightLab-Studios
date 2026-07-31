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

<link href="https://fonts.googleapis.com/css2?family=Playfair+Display:ital,wght@0,400..900;1,400..900&family=Poppins:wght@300;400;500;600;700&display=swap" rel="stylesheet">

<script src="https://unpkg.com/feather-icons"></script>

<link rel="stylesheet" href="css/style.css?v=20">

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

<div class="admin-container">

    <!-- SIDEBAR -->

    <aside class="sidebar">

        <div class="sidebar-logo">

            <h2>LightLab<span> Production</span></h2>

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

            <button onclick="openAddModal()"
               class="submit-btn" style="border:none; cursor:pointer;">
               + Add New Package
            </button>

        </div>

        <!-- TABLE -->

        <section class="admin-section">

            <table class="admin-table">

                <thead>

                    <tr>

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
                        "AVAILABLE".equals(rs.getString("PackageStatus"))
                        ? "status-active"
                        : "status-disabled"
                    %>">
                        <%=rs.getString("PackageStatus")%>
                    </span>
                    </td>

                    <td class="action-buttons">
                        <button class="edit-btn" onclick="openEditModal(<%= rs.getInt("PackageID") %>, '<%= rs.getString("PackageName").replace("'", "\\'") %>', <%= rs.getDouble("PackagePrice") %>, '<%= rs.getString("CoverageTime").replace("'", "\\'") %>', '<%= rs.getString("PackageDescription").replace("'", "\\'") %>', '<%= rs.getString("PackageStatus") %>')">
                            Edit
                        </button>
                        <button class="delete-btn" onclick="deletePackage(<%= rs.getInt("PackageID") %>)">
                            Delete
                        </button>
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

        <!-- ========================================
             FOOTER
        ======================================== -->

        <footer>

            <div class="credit">

                <p>

                    © 2026 LightLab Production |
                    Packages

                </p>

            </div>

        </footer>

    </main>

</div>

<!-- ========================================
     ADD PACKAGE MODAL
======================================== -->
<div id="addModal" style="
     display:none;
     position:fixed;
     inset:0;
     background:rgba(0,0,0,0.85);
     z-index:9998;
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
                    Expand the <br><span>Collection</span>
                </h3>
                <p style="color:#bbb; font-size:0.9rem; line-height:1.6; max-width:280px; font-weight:300;">
                    Introduce a new photography experience for your clients.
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
                Add New <span>Package</span>
            </h2>
            <p style="color:#888; font-size:0.9rem; margin-bottom:25px; text-align:left;">
                Create a photography package listing.
            </p>

            <form id="addPackageForm" action="AddPackageServlet" method="post" style="display:grid; grid-template-columns:1fr; gap:1.2rem; text-align:left;">
                <div class="input-box" style="margin:0;">
                    <label style="display:block; color:#aaa; font-size:0.85rem; margin-bottom:6px; font-weight:500;">Package Name</label>
                    <input type="text" name="name" required style="width:100%; padding:11px 15px; border-radius:8px; border:1px solid rgba(255,255,255,0.1); background:rgba(0,0,0,0.3); color:white; outline:none; transition:0.3s;" onfocus="this.style.borderColor='var(--primary)'" onblur="this.style.borderColor='rgba(255,255,255,0.1)'">
                </div>

                <div style="display:grid; grid-template-columns:1fr 1fr; gap:1rem;">
                    <div class="input-box" style="margin:0;">
                        <label style="display:block; color:#aaa; font-size:0.85rem; margin-bottom:6px; font-weight:500;">Price (RM)</label>
                        <input type="number" step="0.01" name="price" required style="width:100%; padding:11px 15px; border-radius:8px; border:1px solid rgba(255,255,255,0.1); background:rgba(0,0,0,0.3); color:white; outline:none; transition:0.3s;" onfocus="this.style.borderColor='var(--primary)'" onblur="this.style.borderColor='rgba(255,255,255,0.1)'">
                    </div>
                    <div class="input-box" style="margin:0;">
                        <label style="display:block; color:#aaa; font-size:0.85rem; margin-bottom:6px; font-weight:500;">Coverage Time</label>
                        <input type="text" name="coverage" placeholder="e.g. 4 Hours" required style="width:100%; padding:11px 15px; border-radius:8px; border:1px solid rgba(255,255,255,0.1); background:rgba(0,0,0,0.3); color:white; outline:none; transition:0.3s;" onfocus="this.style.borderColor='var(--primary)'" onblur="this.style.borderColor='rgba(255,255,255,0.1)'">
                    </div>
                </div>

                <div class="input-box" style="margin:0;">
                    <label style="display:block; color:#aaa; font-size:0.85rem; margin-bottom:6px; font-weight:500;">Description</label>
                    <textarea name="desc" required style="width:100%; height:80px; padding:11px 15px; border-radius:8px; border:1px solid rgba(255,255,255,0.1); background:rgba(0,0,0,0.3); color:white; outline:none; resize:none; transition:0.3s;" onfocus="this.style.borderColor='var(--primary)'" onblur="this.style.borderColor='rgba(255,255,255,0.1)'"></textarea>
                </div>

                <div class="input-box" style="margin:0;">
                    <label style="display:block; color:#aaa; font-size:0.85rem; margin-bottom:6px; font-weight:500;">Status</label>
                    <select name="status" style="width:100%; padding:11px 15px; border-radius:8px; border:1px solid rgba(255,255,255,0.1); background:rgba(0,0,0,0.9); color:white; outline:none; transition:0.3s;" onfocus="this.style.borderColor='var(--primary)'" onblur="this.style.borderColor='rgba(255,255,255,0.1)'">
                        <option value="AVAILABLE">AVAILABLE</option>
                        <option value="UNAVAILABLE">UNAVAILABLE</option>
                    </select>
                </div>

                <button type="submit" class="edit-btn" style="margin-top:10px; border-radius:50px; padding:14px; border:none; background:linear-gradient(135deg, #c69b63, #8d6238); color:white; font-weight:600; font-size:0.95rem; cursor:pointer;">
                    Add Package
                </button>
            </form>
        </div>
    </div>
</div>

<!-- ========================================
     EDIT PACKAGE MODAL
======================================== -->
<div id="editModal" style="
     display:none;
     position:fixed;
     inset:0;
     background:rgba(0,0,0,0.85);
     z-index:9998;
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
                    Refine the <br><span>Details</span>
                </h3>
                <p style="color:#bbb; font-size:0.9rem; line-height:1.6; max-width:280px; font-weight:300;">
                    Keep package structures up to date for your customers.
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
                Edit <span>Package</span>
            </h2>
            <p style="color:#888; font-size:0.9rem; margin-bottom:25px; text-align:left;">
                Modify the package listing configurations.
            </p>

            <form id="editPackageForm" action="UpdatePackageServlet" method="post" style="display:grid; grid-template-columns:1fr; gap:1.2rem; text-align:left;">
                <input type="hidden" name="id" id="editPackageID">

                <div class="input-box" style="margin:0;">
                    <label style="display:block; color:#aaa; font-size:0.85rem; margin-bottom:6px; font-weight:500;">Package Name</label>
                    <input type="text" name="name" id="editPackageName" required style="width:100%; padding:11px 15px; border-radius:8px; border:1px solid rgba(255,255,255,0.1); background:rgba(0,0,0,0.3); color:white; outline:none; transition:0.3s;" onfocus="this.style.borderColor='var(--primary)'" onblur="this.style.borderColor='rgba(255,255,255,0.1)'">
                </div>

                <div style="display:grid; grid-template-columns:1fr 1fr; gap:1rem;">
                    <div class="input-box" style="margin:0;">
                        <label style="display:block; color:#aaa; font-size:0.85rem; margin-bottom:6px; font-weight:500;">Price (RM)</label>
                        <input type="number" step="0.01" name="price" id="editPackagePrice" required style="width:100%; padding:11px 15px; border-radius:8px; border:1px solid rgba(255,255,255,0.1); background:rgba(0,0,0,0.3); color:white; outline:none; transition:0.3s;" onfocus="this.style.borderColor='var(--primary)'" onblur="this.style.borderColor='rgba(255,255,255,0.1)'">
                    </div>
                    <div class="input-box" style="margin:0;">
                        <label style="display:block; color:#aaa; font-size:0.85rem; margin-bottom:6px; font-weight:500;">Coverage Time</label>
                        <input type="text" name="coverage" id="editPackageCoverage" required style="width:100%; padding:11px 15px; border-radius:8px; border:1px solid rgba(255,255,255,0.1); background:rgba(0,0,0,0.3); color:white; outline:none; transition:0.3s;" onfocus="this.style.borderColor='var(--primary)'" onblur="this.style.borderColor='rgba(255,255,255,0.1)'">
                    </div>
                </div>

                <div class="input-box" style="margin:0;">
                    <label style="display:block; color:#aaa; font-size:0.85rem; margin-bottom:6px; font-weight:500;">Description</label>
                    <textarea name="desc" id="editPackageDesc" required style="width:100%; height:80px; padding:11px 15px; border-radius:8px; border:1px solid rgba(255,255,255,0.1); background:rgba(0,0,0,0.3); color:white; outline:none; resize:none; transition:0.3s;" onfocus="this.style.borderColor='var(--primary)'" onblur="this.style.borderColor='rgba(255,255,255,0.1)'"></textarea>
                </div>

                <div class="input-box" style="margin:0;">
                    <label style="display:block; color:#aaa; font-size:0.85rem; margin-bottom:6px; font-weight:500;">Status</label>
                    <select name="status" id="editPackageStatus" style="width:100%; padding:11px 15px; border-radius:8px; border:1px solid rgba(255,255,255,0.1); background:rgba(0,0,0,0.9); color:white; outline:none; transition:0.3s;" onfocus="this.style.borderColor='var(--primary)'" onblur="this.style.borderColor='rgba(255,255,255,0.1)'">
                        <option value="AVAILABLE">AVAILABLE</option>
                        <option value="UNAVAILABLE">UNAVAILABLE</option>
                    </select>
                </div>

                <div style="display:flex; gap:1rem; margin-top:10px;">
                    <button type="submit" class="edit-btn" style="flex:1.2; border-radius:50px; padding:14px; border:none; background:linear-gradient(135deg, #c69b63, #8d6238); color:white; font-weight:600; font-size:0.95rem; cursor:pointer;">
                        Update Package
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
     CINEMATIC ADMIN SUCCESS MODAL
======================================== -->
<div id="cinematicSuccessModal" style="
     display:none;
     position:fixed;
     inset:0;
     background:rgba(0,0,0,0.85);
     z-index:9999;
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
         width:480px;
         max-width:90%;
         box-shadow: 0 0 50px rgba(0,0,0,.65), 0 0 20px rgba(180,126,73,.18);
         position: relative;
    ">
        <div class="success-circle" style="
             width:95px;
             height:95px;
             margin:auto;
             border-radius:50%;
             display:flex;
             justify-content:center;
             align-items:center;
             background:linear-gradient(135deg, #c69b63, #8d6238);
             box-shadow: 0 0 35px rgba(180, 126, 73, 0.45);
        ">
            <i data-feather="check" style="width:50px; height:50px; color:white; stroke-width:3;"></i>
        </div>

        <h1 id="successModalTitle" style="margin-top:30px; font-size:2.2rem; color:white; letter-spacing:2px; text-transform:uppercase;">
            Action <span>Successful</span>
        </h1>

        <p id="successModalMessage" style="color:#d3d3d3; line-height:1.9; margin-top:18px;">
            The operation completed successfully.
        </p>

        <div class="popup-line" style="width:70%; height:1px; margin:35px auto; background: linear-gradient(to right, transparent, rgba(180,126,73,.7), transparent);"></div>

        <button onclick="location.reload()" class="btn-success" style="padding:14px 45px; border-radius:50px; cursor:pointer; font-weight:600; font-size: 1rem; border: none; background: linear-gradient(135deg, #c69b63, #8d6238); color: white; display: inline-block;">
            OK
        </button>
    </div>
</div>

<!-- ========================================
     CINEMATIC ADMIN CONFIRM MODAL
======================================== -->
<div id="cinematicConfirmModal" style="
     display:none;
     position:fixed;
     inset:0;
     background:rgba(0,0,0,0.85);
     z-index:9999;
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
         width:480px;
         max-width:90%;
         box-shadow: 0 0 50px rgba(0,0,0,.65), 0 0 20px rgba(180,126,73,.18);
         position: relative;
    ">
        <div class="success-circle" style="
             width:95px;
             height:95px;
             margin:auto;
             border-radius:50%;
             display:flex;
             justify-content:center;
             align-items:center;
             background:linear-gradient(135deg, #c0392b, #8e44ad);
             box-shadow: 0 0 35px rgba(192, 57, 43, 0.45);
        ">
            <i data-feather="trash-2" style="width:45px; height:45px; color:white; stroke-width:2.5;"></i>
        </div>

        <h1 style="margin-top:30px; font-size:2.2rem; color:white; letter-spacing:2px; text-transform:uppercase;">
            Confirm <span>Deletion</span>
        </h1>

        <p style="color:#d3d3d3; line-height:1.9; margin-top:18px; font-size:1.1rem;">
            Are you sure you want to delete this photography package?
        </p>
        <p style="color:#888; font-size:0.9rem; margin-top:5px;">
            This will hide the package from the booking list.
        </p>

        <div class="popup-line" style="width:70%; height:1px; margin:35px auto; background: linear-gradient(to right, transparent, rgba(180,126,73,.7), transparent);"></div>

        <div style="display:flex; gap:1rem; justify-content:center;">
            <button id="confirmDeleteBtn" class="btn-success" style="padding:14px 35px; border-radius:50px; cursor:pointer; font-weight:600; font-size: 1rem; border: none; background: #c0392b; color: white;">
                Delete
            </button>
            <button onclick="closeConfirmModal()" class="btn-success" style="padding:14px 35px; border-radius:50px; cursor:pointer; font-weight:600; font-size: 1rem; border: 1px solid #444; background: #2a2a2a; color: white;">
                Cancel
            </button>
        </div>
    </div>
</div>

<script src="https://unpkg.com/feather-icons"></script>
<script>
    feather.replace();

    // Modal Control Functions
    function openAddModal() {
        document.getElementById("addModal").style.display = "flex";
    }
    function closeAddModal() {
        document.getElementById("addModal").style.display = "none";
    }

    function openEditModal(id, name, price, coverage, desc, status) {
        document.getElementById("editPackageID").value = id;
        document.getElementById("editPackageName").value = name;
        document.getElementById("editPackagePrice").value = price;
        document.getElementById("editPackageCoverage").value = coverage;
        document.getElementById("editPackageDesc").value = desc;
        document.getElementById("editPackageStatus").value = status;
        document.getElementById("editModal").style.display = "flex";
    }
    function closeEditModal() {
        document.getElementById("editModal").style.display = "none";
    }

    function showSuccessPopup(title, message) {
        document.getElementById("successModalTitle").innerHTML = title;
        document.getElementById("successModalMessage").innerHTML = message;
        document.getElementById("cinematicSuccessModal").style.display = "flex";
        if (window.feather) {
            window.feather.replace();
        }
    }

    let packageIdToDelete = null;

    // AJAX Delete Package with Confirm Modal
    function deletePackage(id) {
        packageIdToDelete = id;
        document.getElementById("cinematicConfirmModal").style.display = "flex";
        if (window.feather) {
            window.feather.replace();
        }
    }

    function closeConfirmModal() {
        document.getElementById("cinematicConfirmModal").style.display = "none";
        packageIdToDelete = null;
    }

    document.addEventListener("DOMContentLoaded", function() {
        // Bind Confirm Delete Action
        const confirmBtn = document.getElementById("confirmDeleteBtn");
        if (confirmBtn) {
            confirmBtn.addEventListener("click", function() {
                if (packageIdToDelete !== null) {
                    const id = packageIdToDelete;
                    closeConfirmModal();
                    
                    fetch("DeletePackageServlet?id=" + id + "&ajax=true")
                        .then(res => res.text())
                        .then(data => {
                            if (data.trim() === "success") {
                                showSuccessPopup("Package <span>Deleted</span>", "The package has been removed from your active list.");
                            } else {
                                alert("Delete failed.");
                            }
                        })
                        .catch(err => {
                            console.error(err);
                            alert("Error deleting package.");
                        });
                }
            });
        }

        // Add Package AJAX Form Submit
        const addForm = document.getElementById("addPackageForm");
        if (addForm) {
            addForm.addEventListener("submit", function(e) {
                e.preventDefault();
                const formData = new FormData(addForm);
                formData.append("ajax", "true");
                const params = new URLSearchParams(formData);

                fetch("AddPackageServlet", {
                    method: "POST",
                    headers: { "Content-Type": "application/x-www-form-urlencoded" },
                    body: params.toString()
                })
                .then(res => res.text())
                .then(data => {
                    if (data.trim() === "success") {
                        closeAddModal();
                        showSuccessPopup("Package <span>Added</span>", "The new photography package has been successfully created.");
                    } else {
                        alert("Failed to add package.");
                    }
                })
                .catch(err => {
                    console.error(err);
                    alert("Error adding package.");
                });
            });
        }

        // Edit Package AJAX Form Submit
        const editForm = document.getElementById("editPackageForm");
        if (editForm) {
            editForm.addEventListener("submit", function(e) {
                e.preventDefault();
                const formData = new FormData(editForm);
                formData.append("ajax", "true");
                const params = new URLSearchParams(formData);

                fetch("UpdatePackageServlet", {
                    method: "POST",
                    headers: { "Content-Type": "application/x-www-form-urlencoded" },
                    body: params.toString()
                })
                .then(res => res.text())
                .then(data => {
                    if (data.trim() === "success") {
                        closeEditModal();
                        showSuccessPopup("Package <span>Updated</span>", "The package details have been updated successfully.");
                    } else {
                        alert("Failed to update package.");
                    }
                })
                .catch(err => {
                    console.error(err);
                    alert("Error updating package.");
                });
            });
        }
    });
</script>

</body>
</html>