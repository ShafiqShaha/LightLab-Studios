<%@ page contentType="text/html;charset=UTF-8" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>LightLab Studios Production</title>

    <!-- Fonts -->
    <link href="https://fonts.googleapis.com/css2?family=Poppins&display=swap" rel="stylesheet">

    <!-- Icons -->
    <script src="https://unpkg.com/feather-icons"></script>

    <!-- CSS -->
    <link rel="stylesheet" href="css/style.css?v=5">
</head>

<body>

<!-- 🔹 NAVBAR -->
<nav class="navbar">
    <a href="#" class="navbar-logo">LightLab<span> Production</span></a>

    <div class="navbar-nav">
        <a href="#home">Home</a>
        <a href="#about">About</a>
        <a href="#packages">Packages</a>
        <a href="#booking">Booking</a>
    </div>

    <div class="navbar-extra">
        <a href="#" id="menu-toggle"><i data-feather="menu"></i></a>
    </div>
</nav>

<!-- 🔹 HERO -->
<section class="hero" id="home">
    <main class="content">
        <h1>Capture Your <br><span>Perfect Moments</span></h1>
        <p>Professional photography services for weddings, events, and personal shoots.</p>
        <a href="#booking" class="cta">Book Now</a>
    </main>
</section>

<!-- 🔹 ABOUT -->
<section id="about" class="about">
    <h2><span>About</span> Us</h2>

    <div class="row">
        <div class="about-img">
            <img src="img/about-us.jpeg">
        </div>
        <div class="content">
            <h3>Why choose <span>LightLab</span> Production?</h3>
            <p>
                LightLab Production delivers high-quality photography with professional editing and creative direction.
            </p>
            <p>
                We specialize in capturing unforgettable moments for weddings, events, and portraits.
            </p>
        </div>
    </div>
</section>

<!-- 🔹 PACKAGES -->
<section id="packages" class="menu">
    <h2><span>Our</span> Packages</h2>

    <p>Select a photography package that suits your needs.</p>

    <div class="row">

        <div class="menu-card">
            <img src="img/weddingpic.jpg" class="menu-card-img">
            <h3>Wedding Shots</h3>
            <p>RM 3000</p>
        </div>

        <div class="menu-card">
            <img src="img/eventcover.jpg" class="menu-card-img">
            <h3>Event Coverage</h3>
            <p>RM 2500</p>
        </div>

        <div class="menu-card">
            <img src="img/tunang.jpg" class="menu-card-img">
            <h3>Engagement</h3>
            <p>RM 2000</p>
        </div>

        <div class="menu-card">
            <img src="img/studiophoto.jpg" class="menu-card-img">
            <h3>Studio Photography Session</h3>
            <p>RM 1500</p>
        </div>

        <div class="menu-card">
            <img src="img/potrait.jpg" class="menu-card-img">
            <h3>Potrait shots</h3>
            <p>RM 1000</p>
        </div>

    </div>
</section>

<!-- 🔹 BOOKING FORM -->
<section id="booking" class="contact">
    <h2><span>Book</span> a Session</h2>

    <div class="row">

        <form action="BookingServlet" method="post">

            <div class="input-group">
                <input type="text" name="CustName" placeholder="Customer Name" required>
            </div>

            <div class="input-group">
                <input type="text" name="CustPhone" placeholder="Phone Number" required>
            </div>

            <div class="input-group">
                <input type="text" name="EventAddr" placeholder="Event Address" required>
            </div>

            <div class="input-group">
                <input type="date" name="EventDate" required>
            </div>

            <div class="input-group">
                <select name="PackgID">
                    <option value="1">Wedding Shots</option>
                    <option value="2">Event Coverage</option>
                    <option value="3">Engagement</option>
                    <option value="4">Studio Photography Session</option>
                    <option value="5">Potrait Shots</option>
                </select>
            </div>

            <button type="submit" class="btn">Confirm Booking</button>

        </form>

    </div>
</section>

<!-- 🔹 FOOTER -->
<footer>
    <div class="credit">
        <p>© 2026 LightLab Production | Photography Booking System</p>
    </div>
</footer>

<script>
    feather.replace();
</script>

<script src="js/script.js"></script>

</body>
</html>