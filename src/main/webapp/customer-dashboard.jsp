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

    <title>Customer Dashboard</title>

    <!-- GOOGLE FONT -->

    <link href="https://fonts.googleapis.com/css2?family=Poppins:wght@300;400;500;600;700&display=swap"
          rel="stylesheet">

    <!-- FEATHER ICONS -->

    <script src="https://unpkg.com/feather-icons"></script>

    <!-- CSS -->

    <link rel="stylesheet"
          href="css/style.css?v=30">

</head>

<body>

<!-- ========================================
     NAVBAR
======================================== -->

<nav class="navbar">

    <a href="#"
       class="navbar-logo">

        LightLab<span> Production</span>

    </a>

    <div class="navbar-nav">

        <a href="#portfolio">
            Portfolio
        </a>

        <a href="#booking">
            Booking
        </a>

        <a href="customer-booking-history.jsp">
            Booking History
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
     HERO SECTION
======================================== -->

<section class="hero customer-hero">

    <main class="content">

        <h1>

            Welcome,

            <span>

                <%= firstName %>

            </span>

        </h1>

        <p>

            Capture your unforgettable moments
            with LightLab Production.

        </p>

        <a href="#booking"
           class="cta">

            Make Booking

        </a>

    </main>

</section>

<!-- ========================================
     PORTFOLIO SECTION
======================================== -->

<section class="portfolio"
         id="portfolio">

    <h2>

        Our <span>Portfolio</span>

    </h2>

    <p class="portfolio-subtitle">

        Professional photography crafted
        with creativity and passion.

    </p>

    <!-- WEDDING -->

    <div class="portfolio-item">

        <div class="portfolio-image">

            <img src="img/portfolio1.jpg">

        </div>

        <div class="portfolio-content">

            <h3>

                Wedding <span>Photography</span>

            </h3>

            <p>

                Elegant and cinematic wedding
                moments captured beautifully
                for your special day.

            </p>

        </div>

    </div>

    <!-- EVENT -->

    <div class="portfolio-item reverse">

        <div class="portfolio-image">

            <img src="img/portfolio2.jpg">

        </div>

        <div class="portfolio-content">

            <h3>

                Event <span>Coverage</span>

            </h3>

            <p>

                Corporate events, dinners,
                celebrations and professional
                event storytelling.

            </p>

        </div>

    </div>

    <!-- ENGAGEMENT -->

    <div class="portfolio-item">

        <div class="portfolio-image">

            <img src="img/portfolio3.jpg">

        </div>

        <div class="portfolio-content">

            <h3>

                Engagement <span>Moments</span>

            </h3>

            <p>

                Romantic and memorable engagement
                shoots designed with creative direction.

            </p>

        </div>

    </div>

    <!-- STUDIO -->

    <div class="portfolio-item reverse">

        <div class="portfolio-image">

            <img src="img/portfolio4.jpg">

        </div>

        <div class="portfolio-content">

            <h3>

                Studio <span>Photography</span>

            </h3>

            <p>

                Professional studio portraits
                with premium lighting and editing.

            </p>

        </div>

    </div>
    <!-- PORTRAIT -->

    <div class="portfolio-item">

        <div class="portfolio-image">

            <img src="img/portfolio5.jpg">

        </div>

        <div class="portfolio-content">

            <h3>

                Portrait <span>Photography</span>

            </h3>

            <p>

                Creative portrait sessions designed
                to capture personality, confidence,
                and timeless memories with
                professional editing.

            </p>

        </div>

    </div>

</section>

<!-- ========================================
     BOOKING SECTION
======================================== -->

<section class="booking"
         id="booking">

    <h2>

        Make <span>Booking</span>

    </h2>

    <p class="booking-subtitle">

        Fill in your details below
        to reserve your photography session.

    </p>

    <div class="booking-container">

        <%
            String bookingSuccess =
                    request.getParameter("booking");

            if("success".equals(bookingSuccess)){
        %>

        <div style="
            background-color:#2ecc71;
            color:white;
            padding:1rem;
            border-radius:0.5rem;
            margin-bottom:1.5rem;
            font-weight:600;
            width:100%;
            text-align:center;
        ">

            Booking submitted successfully!

        </div>

        <%
            }
        %>

        <form action="BookingServlet"
              method="post"
              class="booking-form">

            <!-- CONTACT NAME -->

            <div class="input-box">

                <label>

                    Contact Name

                </label>

                <input type="text"
                       name="contactName"
                       required>

            </div>

            <!-- PHONE -->

            <div class="input-box">

                <label>

                    Phone Number

                </label>

                <input type="text"
                       name="contactPhone"
                       required>

            </div>

            <!-- EMAIL -->

            <div class="input-box">

                <label>

                    Email Address

                </label>

                <input type="email"
                       name="contactEmail"
                       required>

            </div>

            <!-- PACKAGE -->

            <div class="input-box">

                <label>

                    Select Package

                </label>

                <select name="packageID"
                        required>

                    <option value="">
                        Choose Package
                    </option>

                    <option value="1">
                        Wedding Package
                    </option>

                    <option value="2">
                        Event Coverage
                    </option>

                    <option value="3">
                        Engagement Package
                    </option>

                    <option value="4">
                        Studio Photography
                    </option>

                    <option value="5">
                        Portrait Session
                    </option>

                </select>

            </div>

            <!-- EVENT DATE -->

            <div class="input-box">

                <label>

                    Event Date

                </label>

                <input type="date"
                       name="eventDate"
                       required>

            </div>

            <!-- EVENT TIME -->

            <div class="input-box">

                <label>

                    Event Time

                </label>

                <input type="time"
                       name="eventTime"
                       required>

            </div>

            <!-- EVENT ADDRESS -->

            <div class="input-box full-width">

                <label>

                    Event Address

                </label>

                <textarea name="eventAddress"
                          required></textarea>

            </div>

            <!-- ADDITIONAL DETAILS -->

            <div class="input-box full-width">

                <label>

                    Additional Details

                </label>

                <textarea name="additionalDetails"></textarea>

            </div>

            <!-- SUBMIT -->

            <div class="full-width">

                <button type="submit"
                        class="submit-btn">

                    Submit Booking

                </button>

            </div>

        </form>

    </div>

</section>

<!-- ========================================
     FOOTER
======================================== -->

<footer>

    <div class="credit">

        <p>

            © 2026 LightLab Production |
            Customer Dashboard

        </p>

    </div>

</footer>

<!-- FEATHER ICONS -->

<script>

    feather.replace();

</script>

</body>
</html>