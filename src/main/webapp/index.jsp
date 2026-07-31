<%@ page contentType="text/html;charset=UTF-8" import="java.sql.*,util.DBConnection" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>LightLab Studios Production</title>
    <!-- Google Fonts -->
    <link href="https://fonts.googleapis.com/css2?family=Playfair+Display:ital,wght@0,400..900;1,400..900&family=Poppins:wght@300;400;500;600;700&display=swap" rel="stylesheet">
    <!-- Feather Icons -->
    <script src="https://unpkg.com/feather-icons"></script>
    <!-- CSS -->
    <link rel="stylesheet" href="css/style.css?v=25">

    <style>
        /* Cinematic typography override */
        h1, h2, h3, .navbar-logo {
            font-family: 'Playfair Display', serif !important;
        }
        
        /* Hero background Ken Burns zoom animation */
        @keyframes kenBurns {
            0% { transform: scale(1); }
            50% { transform: scale(1.06); }
            100% { transform: scale(1); }
        }
        
        .hero {
            position: relative;
            overflow: hidden;
            background: none !important; /* Override standard hero bg */
        }
        
        .hero-bg {
            position: absolute;
            inset: 0;
            background-image: url("img/hero.jpeg");
            background-repeat: no-repeat;
            background-size: cover;
            background-position: center;
            animation: kenBurns 24s infinite ease-in-out;
            z-index: 0;
        }
        
        .hero::after {
            z-index: 1;
            background: linear-gradient(
                to bottom,
                rgba(1, 1, 3, 0.15) 0%,
                rgba(1, 1, 3, 0.5) 60%,
                rgba(1, 1, 3, 1) 100%
            ) !important;
            height: 100% !important;
        }
        
        .hero .content {
            z-index: 2;
            text-align: right;
            margin-left: auto;
            margin-right: 0;
            padding-right: 7%;
        }
 
        /* Dramatic entrance animation for hero content */
        .hero .content h1 {
            font-size: 5rem;
            font-weight: 700;
            letter-spacing: 1px;
            line-height: 1.1;
            opacity: 0;
            transform: translateY(40px);
            animation: textReveal 1.2s cubic-bezier(0.16, 1, 0.3, 1) forwards;
            animation-delay: 1s;
        }
 
        .hero .content p {
            max-width: 550px;
            font-size: 1.25rem;
            color: #e0e0e0;
            margin-bottom: 2rem;
            font-weight: 300;
            line-height: 1.7;
            opacity: 0;
            transform: translateY(30px);
            animation: textReveal 1.4s cubic-bezier(0.16, 1, 0.3, 1) forwards;
            animation-delay: 1.3s;
        }
        
        .hero .content .cta {
            opacity: 0;
            transform: scale(0.95);
            animation: buttonReveal 1.2s cubic-bezier(0.16, 1, 0.3, 1) forwards;
            animation-delay: 1.6s;
        }
        
        @keyframes textReveal {
            to {
                opacity: 1;
                transform: translateY(0);
            }
        }
        
        @keyframes buttonReveal {
            to {
                opacity: 1;
                transform: scale(1);
            }
        }
        
        /* Staggered Offset Border for About Us Image */
        .about-img-wrapper {
            position: relative;
            display: inline-block;
            width: 100%;
        }
        
        .about-img-wrapper::before {
            content: "";
            position: absolute;
            inset: 15px -15px -15px 15px;
            border: 2px solid var(--primary);
            border-radius: 1rem;
            z-index: -1;
            transition: 0.4s cubic-bezier(0.165, 0.84, 0.44, 1);
        }
        
        .about-img-wrapper:hover::before {
            inset: 0px;
        }

        .about .row .content {
            padding-left: 2rem;
            text-align: left;
            align-items: flex-start;
        }

        .about .row .content h3 {
            font-size: 2.8rem;
            color: white;
            font-weight: 500;
            margin-bottom: 1.5rem;
        }

        .about .row .content h3 span {
            color: var(--primary);
        }

        .about .row .content p {
            text-align: left;
            font-size: 1.1rem;
            line-height: 1.9;
            color: #ccc;
            margin-bottom: 1.5rem;
        }
        
        /* Premium Card hover style modifications */
        .menu-card {
            display: flex;
            flex-direction: column;
            justify-content: space-between;
            height: 520px;
            background-color: rgba(22, 22, 22, 0.65) !important;
        }

        .card-image-wrapper img {
            transition: 0.6s cubic-bezier(0.165, 0.84, 0.44, 1) !important;
        }

        .menu-card:hover .card-image-wrapper img {
            transform: scale(1.05) rotate(0.5deg);
        }

        .select-pkg-btn:hover {
            background-color: var(--primary) !important;
            color: white !important;
            box-shadow: 0 0 15px rgba(180, 126, 73, 0.4);
        }
    </style>
