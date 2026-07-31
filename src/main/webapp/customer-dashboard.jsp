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

    String custEmail = "";
    String custPhone = "";
    String custFullName = "";
    Connection connCust = null;
    PreparedStatement psCust = null;
    ResultSet rsCust = null;
    try {
        connCust = DBConnection.getConnection();
        psCust = connCust.prepareStatement("SELECT FirstName, LastName, Email, PhoneNumber FROM USERS WHERE UserID=?");
        psCust.setInt(1, userID);
        rsCust = psCust.executeQuery();
        if (rsCust.next()) {
            custFullName = (rsCust.getString("FirstName") != null ? rsCust.getString("FirstName") : "") + " " + 
                           (rsCust.getString("LastName") != null ? rsCust.getString("LastName") : "");
            custEmail = rsCust.getString("Email") != null ? rsCust.getString("Email") : "";
            custPhone = rsCust.getString("PhoneNumber") != null ? rsCust.getString("PhoneNumber") : "";
        }
    } catch(Exception e) {
        e.printStackTrace();
    } finally {
        if (rsCust != null) try { rsCust.close(); } catch(Exception e) {}
        if (psCust != null) try { psCust.close(); } catch(Exception e) {}
        if (connCust != null) try { connCust.close(); } catch(Exception e) {}
    }
%>

<!DOCTYPE html>
<html lang="en">

