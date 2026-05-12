<%@ page contentType="text/html;charset=UTF-8" %>

<%
    String fullName =
            (String) session.getAttribute("fullName");

    String role =
            (String) session.getAttribute("role");

    if(fullName == null || !role.equals("ADMIN")){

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

    <title>Admin Dashboard</title>

    <!-- GOOGLE FONT -->

    <link href="https://fonts.googleapis.com/css2?family=Poppins:wght@300;400;500;600;700&display=swap"
          rel="stylesheet">

    <!-- FEATHER ICONS -->

    <script src="https://unpkg.com/feather-icons"></script>

    <!-- CSS -->

    <link rel="stylesheet"
          href="css/style.css?v=12">

</head>

<body>

<!-- ========================================
     SIDEBAR
======================================== -->

<div class="admin-container">

    <aside class="sidebar">

        <div class="sidebar-logo">

            <h2>

                LightLab

            </h2>

        </div>

        <ul class="sidebar-menu">

            <li>

                <a href="#dashboard">

                    <i data-feather="home"></i>

                    Dashboard

                </a>

            </li>

            <li>

                <a href="#bookings">

                    <i data-feather="calendar"></i>

                    Bookings

                </a>

            </li>

            <li>

                <a href="#customers">

                    <i data-feather="users"></i>

                    Customers

                </a>

            </li>

            <li>

                <a href="#staff">

                    <i data-feather="camera"></i>

                    Staff

                </a>

            </li>

            <li>

                <a href="#payments">

                    <i data-feather="credit-card"></i>

                    Payments

                </a>

            </li>

            <li>

                <a href="#packages">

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

    <!-- ========================================
         MAIN CONTENT
    ======================================== -->

    <main class="admin-main">

        <!-- TOPBAR -->

        <div class="admin-topbar">

            <h1>

                Welcome,
                <span><%= fullName %></span>

            </h1>

        </div>

        <!-- ========================================
             DASHBOARD CARDS
        ======================================== -->

        <section class="dashboard-cards"
                 id="dashboard">

            <!-- CARD 1 -->

            <div class="dashboard-card">

                <h3>

                    Total Customers

                </h3>

                <p>

                    25

                </p>

            </div>

            <!-- CARD 2 -->

            <div class="dashboard-card">

                <h3>

                    Total Bookings

                </h3>

                <p>

                    48

                </p>

            </div>

            <!-- CARD 3 -->

            <div class="dashboard-card">

                <h3>

                    Pending Payments

                </h3>

                <p>

                    7

                </p>

            </div>

            <!-- CARD 4 -->

            <div class="dashboard-card">

                <h3>

                    Total Revenue

                </h3>

                <p>

                    RM 18,500

                </p>

            </div>

        </section>

        <!-- ========================================
             BOOKINGS TABLE
        ======================================== -->

        <section class="admin-section"
                 id="bookings">

            <div class="section-header">

                <h2>

                    Booking Management

                </h2>

            </div>

            <table class="admin-table">

                <thead>

                <tr>

                    <th>ID</th>

                    <th>Customer</th>

                    <th>Package</th>

                    <th>Status</th>

                    <th>Assigned Staff</th>

                </tr>

                </thead>

                <tbody>

                <tr>

                    <td>B001</td>

                    <td>Shafiq</td>

                    <td>Wedding</td>

                    <td>PENDING</td>

                    <td>LLS001</td>

                </tr>

                <tr>

                    <td>B002</td>

                    <td>Adam</td>

                    <td>Studio</td>

                    <td>CONFIRMED</td>

                    <td>LLS002</td>

                </tr>

                </tbody>

            </table>

        </section>

        <!-- ========================================
             CUSTOMER MANAGEMENT
        ======================================== -->

        <section class="admin-section"
                 id="customers">

            <div class="section-header">

                <h2>

                    Customer Management

                </h2>

            </div>

            <table class="admin-table">

                <thead>

                <tr>

                    <th>User ID</th>

                    <th>Name</th>

                    <th>Email</th>

                    <th>Status</th>

                </tr>

                </thead>

                <tbody>

                <tr>

                    <td>LLC001</td>

                    <td>Adam Lee</td>

                    <td>adam@gmail.com</td>

                    <td>ACTIVE</td>

                </tr>

                <tr>

                    <td>LLC002</td>

                    <td>Siti Aisyah</td>

                    <td>siti@gmail.com</td>

                    <td>ACTIVE</td>

                </tr>

                </tbody>

            </table>

        </section>

        <!-- ========================================
             STAFF MANAGEMENT
        ======================================== -->

        <section class="admin-section"
                 id="staff">

            <div class="section-header">

                <h2>

                    Staff Management

                </h2>

            </div>

            <table class="admin-table">

                <thead>

                <tr>

                    <th>Staff ID</th>

                    <th>Name</th>

                    <th>Email</th>

                    <th>Assigned Bookings</th>

                </tr>

                </thead>

                <tbody>

                <tr>

                    <td>LLS001</td>

                    <td>Aiman Hakim</td>

                    <td>aiman@lightlab.com</td>

                    <td>5</td>

                </tr>

                <tr>

                    <td>LLS002</td>

                    <td>Faris Daniel</td>

                    <td>faris@lightlab.com</td>

                    <td>4</td>

                </tr>

                </tbody>

            </table>

        </section>

        <!-- ========================================
             PAYMENT MANAGEMENT
        ======================================== -->

        <section class="admin-section"
                 id="payments">

            <div class="section-header">

                <h2>

                    Payment Management

                </h2>

            </div>

            <table class="admin-table">

                <thead>

                <tr>

                    <th>Payment ID</th>

                    <th>Booking ID</th>

                    <th>Amount</th>

                    <th>Status</th>

                </tr>

                </thead>

                <tbody>

                <tr>

                    <td>P001</td>

                    <td>B001</td>

                    <td>RM3500</td>

                    <td>PAID</td>

                </tr>

                <tr>

                    <td>P002</td>

                    <td>B002</td>

                    <td>RM1500</td>

                    <td>PENDING</td>

                </tr>

                </tbody>

            </table>

        </section>

    </main>

</div>

<!-- FEATHER ICONS -->

<script>

    feather.replace();

</script>

</body>
</html>