</head>
<body>

<!-- CAMERA SHUTTER ENTRANCE LOADER -->
<div id="shutter-loader" style="
     position: fixed;
     inset: 0;
     z-index: 999999;
     display: flex;
     flex-direction: column;
     transition: transform 1s cubic-bezier(0.85, 0, 0.15, 1), opacity 0.8s ease;
     pointer-events: none;
">
    <!-- Top Blade -->
    <div id="shutter-top" style="
         flex: 1;
         background: #0a0a0c;
         border-bottom: 2px solid var(--primary);
         transition: transform 1.2s cubic-bezier(0.85, 0, 0.15, 1);
         display: flex;
         align-items: flex-end;
         justify-content: center;
    ">
         <!-- Center gold aperture icon ring -->
         <div id="shutter-logo" style="
              width: 120px;
              height: 120px;
              border: 3px solid var(--primary);
              border-radius: 50%;
              transform: translateY(60px);
              background: #0a0a0c;
              display: flex;
              justify-content: center;
              align-items: center;
              box-shadow: 0 0 40px rgba(180, 126, 73, 0.3);
              z-index: 10;
              transition: opacity 0.6s ease, transform 0.8s ease;
         ">
              <i data-feather="camera" style="width: 50px; height: 50px; color: var(--primary); stroke-width: 1.5;"></i>
         </div>
    </div>
    <!-- Bottom Blade -->
    <div id="shutter-bottom" style="
         flex: 1;
         background: #0a0a0c;
         border-top: 2px solid var(--primary);
         transition: transform 1.2s cubic-bezier(0.85, 0, 0.15, 1);
    "></div>
</div>

<!-- ================= NAVBAR ================= -->
<nav class="navbar">
    <a href="#" class="navbar-logo">
        LightLab<span> Production</span>
    </a>

    <div class="navbar-nav">
        <a href="#home">Home</a>
        <a href="#about">About</a>
        <a href="#packages">Packages</a>
    </div>

    <div class="navbar-extra">
        <!-- LOGIN BUTTON -->
        <a href="authentication.jsp?tab=login" class="nav-btn">
            Login
        </a>

        <!-- REGISTER BUTTON -->
        <a href="authentication.jsp?tab=register" class="nav-btn register-btn-nav">
            Register
        </a>

        <!-- MOBILE MENU -->
        <a href="#" id="menu-toggle">
            <i data-feather="menu"></i>
        </a>
    </div>
</nav>

<!-- ================= HERO ================= -->
<section class="hero" id="home">
    <div class="hero-bg"></div>
    <main class="content">
        <h1>
            Documenting the <br>
            <span>Silent Poetry</span> of Time
        </h1>

        <p>
            We capture raw emotion, authentic narratives, and timeless visual legacies through high-end cinematic photography.
        </p>

        <a href="authentication.jsp" class="cta">
            Book Now
        </a>
    </main>
</section>

<!-- ================= ABOUT ================= -->
<section id="about" class="about">
    <h2 style="text-align: center; margin-bottom: 4rem;">
        <span>About</span> Us
    </h2>

    <div class="row" style="max-width: 1200px; margin: auto;">
        <div class="about-img">
            <div class="about-img-wrapper">
                <img src="img/about-us.jpeg" style="width:100%; display:block; border-radius:1rem;">
            </div>
        </div>

        <div class="content">
            <h3>
                Suspended in <span>Light & shadow</span>
            </h3>

            <p>
                We believe that a camera is a medium to suspend fractions of time, capturing the raw chemistry, quiet glances, and pure aesthetic depth of human connection.
            </p>

            <p>
                At LightLab Production, we do not simply document events—we design visual legacies. Specializing in high-end wedding, corporate, editorial, and portrait photography, our focus is to guide you through an immersive creative process that turns temporary moments into timeless, cinematic history.
            </p>
        </div>
    </div>
</section>

