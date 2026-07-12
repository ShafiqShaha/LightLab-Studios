<%@ page contentType="text/html;charset=UTF-8" %>
<%
Integer userID = (Integer) session.getAttribute("userID");
String firstName = (String) session.getAttribute("firstName");
String role = (String) session.getAttribute("role");

if (userID == null || role == null || !role.equals("CUSTOMER")) {
    response.sendRedirect("authentication.jsp");
    return;
}
%>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Booking History</title>

    <link href="https://fonts.googleapis.com/css2?family=Poppins:wght@300;400;500;600;700&display=swap" rel="stylesheet">
    <script src="https://unpkg.com/feather-icons"></script>
    <link rel="stylesheet" href="css/style.css?v=16">
</head>

<body>

<nav class="navbar">
    <a href="#" class="navbar-logo">LightLab<span> Production</span></a>

    <div class="navbar-nav">
        <a href="customer-dashboard.jsp#portfolio">Portfolio</a>
        <a href="customer-dashboard.jsp#packages">Packages</a>
        <a href="customer-dashboard.jsp#booking">Booking</a>
        <a href="customer-booking-history.jsp" class="active">Booking History</a>
    </div>

    <div class="navbar-extra">
        <span class="welcome-user">
            <%= firstName.substring(0,1).toUpperCase() + firstName.substring(1).toLowerCase() %>
        </span>
        <a href="LogoutServlet" class="nav-btn">Logout</a>
    </div>
</nav>

<section class="booking-history-hero">
    <div class="booking-history-overlay"></div>

    <div class="booking-history-content">
        <h1>Your Booking <span>History</span></h1>
        <p>
            Review your previous and upcoming photography bookings
            with LightLab Production.
        </p>
    </div>
</section>

<section class="admin-section booking-history-page">
    <div class="section-header">
        <h2>Booking History</h2>
        <p>Welcome Back, <span><%= firstName %></span></p>
    </div>

    <table class="admin-table">
        <thead>
            <tr>
                <th>Package</th>
                <th>Event Date</th>
                <th>Assigned Staff</th>
                <th>Payment Status</th>
                <th>Booking Status</th>
                <th>Action</th>
            </tr>
        </thead>

        <tbody>
            <tr>
                <td>Wedding Package</td>
                <td>15 June 2026</td>
                <td>LLS001 (Aiman)</td>
                <td>PAID</td>
                <td><span class="status-confirmed">CONFIRMED</span></td>
                <td><span class="status-active">Completed</span></td>
            </tr>

            <tr>
                <td>Studio Session</td>
                <td>22 June 2026</td>
                <td>LLS002 (Faris)</td>
                <td><span class="status-pending">PENDING</span></td>
                <td><span class="status-pending">AWAITING PAYMENT</span></td>
                <td><a href="payment-success.jsp" class="payment-btn">Pay Now</a></td>
            </tr>

            <tr>
                <td>Engagement Package</td>
                <td>05 July 2026</td>
                <td>LLS003 (Syafiq)</td>
                <td><span class="status-completed">PAID</span></td>
                <td><span class="status-completed">COMPLETED</span></td>
                <td><span class="status-active">Completed</span></td>
            </tr>
        </tbody>
    </table>

    <div style="margin-top:2rem; text-align:center;">
        <a href="customer-dashboard.jsp" class="back-btn">Back To Dashboard</a>
    </div>
</section>

<script>
    feather.replace();
</script>

</body>
</html>