<head>

    <meta charset="UTF-8">

    <meta name="viewport"
          content="width=device-width, initial-scale=1.0">

    <title>Customer Dashboard</title>

    <!-- GOOGLE FONTS -->
    <link href="https://fonts.googleapis.com/css2?family=Playfair+Display:ital,wght@0,400..900;1,400..900&family=Poppins:wght@300;400;500;600;700&display=swap" rel="stylesheet">

    <!-- FEATHER ICONS -->
    <script src="https://unpkg.com/feather-icons"></script>

    <!-- CSS -->
    <link rel="stylesheet" href="css/style.css?v=30">

    <style>
        @media (max-width: 768px) {
            .booking-modal-img {
                display: none !important;
            }
        }
    </style>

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

        <a href="#packages">
            Packages
        </a>

        <a href="javascript:void(0)" onclick="openBookingModal()">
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

        <a href="javascript:void(0)" onclick="openBookingModal()" class="cta">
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

    <p class="portfolio-subtitle" style="font-size: 1.15rem; font-weight: 300; max-width: 650px; margin: 15px auto 50px; line-height: 1.8; color: #b3b3b3;">
        Step into our curated collection of memories. A visual archive detailing raw romance, candid human connection, and artistic geometry suspended in light.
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

                Elegant and cinematic wedding moments captured beautifully for your special day. From intimate glances to grand celebrations, we frame every raw emotion and timeless memory with creative precision. Our team uses advanced lighting and artistic composition to ensure your love story is told through breathtaking, high-end visual artistry that you will cherish forever. Every frame is treated as a masterpiece, capturing the breath, the tears, and the joy of your union.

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

                Corporate events, gala dinners, celebrations, and professional event storytelling. We deliver dynamic, high-quality event coverage that documents the atmosphere, key moments, and authentic interactions of your gathering. Our photography provides a rich archive of media perfect for public relations, marketing campaigns, and corporate legacies, highlighting the scale, energy, and significance of your milestones with professional poise.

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

                Romantic and memorable engagement shoots designed with custom creative direction. We help you choose the perfect locations, lighting, and concepts that match your unique partnership, creating intimate, narrative-driven portraits that serve as a beautiful precursor to your upcoming wedding journey. Let us design a cinematic prequel to your wedding day, detailing the quiet laughter and sweet anticipation in a series of breathtaking candid frames.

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

                Professional studio portraits with premium lighting configurations, backdrops, and advanced post-production editing. Ideal for corporate headshots, conceptual branding, fashion editorials, and fine-art personal portraits that capture your distinct personality with absolute clarity and style. We control every beam of light to sculpt and highlight your best features, delivering magazine-grade photographs that project confidence and sophistication.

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

                Creative portrait sessions designed to capture personality, confidence, and timeless memories with professional editing. Whether outdoors in natural light or utilizing unique urban backdrops, we build a comfortable atmosphere to showcase the real you in a collection of clean, high-impact portraits. We focus on natural expressions and genuine moments, framing you in environments that tell your story with depth, warmth, and artistic truth.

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

    <p class="portfolio-subtitle" style="font-size: 1.15rem; font-weight: 300; max-width: 650px; margin: 15px auto 50px; line-height: 1.8; color: #b3b3b3;">
        Crafted bundles of time, vision, and light. Explore our detailed options tailored to capture your legacy with maximum poise.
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

        <div class="menu-card" style="display:flex; flex-direction:column; justify-content:space-between; height: 535px; text-align:left; background-color: rgba(22, 22, 22, 0.65); border: 1px solid rgba(180,126,73,0.25); border-radius: 1rem; overflow:hidden; box-shadow: 0 10px 30px rgba(0,0,0,0.45); transition: 0.3s ease; width: 320px;">
            
            <%
                String pkgName = packageRs.getString("PackageName");
                double pkgPrice = packageRs.getDouble("PackagePrice");
                String pkgDesc = packageRs.getString("PackageDescription");
                String coverage = packageRs.getString("CoverageTime");
                int pkgId = packageRs.getInt("PackageID");
                
                String imgName = "img/studiophoto.jpg"; // default fallback
                String lowerName = pkgName.toLowerCase();
                if (lowerName.contains("wedding")) {
                    imgName = "img/weddingpic.jpg";
                } else if (lowerName.contains("event")) {
                    imgName = "img/eventcover.jpg";
                } else if (lowerName.contains("engagement") || lowerName.contains("tunang")) {
                    imgName = "img/tunang.jpg";
                } else if (lowerName.contains("studio")) {
                    imgName = "img/studiophoto.jpg";
                } else if (lowerName.contains("portrait") || lowerName.contains("potrait")) {
                    imgName = "img/potrait.jpg";
                }
            %>

            <div class="card-image-wrapper" style="position:relative; overflow:hidden; width: 100%; height: 295px;">
                <img src="<%= imgName %>" class="menu-card-img" style="width:100%; height:100%; object-fit:cover; transition: 0.5s ease;">
                <div style="position:absolute; inset:0; background:linear-gradient(to bottom, transparent, rgba(1,1,3,0.9));"></div>
                <span style="position:absolute; top:15px; right:15px; background:rgba(180,126,73,0.85); color:white; padding:5px 14px; border-radius:50px; font-size:0.72rem; font-weight:700; letter-spacing:1.5px; text-transform:uppercase;"><%= coverage %></span>
            </div>
            
            <div class="card-info" style="padding:18px 22px; flex-grow:1; display:flex; flex-direction:column; justify-content:space-between;">
                <div>
                    <h3 style="font-family:'Playfair Display', serif !important; font-size:1.7rem; color:#fff; margin-bottom:8px; font-weight:600;"><%= pkgName %></h3>
                    <p style="color:#e8c49a; font-size:1.4rem; font-weight:700; margin-bottom:12px; font-family:'Poppins', sans-serif !important;">RM <%= String.format("%,.2f", pkgPrice) %></p>
                    <p style="color:#b3b3b3; font-size:0.9rem; line-height:1.6; min-height:60px; margin-bottom:10px; font-weight:300; overflow:hidden; display:-webkit-box; -webkit-line-clamp:2; -webkit-box-orient:vertical;"><%= pkgDesc %></p>
                </div>
                
                <button onclick="selectPackageAndOpenModal(<%= pkgId %>)" class="select-pkg-btn" style="width:100%; display:block; text-align:center; padding:11px; border-radius:50px; border:1px solid rgba(180,126,73,0.5); background:transparent; color:white; transition:0.3s ease; font-size:0.85rem; font-weight:600; text-transform:uppercase; letter-spacing:1px; cursor:pointer;">
                    Select & Book
                </button>
            </div>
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
     CINEMATIC BOOKING MODAL
