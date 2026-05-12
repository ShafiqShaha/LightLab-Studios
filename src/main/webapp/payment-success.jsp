<%@ page contentType="text/html;charset=UTF-8" %>

<%
    String fullName =
            (String) session.getAttribute("fullName");

    if(fullName == null){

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
          href="css/style.css?v=15">

</head>

<body>

<!-- ========================================
     PAYMENT SUCCESS PAGE
======================================== -->

<section class="register-page">

    <!-- DARK OVERLAY -->

    <div class="register-overlay"></div>

    <!-- SUCCESS CONTAINER -->

    <div class="register-form-container">

        <div class="register-form payment-success-box">

            <!-- SUCCESS ICON -->

            <div class="success-icon">

                <i data-feather="check-circle"></i>

            </div>

            <!-- SUCCESS MESSAGE -->

            <h2>

                Payment Successful

            </h2>

            <p class="success-message">

                Thank you,
                <span><%= fullName %></span>

                <br><br>

                Your booking payment has been
                successfully completed.

            </p>

            <!-- BUTTONS -->

            <div class="success-buttons">

                <a href="customer-dashboard.jsp"
                   class="btn">

                    Back To Dashboard

                </a>

            </div>

        </div>

    </div>

</section>

<!-- FEATHER ICONS -->

<script>

    feather.replace();

</script>

</body>
</html>