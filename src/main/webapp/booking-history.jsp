<%@ page contentType="text/html;charset=UTF-8" %>

<%
    Integer userID =
            (Integer) session.getAttribute("userID");

    String firstName =
            (String) session.getAttribute("firstName");

    String role =
            (String) session.getAttribute("role");

    if(userID == null ||
       role == null ||
       !role.equals("CUSTOMER")) {

        response.sendRedirect(
                "authentication.jsp"
        );

        return;
    }
%>

<!DOCTYPE html>
<html lang="en">

<head>

    <meta charset="UTF-8">

    <meta name="viewport"
          content="width=device-width, initial-scale=1.0">

    <title>Booking History</title>

    <!-- GOOGLE FONT -->

    <link href="https://fonts.googleapis.com/css2?family=Poppins:wght@300;400;500;600;700&display=swap"
          rel="stylesheet">

    <!-- FEATHER ICONS -->

    <script src="https://unpkg.com/feather-icons"></script>

    <!-- CSS -->

    <link rel="stylesheet"
          href="css/style.css?v=16">

</head>

<body>

<!-- ========================================
     NAVBAR
======================================== -->

<nav class="navbar">

    <a href="#" class="navbar-logo">

        LightLab<span> Production</span>

    </a>

    <div class="navbar-nav">

        <a href="customer-dashboard.jsp">

            Dashboard

        </a>

    </div>

    <div class="navbar-extra">

        <a href="LogoutServlet"
           class="nav-btn">

            Logout

        </a>

    </div>

</nav>
<!-- ========================================
     HERO BANNER
======================================== -->

<section class="booking-history-hero">

    <div class="booking-history-overlay"></div>

    <div class="booking-history-content">

        <h1>

            Your Booking <span>History</span>

        </h1>

        <p>

            Review your previous and
            upcoming photography bookings
            with LightLab Production.

        </p>

    </div>

</section>
<!-- ========================================
     BOOKING HISTORY
======================================== -->

<section class="admin-section booking-history-page">

    <div class="section-header">

        <h2>

            Booking History

        </h2>

        <p>

            Welcome Back,
            <span><%= firstName %></span>

        </p>

    </div>

    <!-- ========================================
         BOOKING TABLE
    ======================================== -->

    <table class="admin-table">

        <thead>

        <tr>

            <th>Booking ID</th>

            <th>Package</th>

            <th>Event Date</th>

            <th>Assigned Staff</th>

            <th>Payment Status</th>

            <th>Booking Status</th>

            <th>Action</th>

        </tr>

        </thead>

        <tbody>

        <!-- SAMPLE ROW 1 -->

        <tr>

            <td>B001</td>

            <td>Wedding Package</td>

            <td>15 June 2026</td>

            <td>LLS001 (Aiman)</td>

            <td>PAID</td>

            <td>

                <span class="status-confirmed">

                    CONFIRMED

                </span>

            </td>

            <td>

                <span class="status-active">

                    Completed

                </span>

            </td>

        </tr>

        <!-- SAMPLE ROW 2 -->

        <tr>

            <td>B002</td>

            <td>Studio Session</td>

            <td>22 June 2026</td>

            <td>LLS002 (Faris)</td>

            <td>

                <span class="status-pending">

                    PENDING

                </span>

            </td>

            <td>

                <span class="status-pending">

                    AWAITING PAYMENT

                </span>

            </td>

            <td>

                <a href="payment-success.jsp"
                   class="payment-btn">

                    Pay Now

                </a>

            </td>

        </tr>

        <!-- SAMPLE ROW 3 -->

        <tr>

            <td>B003</td>

            <td>Engagement Package</td>

            <td>05 July 2026</td>

            <td>LLS003 (Syafiq)</td>

            <td>

                <span class="status-completed">

                    PAID

                </span>

            </td>

            <td>

                <span class="status-completed">

                    COMPLETED

                </span>

            </td>

            <td>

                <span class="status-active">

                    Completed

                </span>

            </td>

        </tr>

        </tbody>

    </table>

<div style="
        margin-top:2rem;
        text-align:center;
        ">

    <a href="customer-dashboard.jsp"
       class="back-btn">

        Back To Dashboard

    </a>

</div>

</section>

<!-- FEATHER ICONS -->

<script>

    feather.replace();

</script>

</body>
</html>