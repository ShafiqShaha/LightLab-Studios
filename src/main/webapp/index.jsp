<%@ page contentType="text/html;charset=UTF-8" %>
<!DOCTYPE html>
<html lang="en">

<head>

    <meta charset="UTF-8">

    <meta name="viewport"
          content="width=device-width, initial-scale=1.0">

    <title>LightLab Studios Production</title>

    <!-- Google Fonts -->

    <link href="https://fonts.googleapis.com/css2?family=Poppins&display=swap"
          rel="stylesheet">

    <!-- Feather Icons -->

    <script src="https://unpkg.com/feather-icons"></script>

    <!-- CSS -->

    <link rel="stylesheet"
          href="css/style.css?v=8">

</head>

<body>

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

        <a href="authentication.jsp"
           class="nav-btn">

            Login

        </a>

        <!-- REGISTER BUTTON -->

        <a href="authentication.jsp"
           class="nav-btn register-btn-nav">

            Register

        </a>


        <!-- MOBILE MENU -->

        <a href="#"
           id="menu-toggle">

            <i data-feather="menu"></i>

        </a>

    </div>

</nav>

<!-- ================= HERO ================= -->

<section class="hero" id="home">

    <main class="content">

        <h1>

            Capture Your <br>

            <span>Perfect Moments</span>

        </h1>

        <p>

            Professional photography services
            for weddings, events, and personal shoots.

        </p>

        <a href="authentication.jsp"
           class="cta">

            Book Now

        </a>

    </main>

</section>

<!-- ================= ABOUT ================= -->

<section id="about"
         class="about">

    <h2>

        <span>About</span> Us

    </h2>

    <div class="row">

        <div class="about-img">

            <img src="img/about-us.jpeg">

        </div>

        <div class="content">

            <h3>

                Why choose

                <span>LightLab</span> Production?

            </h3>

            <p>

                LightLab Production delivers
                high-quality photography with
                professional editing and
                creative direction.

            </p>

            <p>

                We specialize in capturing
                unforgettable moments for
                weddings, events, and portraits.

            </p>

        </div>

    </div>

</section>

<!-- ================= PACKAGES ================= -->

<section id="packages"
         class="menu">

    <h2>

        <span>Our</span> Packages

    </h2>

    <p>

        Select a photography package
        that suits your needs.

    </p>

    <div class="row">

        <!-- PACKAGE 1 -->

        <div class="menu-card">

            <img src="img/weddingpic.jpg"
                 class="menu-card-img">

            <h3>Wedding Shots</h3>

            <p>RM 3000</p>

        </div>

        <!-- PACKAGE 2 -->

        <div class="menu-card">

            <img src="img/eventcover.jpg"
                 class="menu-card-img">

            <h3>Event Coverage</h3>

            <p>RM 2500</p>

        </div>

        <!-- PACKAGE 3 -->

        <div class="menu-card">

            <img src="img/tunang.jpg"
                 class="menu-card-img">

            <h3>Engagement</h3>

            <p>RM 2000</p>

        </div>

        <!-- PACKAGE 4 -->

        <div class="menu-card">

            <img src="img/studiophoto.jpg"
                 class="menu-card-img">

            <h3>Studio Photography Session</h3>

            <p>RM 1500</p>

        </div>

        <!-- PACKAGE 5 -->

        <div class="menu-card">

            <img src="img/potrait.jpg"
                 class="menu-card-img">

            <h3>Portrait Shots</h3>

            <p>RM 1000</p>

        </div>

    </div>

</section>

<!-- ================= FOOTER ================= -->

<footer>

    <div class="credit">

        <p>

            © 2026 LightLab Production |
            Photography Booking System

        </p>

    </div>

</footer>

<!-- Feather Icons -->

<script>

    feather.replace();

</script>

<!-- JS -->

<script src="js/script.js"></script>

</body>
</html>