<!-- ================= PACKAGES ================= -->
<section id="packages" class="menu">
    <h2 style="text-align: center;">
        <span>Our</span> Packages
    </h2>

    <p style="text-align: center; margin-bottom: 4rem;">
        Select an exclusive photography collection crafted to fit your artistic vision.
    </p>

    <div class="row">
        <%
        Connection conn = null;
        PreparedStatement ps = null;
        ResultSet rs = null;

        try {
            conn = DBConnection.getConnection();
            ps = conn.prepareStatement("SELECT * FROM photo_package WHERE PackageStatus='AVAILABLE'");
            rs = ps.executeQuery();

            while(rs.next()) {
                String pkgName = rs.getString("PackageName");
                double pkgPrice = rs.getDouble("PackagePrice");
                String pkgDesc = rs.getString("PackageDescription");
                String coverage = rs.getString("CoverageTime");
                int pkgId = rs.getInt("PackageID");
                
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
        <div class="menu-card" style="display:flex; flex-direction:column; justify-content:space-between; height: 535px;">
            <div class="card-image-wrapper" style="position:relative; overflow:hidden; width: 100%; height: 295px;">
                <img src="<%= imgName %>" class="menu-card-img" style="width:100%; height:100%; object-fit:cover;">
                <div style="position:absolute; inset:0; background:linear-gradient(to bottom, transparent, rgba(1,1,3,0.9));"></div>
                <span style="position:absolute; top:15px; right:15px; background:rgba(180,126,73,0.85); color:white; padding:5px 14px; border-radius:50px; font-size:0.75rem; font-weight:700; letter-spacing:1.5px; text-transform:uppercase;"><%= coverage %></span>
            </div>
            
            <div class="card-info" style="padding:18px 22px; flex-grow:1; display:flex; flex-direction:column; justify-content:space-between; text-align:left;">
                <div>
                    <h3 style="font-family:'Playfair Display', serif !important; font-size:1.8rem; color:#fff; margin-bottom:8px; font-weight:600;"><%= pkgName %></h3>
                    <p style="color:#e8c49a; font-size:1.45rem; font-weight:700; margin-bottom:12px; font-family:'Poppins', sans-serif !important;">RM <%= String.format("%,.2f", pkgPrice) %></p>
                    <p style="color:#b3b3b3; font-size:0.92rem; line-height:1.6; min-height:60px; margin-bottom:10px; font-weight:300; overflow:hidden; display:-webkit-box; -webkit-line-clamp:2; -webkit-box-orient:vertical;"><%= pkgDesc %></p>
                </div>
                
                <a href="authentication.jsp?packageId=<%= pkgId %>" class="select-pkg-btn" style="display:block; text-align:center; padding:11px; border-radius:50px; border:1px solid rgba(180,126,73,0.5); background:transparent; color:white; transition:0.3s ease; font-size:0.85rem; font-weight:600; text-transform:uppercase; letter-spacing:1px; text-decoration:none;">
                    Select Package
                </a>
            </div>
        </div>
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
    </div>
</section>

<!-- ================= FOOTER ================= -->
<footer style="background-color: #0c0c0e; border-top: 1px solid #1a1a1a; padding: 3rem 2rem;">
    <div class="credit">
        <p style="color: #666; font-size: 0.95rem; font-weight: 300;">
            © 2026 LightLab Production | photography visual narratives & booking systems
        </p>
    </div>
</footer>

<!-- Feather Icons -->
<script>
    feather.replace();

    // Cinematic DSLR shutter entrance animation trigger
    window.addEventListener('DOMContentLoaded', function() {
        setTimeout(function() {
            var loader = document.getElementById("shutter-loader");
            var topBlade = document.getElementById("shutter-top");
            var bottomBlade = document.getElementById("shutter-bottom");
            var logo = document.getElementById("shutter-logo");
            
            if (logo) {
                logo.style.opacity = "0";
                logo.style.transform = "translateY(60px) scale(0.8)";
            }
            
            setTimeout(function() {
                if (topBlade) topBlade.style.transform = "translateY(-100%)";
                if (bottomBlade) bottomBlade.style.transform = "translateY(100%)";
                
                setTimeout(function() {
                    if (loader) loader.remove();
                }, 1200);
            }, 300);
        }, 400);
    });
</script>

<!-- JS -->
<script src="js/script.js?v=26"></script>

</body>
</html>