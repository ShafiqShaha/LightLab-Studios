<%@ page contentType="text/html;charset=UTF-8" %>

<%
    String username =
            (String) session.getAttribute("username");

    String firstName =
            (String) session.getAttribute("firstName");

    String role =
            (String) session.getAttribute("role");

    if(username == null || !role.equals("STAFF")){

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

    <title>Staff Dashboard</title>

    <!-- GOOGLE FONT -->

    <link href="https://fonts.googleapis.com/css2?family=Poppins:wght@300;400;500;600;700&display=swap"
          rel="stylesheet">

    <!-- FEATHER ICONS -->

    <script src="https://unpkg.com/feather-icons"></script>

    <!-- CSS -->

    <link rel="stylesheet"
          href="css/style.css?v=14">

</head>

<body>

<!-- ========================================
     STAFF DASHBOARD
======================================== -->

<div class="admin-container">

    <!-- ========================================
         SIDEBAR
    ======================================== -->

    <aside class="sidebar">

        <div class="sidebar-logo">

            <h2>

                LightLab Staff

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

                    Assigned Bookings

                </a>

            </li>

            <li>

                <a href="#schedule">

                    <i data-feather="clock"></i>

                    Schedule

                </a>

            </li>

            <li>

                <a href="#customers">

                    <i data-feather="users"></i>

                    Customers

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
                <span>

                    <%= username %>
                    (<%= firstName %>)

                </span>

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

                    Assigned Bookings

                </h3>

                <p>

                    8

                </p>

            </div>

            <!-- CARD 2 -->

            <div class="dashboard-card">

                <h3>

                    Upcoming Events

                </h3>

                <p>

                    3

                </p>

            </div>

            <!-- CARD 3 -->

            <div class="dashboard-card">

                <h3>

                    Completed Shoots

                </h3>

                <p>

                    21

                </p>

            </div>

            <!-- CARD 4 -->

            <div class="dashboard-card">

                <h3>

                    Pending Tasks

                </h3>

                <p>

                    2

                </p>

            </div>

        </section>

        <!-- ========================================
             ASSIGNED BOOKINGS
        ======================================== -->

        <section class="admin-section"
                 id="bookings">

            <div class="section-header">

                <h2>

                    Assigned Bookings

                </h2>

            </div>

            <table class="admin-table">

                <thead>

                <tr>

                    <th>Booking ID</th>

                    <th>Customer</th>

                    <th>Package</th>

                    <th>Event Date</th>

                    <th>Status</th>

                </tr>

                </thead>

                <tbody>

                <tr>

                    <td>B001</td>

                    <td>Adam Lee</td>

                    <td>Wedding Package</td>

                    <td>15 June 2026</td>

                    <td>PENDING</td>

                </tr>

                <tr>

                    <td>B002</td>

                    <td>Siti Aisyah</td>

                    <td>Studio Session</td>

                    <td>22 June 2026</td>

                    <td>CONFIRMED</td>

                </tr>

                </tbody>

            </table>

        </section>

        <!-- ========================================
             EVENT SCHEDULE
        ======================================== -->

        <section class="admin-section"
                 id="schedule">

            <div class="section-header">

                <h2>

                    Upcoming Schedule

                </h2>

            </div>

            <table class="admin-table">

                <thead>

                <tr>

                    <th>Date</th>

                    <th>Event</th>

                    <th>Location</th>

                </tr>

                </thead>

                <tbody>

                <tr>

                    <td>15 June 2026</td>

                    <td>Wedding Shoot</td>

                    <td>Johor Bahru</td>

                </tr>

                <tr>

                    <td>22 June 2026</td>

                    <td>Studio Portrait</td>

                    <td>LightLab Studio</td>

                </tr>

                </tbody>

            </table>

        </section>

        <!-- ========================================
             CUSTOMER DETAILS
        ======================================== -->

        <section class="admin-section"
                 id="customers">

            <div class="section-header">

                <h2>

                    Customer Details

                </h2>

            </div>

            <table class="admin-table">

                <thead>

                <tr>

                    <th>Customer</th>

                    <th>Phone</th>

                    <th>Email</th>

                    <th>Package</th>

                </tr>

                </thead>

                <tbody>

                <tr>

                    <td>Adam Lee</td>

                    <td>0123456789</td>

                    <td>adam@gmail.com</td>

                    <td>Wedding Package</td>

                </tr>

                <tr>

                    <td>Siti Aisyah</td>

                    <td>0139876543</td>

                    <td>siti@gmail.com</td>

                    <td>Studio Session</td>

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