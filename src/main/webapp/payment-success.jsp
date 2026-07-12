<%@ page contentType="text/html;charset=UTF-8" %>

<%
    String fullName = (String) session.getAttribute("fullName");

    if (fullName == null) {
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

    <title>Payment Successful</title>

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

<section class="payment-success-page">

    <!-- Dark Overlay -->
    <div class="payment-overlay"></div>

    <!-- Success Popup -->
    <div class="payment-popup">

        <div class="success-circle">
            <i data-feather="check"></i>
        </div>

        <h1>Payment Successful</h1>

        <p>
            Thank you,
            <span><%= fullName %></span>
        </p>

        <p class="payment-description">
            Your booking has been confirmed successfully.
            <br>
            We look forward to capturing your special moments.
        </p>

        <div class="popup-line"></div>

        <p class="booking-status">
            Booking Status
        </p>

        <span class="status-badge">
            CONFIRMED
        </span>

        <br><br>

        <a href="customer-dashboard.jsp" class="btn-success">
            Back To Dashboard
        </a>

    </div>

</section>

<script>
    feather.replace();
</script>

</body>
</html>