======================================== -->
<div id="bookingModal" style="
     display:none;
     position:fixed;
     inset:0;
     background:rgba(0,0,0,0.85);
     z-index:9990;
     justify-content:center;
     align-items:center;
     backdrop-filter:blur(10px);
">
    <div style="
         background:rgba(18,18,18,0.98);
         border:1px solid rgba(180,126,73,0.3);
         border-radius:24px;
         display:flex;
         width:1200px;
         max-width:95%;
         height:760px;
         max-height:94vh;
         box-shadow: 0 0 50px rgba(0,0,0,0.8), 0 0 20px rgba(180,126,73,0.15);
         position:relative;
         overflow:hidden;
    ">
        <!-- Close Button -->
        <button onclick="closeBookingModal()" style="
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
        " onmouseover="this.style.borderColor='var(--primary)'" onmouseout="this.style.borderColor='rgba(255,255,255,0.1)'">
            <i data-feather="x" style="width:20px; height:20px;"></i>
        </button>

        <!-- Left Side: Cinematic Image -->
        <div class="booking-modal-img" style="
             flex:1;
             background-image:url('img/make-booking.jpg');
             background-size:cover;
             background-position:center;
             position:relative;
             display:block;
        ">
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
            ">
                <h3 style="font-family:'Playfair Display', serif; font-size:2.4rem; color:white; font-style:italic; line-height:1.2; margin-bottom:10px;">
                    Frame the <br><span>Perfect Light</span>
                </h3>
                <p style="color:#bbb; font-size:0.95rem; line-height:1.6; max-width:280px; font-weight:300;">
                    Reserve your session and let us write your next visual chapter.
                </p>
            </div>
        </div>

        <!-- Right Side: Booking Form -->
        <div style="
             flex:1.2;
             padding:50px 60px;
             overflow-y:auto;
             display:flex;
             flex-direction:column;
             justify-content:center;
        ">
            <h2 style="font-family:'Playfair Display', serif; font-size:2.2rem; color:white; margin-bottom:5px; text-align:left;">
                Make a <span>Booking</span>
            </h2>
            <p style="color:#888; font-size:0.9rem; margin-bottom:25px; text-align:left;">
                Select your package and enter session details. Fields marked with <span style="color:var(--primary); font-weight:bold;">*</span> must be filled in by the user.
            </p>

            <form id="bookingModalForm" action="BookingServlet" method="post" style="display:grid; grid-template-columns:1fr; gap:1.2rem; text-align:left;">
                <!-- Contact Name -->
                <div class="input-box" style="margin:0;">
                    <label style="display:block; color:#aaa; font-size:0.85rem; margin-bottom:6px; font-weight:500;">
                        Contact Name <span class="required-star">*</span>
                    </label>
                    <input type="text" name="contactName" value="<%= custFullName %>" pattern="[A-Za-z\s'-]+" title="Letters only" required style="width:100%; padding:11px 15px; border-radius:8px; border:1px solid rgba(255,255,255,0.1); background:rgba(0,0,0,0.3); color:white; outline:none; transition:0.3s;" onfocus="this.style.borderColor='var(--primary)'" onblur="this.style.borderColor='rgba(255,255,255,0.1)'">
                </div>

                <!-- Phone & Email Row -->
                <div style="display:grid; grid-template-columns:1fr 1fr; gap:1rem;">
                    <div class="input-box" style="margin:0;">
                        <label style="display:block; color:#aaa; font-size:0.85rem; margin-bottom:6px; font-weight:500;">
                            Phone Number <span class="required-star">*</span>
                        </label>
                        <input type="text" name="contactPhone" value="<%= custPhone %>" required style="width:100%; padding:11px 15px; border-radius:8px; border:1px solid rgba(255,255,255,0.1); background:rgba(0,0,0,0.3); color:white; outline:none; transition:0.3s;" onfocus="this.style.borderColor='var(--primary)'" onblur="this.style.borderColor='rgba(255,255,255,0.1)'">
                    </div>
                    <div class="input-box" style="margin:0;">
                        <label style="display:block; color:#aaa; font-size:0.85rem; margin-bottom:6px; font-weight:500;">
                            Email Address <span class="required-star">*</span>
                        </label>
                        <input type="email" name="contactEmail" value="<%= custEmail %>" required style="width:100%; padding:11px 15px; border-radius:8px; border:1px solid rgba(255,255,255,0.1); background:rgba(0,0,0,0.3); color:white; outline:none; transition:0.3s;" onfocus="this.style.borderColor='var(--primary)'" onblur="this.style.borderColor='rgba(255,255,255,0.1)'">
                    </div>
                </div>

                <!-- Package Dropdown -->
                <div class="input-box" style="margin:0;">
                    <label style="display:block; color:#aaa; font-size:0.85rem; margin-bottom:6px; font-weight:500;">
                        Select Package <span class="required-star">*</span>
                    </label>
                    <select name="packageID" required style="width:100%; padding:11px 15px; border-radius:8px; border:1px solid rgba(255,255,255,0.1); background:rgba(0,0,0,0.9); color:white; outline:none; transition:0.3s;" onfocus="this.style.borderColor='var(--primary)'" onblur="this.style.borderColor='rgba(255,255,255,0.1)'">
                        <option value="">Choose Package</option>
                        <%
                        Connection conn = null;
                        PreparedStatement ps = null;
                        ResultSet rs = null;

                        try {
                            conn = DBConnection.getConnection();
                            ps = conn.prepareStatement("SELECT * FROM photo_package WHERE PackageStatus='AVAILABLE'");
                            rs = ps.executeQuery();
                            
                            String selectedPackageIdStr = request.getParameter("packageId");
                            int selectedPackageId = -1;
                            if (selectedPackageIdStr != null) {
                                try {
                                    selectedPackageId = Integer.parseInt(selectedPackageIdStr);
                                } catch (NumberFormatException e) {}
                            }

                            while(rs.next()){
                                int currentPkgId = rs.getInt("PackageID");
                                boolean isSelected = (currentPkgId == selectedPackageId);
                        %>
                        <option value="<%= currentPkgId %>" <%= isSelected ? "selected" : "" %>>
                            <%= rs.getString("PackageName") %> | RM <%= String.format("%,.2f", rs.getDouble("PackagePrice")) %> | <%= rs.getString("CoverageTime") %>
                        </option>
                        <%
                            }
                        } catch(Exception e) {
                            e.printStackTrace();
                        } finally {
                            try { if (rs != null) rs.close(); } catch(Exception e) {}
                            try { if (ps != null) ps.close(); } catch(Exception e) {}
                            try { if (conn != null) conn.close(); } catch(Exception e) {}
                        }
                        %>
                    </select>
                </div>

                <!-- Date & Time Row -->
                <div style="display:grid; grid-template-columns:1fr 1fr; gap:1rem;">
                    <div class="input-box" style="margin:0;">
                        <label style="display:block; color:#aaa; font-size:0.85rem; margin-bottom:6px; font-weight:500;">
                            Event Date <span class="required-star">*</span>
                        </label>
                        <input type="date" id="eventDateInput" name="eventDate" required style="width:100%; padding:11px 15px; border-radius:8px; border:1px solid rgba(255,255,255,0.1); background:rgba(0,0,0,0.3); color:white; outline:none; transition:0.3s;" onfocus="this.style.borderColor='var(--primary)'" onblur="this.style.borderColor='rgba(255,255,255,0.1)'">
                    </div>
                    <div class="input-box" style="margin:0;">
                        <label style="display:block; color:#aaa; font-size:0.85rem; margin-bottom:6px; font-weight:500;">
                            Event Time <span class="required-star">*</span>
                        </label>
                        <input type="time" name="eventTime" required style="width:100%; padding:11px 15px; border-radius:8px; border:1px solid rgba(255,255,255,0.1); background:rgba(0,0,0,0.3); color:white; outline:none; transition:0.3s;" onfocus="this.style.borderColor='var(--primary)'" onblur="this.style.borderColor='rgba(255,255,255,0.1)'">
                    </div>
                </div>

                <!-- Address (Required) -->
                <div class="input-box" style="margin:0;">
                    <label style="display:block; color:#aaa; font-size:0.85rem; margin-bottom:6px; font-weight:500;">
                        Event / Venue Address <span class="required-star">*</span>
                    </label>
                    <textarea name="eventAddress" required style="width:100%; height:60px; padding:11px 15px; border-radius:8px; border:1px solid rgba(255,255,255,0.1); background:rgba(0,0,0,0.3); color:white; outline:none; resize:none; transition:0.3s;" onfocus="this.style.borderColor='var(--primary)'" onblur="this.style.borderColor='rgba(255,255,255,0.1)'"></textarea>
                </div>

                <!-- Additional Details -->
                <div class="input-box" style="margin:0;">
                    <label style="display:block; color:#aaa; font-size:0.85rem; margin-bottom:6px; font-weight:500;">
                        Additional Details <span style="font-size:0.75rem; color:#666;">(Optional for Studio)</span>
                    </label>
                    <textarea name="additionalDetails" style="width:100%; height:60px; padding:11px 15px; border-radius:8px; border:1px solid rgba(255,255,255,0.1); background:rgba(0,0,0,0.3); color:white; outline:none; resize:none; transition:0.3s;" onfocus="this.style.borderColor='var(--primary)'" onblur="this.style.borderColor='rgba(255,255,255,0.1)'"></textarea>
                </div>

                <!-- Submit Button -->
                <button type="submit" style="margin-top:10px; width:100%; padding:14px; border-radius:50px; border:none; background:linear-gradient(135deg, #c69b63, #8d6238); color:white; font-weight:600; font-size:0.95rem; text-transform:uppercase; letter-spacing:1.5px; cursor:pointer; transition:0.3s;" onmouseover="this.style.transform='translateY(-2px)'" onmouseout="this.style.transform='translateY(0)'">
                    Confirm Booking
                </button>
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
            Customer Dashboard

        </p>

    </div>

