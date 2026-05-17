<%@ page contentType="text/html;charset=UTF-8"
         import="java.sql.*,util.DBConnection" %>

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

        <span class="welcome-user">

            <%= firstName.substring(0,1).toUpperCase()
                + firstName.substring(1).toLowerCase() %>

        </span>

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

                <%= firstName.substring(0,1).toUpperCase()
                    + firstName.substring(1).toLowerCase() %>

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
     PACKAGE SHOWCASE
======================================== -->

<section class="portfolio"
         id="packages">

    <h2>

        Our <span>Packages</span>

    </h2>

    <p class="portfolio-subtitle">

        Choose the perfect photography package
        for your special moments.

    </p>

    <div class="package-grid">

        <%

        Connection packageConn = null;
        PreparedStatement packagePs = null;
        ResultSet packageRs = null;

        try{

            packageConn =
            DBConnection.getConnection();

            packagePs =
            packageConn.prepareStatement(

            "SELECT * FROM photo_package " +
            "WHERE PackageStatus='AVAILABLE'"

            );

            packageRs = packagePs.executeQuery();

            while(packageRs.next()){

        %>

        <div class="package-card">

            <h3>

                <%= packageRs.getString("PackageName") %>

            </h3>

            <p class="package-price">

                RM<%= String.format(
                "%.2f",
                packageRs.getDouble("PackagePrice")
                ) %>

            </p>

            <p class="package-coverage">

                Coverage:
                <%= packageRs.getString("CoverageTime") %>

            </p>

            <p class="package-description">

                <%= packageRs.getString(
                "PackageDescription") %>

            </p>

        </div>

               <%

                    }

                }catch(Exception e){

                    e.printStackTrace();

                }finally{

                    try{

                        if(packageRs != null)
                            packageRs.close();

                        if(packagePs != null)
                            packagePs.close();

                        if(packageConn != null)
                            packageConn.close();

                    }catch(Exception ex){}
                }

                %>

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

        <%
            String bookingError =
                    request.getParameter("error");

            if("invalidname".equals(bookingError)){
        %>

        <div style="
            background-color:#e74c3c;
            color:white;
            padding:1rem;
            border-radius:0.5rem;
            margin-bottom:1.5rem;
            font-weight:600;
            width:100%;
            text-align:center;
        ">

            Contact Name must contain letters only.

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

                   Contact Name <span class="required-star">*</span>

                </label>

                <input type="text"
                       name="contactName"
                       pattern="[A-Za-z\s'-]+"
                       title="Please enter letters only for Contact Name"
                       required>

            </div>

            <!-- PHONE -->

            <div class="input-box">

                <label>

                    Phone Number <span class="required-star">*</span>

                </label>

                <input type="text"
                       name="contactPhone"
                       required>

            </div>

            <!-- EMAIL -->

            <div class="input-box">

                <label>

                    Email Address <span class="required-star">*</span>

                </label>

                <input type="email"
                       name="contactEmail"
                       required>

            </div>

            <!-- PACKAGE -->

            <div class="input-box">

                <label>

                    Select Package <span class="required-star">*</span>

                </label>

                <select name="packageID"
                        required>

                    <option value="">
                        Choose Package
                    </option>

                    <%

                    Connection conn = null;
                    PreparedStatement ps = null;
                    ResultSet rs = null;

                    try{

                        conn =
                        DBConnection.getConnection();

                        ps =
                        conn.prepareStatement(

                        "SELECT * FROM photo_package " +
                        "WHERE PackageStatus='AVAILABLE'"

                        );

                        rs = ps.executeQuery();

                        while(rs.next()){

                    %>

                    <option value="<%= rs.getInt("PackageID") %>">

                        <%= rs.getString("PackageName") %>
                        |
                        RM<%= String.format(
                        "%.2f",
                        rs.getDouble("PackagePrice")) %>
                        |
                        <%= rs.getString("CoverageTime") %>

                    </option>

                    <%
                        }

                    }catch(Exception e){

                        e.printStackTrace();

                    }finally{

                        try{

                            if(rs != null)
                                rs.close();

                            if(ps != null)
                                ps.close();

                            if(conn != null)
                                conn.close();

                        }catch(Exception ex){}
                    }

                    %>

                </select>

            </div>

            <!-- EVENT DATE -->

            <div class="input-box">

                <label>

                    Event Date <span class="required-star">*</span>

                </label>

                <input type="date"
                       name="eventDate"
                       required>

            </div>

            <!-- EVENT TIME -->

            <div class="input-box">

                <label>

                    Event Time <span class="required-star">*</span>

                </label>

                <input type="time"
                       name="eventTime"
                       required>

            </div>

            <!-- EVENT ADDRESS -->

            <div class="input-box full-width">

                <label>

                    Event / Venue Address
                        (Optional for Studio Sessions)

                </label>

                <textarea name="eventAddress"></textarea>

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