</footer>

<!-- ========================================
     CINEMATIC BOOKING SUCCESS MODAL
======================================== -->
<div id="bookingSuccessModal" style="
     display:none;
     position:fixed;
     inset:0;
     background:rgba(0,0,0,0.85);
     z-index:9999;
     justify-content:center;
     align-items:center;
     backdrop-filter:blur(10px);
">
    <!-- Success Popup -->
    <div class="payment-popup" style="
         background:rgba(18,18,18,.95);
         border:1px solid rgba(180,126,73,.35);
         padding:50px;
         border-radius:24px;
         text-align:center;
         width:520px;
         max-width:90%;
         box-shadow: 0 0 50px rgba(0,0,0,.65), 0 0 20px rgba(180,126,73,.18);
         position: relative;
    ">
        <div class="success-circle" style="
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
            <i data-feather="check" style="width:55px; height:55px; color:white; stroke-width:3;"></i>
        </div>

        <h1 style="margin-top:30px; font-size:2.5rem; color:white; letter-spacing:2px; text-transform:uppercase;">
            Booking <span>Successful</span>
        </h1>

        <p style="color:#d3d3d3; line-height:1.9; margin-top:18px;">
            Thank you, <span><%= firstName %></span>
        </p>

        <p class="payment-description" style="color:#bfbfbf; line-height:1.9; margin-top:10px;">
            Your booking request has been submitted successfully.
            <br>
            Please proceed to Booking History to complete your payment.
        </p>

        <div class="popup-line" style="width:70%; height:1px; margin:35px auto; background: linear-gradient(to right, transparent, rgba(180,126,73,.7), transparent);"></div>

        <p class="booking-status" style="color:#888; letter-spacing:2px; font-size:.85rem; text-transform:uppercase;">
            Booking Status
        </p>

        <span class="status-badge" style="display:inline-block; margin-top:18px; padding:12px 32px; border-radius:50px; background:rgba(180,126,73,.15); border:1px solid var(--primary); color:var(--primary); font-weight:700; letter-spacing:2px;">
            PENDING PAYMENT
        </span>

        <br><br>

        <div style="display:flex; gap:1rem; justify-content:center; margin-top: 20px;">
            <a href="customer-booking-history.jsp" class="btn-success" style="padding:14px 28px; border-radius:50px; text-decoration:none; font-weight:600; font-size: 0.95rem;">
                Go to Booking History
            </a>
            <button onclick="location.reload()" class="btn-success" style="background:#2a2a2a; border: 1px solid #444; color:white; padding:14px 28px; border-radius:50px; cursor:pointer; font-weight:600; font-size: 0.95rem;">
                OK
            </button>
        </div>
    </div>
</div>

<!-- ========================================
     CINEMATIC BOOKING FAILURE MODAL
======================================== -->
<div id="bookingFailureModal" style="
     display:none;
     position:fixed;
     inset:0;
     background:rgba(0,0,0,0.85);
     z-index:9999;
     justify-content:center;
     align-items:center;
     backdrop-filter:blur(10px);
">
    <!-- Failure Popup -->
    <div class="payment-popup" style="
         background:rgba(18,18,18,.95);
         border:1px solid rgba(192, 57, 43, 0.35);
         padding:50px;
         border-radius:24px;
         text-align:center;
         width:520px;
         max-width:90%;
         box-shadow: 0 0 50px rgba(0,0,0,.65), 0 0 20px rgba(192, 57, 43, 0.18);
         position: relative;
    ">
        <div class="failure-circle" style="
             width:105px;
             height:105px;
             margin:auto;
             border-radius:50%;
             display:flex;
             justify-content:center;
             align-items:center;
             background:linear-gradient(135deg, #e74c3c, #c0392b);
             box-shadow: 0 0 35px rgba(192, 57, 43, 0.45);
        ">
            <i data-feather="x" style="width:55px; height:55px; color:white; stroke-width:3;"></i>
        </div>

        <h1 style="margin-top:30px; font-size:2.5rem; color:white; letter-spacing:2px; text-transform:uppercase;">
            Booking <span>Failed</span>
        </h1>

        <p id="bookingFailureMessage" style="color:#d3d3d3; line-height:1.9; margin-top:18px;">
            Your booking request could not be processed.
        </p>

        <div class="popup-line" style="width:70%; height:1px; margin:35px auto; background: linear-gradient(to right, transparent, rgba(192, 57, 43, 0.7), transparent);"></div>

        <button onclick="document.getElementById('bookingFailureModal').style.display='none'" class="btn-success" style="border:none; cursor:pointer; font-size:1rem; background: #e74c3c;">
            Try Again
        </button>
    </div>
</div>

<!-- Load Feather Icons script in case it wasn't already in head -->
<script src="https://unpkg.com/feather-icons"></script>
<script>
    feather.replace();

    // Ensure the Event Date field can't be set to today or any past date.
    // Booking must be made at least 1 day before the event date.
    function enforceMinEventDate() {
        const dateInput = document.getElementById("eventDateInput");
        if (!dateInput) return;

        const tomorrow = new Date();
        tomorrow.setDate(tomorrow.getDate() + 1);

        const yyyy = tomorrow.getFullYear();
        const mm = String(tomorrow.getMonth() + 1).padStart(2, "0");
        const dd = String(tomorrow.getDate()).padStart(2, "0");
        const minDate = yyyy + "-" + mm + "-" + dd;

        dateInput.min = minDate;

        // If a previously selected date is now invalid (e.g. user left the
        // tab open overnight), clear it so they must pick a valid date.
        if (dateInput.value && dateInput.value < minDate) {
            dateInput.value = "";
        }
    }

    // Modal control functions
    function openBookingModal() {
        document.getElementById("bookingModal").style.display = "flex";
        enforceMinEventDate();
        if (window.feather) {
            window.feather.replace();
        }
    }

    function closeBookingModal() {
        document.getElementById("bookingModal").style.display = "none";
    }

    function selectPackageAndOpenModal(pkgId) {
        const select = document.querySelector('#bookingModalForm select[name="packageID"]');
        if (select) {
            select.value = pkgId;
        }
        openBookingModal();
    }

    document.addEventListener("DOMContentLoaded", function() {
        // Set the minimum selectable event date (1 day ahead of today)
        enforceMinEventDate();

        // Auto open if packageId or hash is booking
        const urlParams = new URLSearchParams(window.location.search);
        if (urlParams.has("packageId") || window.location.hash === "#booking") {
            openBookingModal();
        }

        // Intercept booking form submits
        const bookingForm = document.getElementById("bookingModalForm");
        if (bookingForm) {
            bookingForm.addEventListener("submit", function(e) {
                e.preventDefault();
                
                const formData = new FormData(bookingForm);
                formData.append("ajax", "true");
                
                const params = new URLSearchParams();
                for (const pair of formData) {
                    params.append(pair[0], pair[1]);
                }
                
                // Show processing status
                const submitBtn = bookingForm.querySelector("button[type='submit']");
                const originalText = submitBtn.innerText;
                submitBtn.innerText = "Submitting Booking...";
                submitBtn.disabled = true;

                fetch("BookingServlet", {
                    method: "POST",
                    headers: {
                        "Content-Type": "application/x-www-form-urlencoded"
                    },
                    body: params.toString()
                })
                .then(response => response.text())
                .then(data => {
                    if (data.trim() === "success") {
                        // Close booking modal
                        closeBookingModal();
                        
                        // Show modal success
                        const modal = document.getElementById("bookingSuccessModal");
                        modal.style.display = "flex";
                        // Re-run feather replacement for checkmark icon inside modal
                        if (window.feather) {
                            window.feather.replace();
                        }
                    } else {
                        const failModal = document.getElementById("bookingFailureModal");
                        document.getElementById("bookingFailureMessage").innerText = "Booking failed: " + (data.trim() || "Please check inputs.");
                        failModal.style.display = "flex";
                        if (window.feather) window.feather.replace();
                        submitBtn.innerText = originalText;
                        submitBtn.disabled = false;
                    }
                })
                .catch(err => {
                    console.error(err);
                    const failModal = document.getElementById("bookingFailureModal");
                    document.getElementById("bookingFailureMessage").innerText = "An error occurred while submitting your booking.";
                    failModal.style.display = "flex";
                    if (window.feather) window.feather.replace();
                    submitBtn.innerText = originalText;
                    submitBtn.disabled = false;
                });
            });
        }

        // Scroll Spy and Modal active link highlights
        const portfolioSection = document.getElementById("portfolio");
        const packagesSection = document.getElementById("packages");
        const portfolioLink = document.querySelector('.navbar-nav a[href="#portfolio"]');
        const packagesLink = document.querySelector('.navbar-nav a[href="#packages"]');
        const bookingLink = document.querySelector('.navbar-nav a[onclick*="openBookingModal"]');
        const navbarLinks = document.querySelectorAll('.navbar-nav a');

        const sections = [portfolioSection, packagesSection].filter(Boolean);

        function checkScroll() {
            let currentSectionId = "";
            const scrollPosition = window.scrollY || document.documentElement.scrollTop;

            sections.forEach(section => {
                const sectionTop = section.offsetTop - 220; // offset buffer
                const sectionHeight = section.offsetHeight;
                if (scrollPosition >= sectionTop && scrollPosition < sectionTop + sectionHeight) {
                    currentSectionId = section.getAttribute("id");
                }
            });

            navbarLinks.forEach(link => {
                const href = link.getAttribute("href");
                const cleanHref = href ? href.replace("customer-dashboard.jsp", "") : "";
                if (cleanHref === "#" + currentSectionId && currentSectionId !== "") {
                    link.classList.add('active');
                } else if (link !== bookingLink) {
                    link.classList.remove('active');
                }
            });
        }

        window.addEventListener("scroll", checkScroll);
        checkScroll(); // run once on page load

        // Wrap modal open/close functions to update navbar links
        const originalOpenBookingModal = window.openBookingModal;
        window.openBookingModal = function() {
            if (originalOpenBookingModal) originalOpenBookingModal();
            navbarLinks.forEach(link => link.classList.remove('active'));
            if (bookingLink) bookingLink.classList.add('active');
        };

        const originalCloseBookingModal = window.closeBookingModal;
        window.closeBookingModal = function() {
            if (originalCloseBookingModal) originalCloseBookingModal();
            if (bookingLink) bookingLink.classList.remove('active');
            checkScroll(); // fallback to scroll spy
        };
    });
</script>

</body>
</html>