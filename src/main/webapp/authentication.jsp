<%@ page contentType="text/html;charset=UTF-8" %>

<!DOCTYPE html>
<html lang="en">

<head>

    <meta charset="UTF-8">

    <meta name="viewport"
          content="width=device-width, initial-scale=1.0">

    <title>LightLab Authentication</title>

    <!-- GOOGLE FONT -->

    <link href="https://fonts.googleapis.com/css2?family=Poppins:wght@300;400;500;600;700&display=swap"
          rel="stylesheet">

    <!-- CSS -->

    <link rel="stylesheet"
          href="css/style.css?v=20">

</head>

<body>

<!-- ========================================
     AUTHENTICATION PAGE
======================================== -->

<section class="register-page">

    <!-- DARK OVERLAY -->

    <div class="register-overlay"></div>

    <!-- AUTH CONTAINER -->

    <div class="register-form-container">

        <div class="auth-tabs">

            <button class="tab-btn active"
                    onclick="showForm('login')">

                Login

            </button>

            <button class="tab-btn"
                    onclick="showForm('register')">

                Register

            </button>

        </div>

        <!-- ========================================
             LOGIN FORM
        ======================================== -->

        <form id="loginForm"
              action="LoginServlet"
              method="post"
              class="register-form auth-form active-form">

            <h2>

                Login

            </h2>

            <!-- USERNAME -->

            <div class="input-group">

                <input type="text"
                       name="username"
                       placeholder="Username"
                       required>

            </div>

            <!-- PASSWORD -->

            <div class="input-group">

                <input type="password"
                       name="password"
                       placeholder="Password"
                       required>

            </div>

            <!-- LOGIN BUTTON -->

            <button type="submit"
                    class="btn">

                Login

            </button>

            <!-- LOGIN ERROR -->

            <%
                String error =
                        request.getParameter("error");

                if(error != null){
            %>

            <p style="
                    color:red;
                    margin-top:1rem;
                    text-align:center;
                    ">

                Invalid Username or Password

            </p>

            <%
                }
            %>

            <!-- REGISTER SUCCESS -->

            <%
                String register =
                        request.getParameter("register");

                if(register != null){
            %>

            <p style="
                    color:lightgreen;
                    margin-top:1rem;
                    text-align:center;
                    ">

                Registration Successful.
                Please Login.

            </p>

            <%
                }
            %>

        </form>

        <!-- ========================================
             REGISTER FORM
        ======================================== -->

        <form id="registerForm"
              action="RegisterServlet"
              method="post"
              class="register-form auth-form">

            <h2>

                Create Account

            </h2>

            <!-- FIRST NAME -->

            <div class="input-group">

                <input type="text"
                       name="firstName"
                       placeholder="First Name"
                       required>

            </div>

            <!-- LAST NAME -->

            <div class="input-group">

                <input type="text"
                       name="lastName"
                       placeholder="Last Name"
                       required>

            </div>

            <!-- USERNAME -->

            <div class="input-group">

                <input type="text"
                       name="username"
                       placeholder="Username"
                       required>

            </div>
           <!-- PhoneNum -->

            <div class="input-group">

                <input type="text"
                       name="phoneNumber"
                       placeholder="Phone Number"
                       required>

            </div>

            <!-- EMAIL -->

            <div class="input-group">

                <input type="email"
                       name="email"
                       placeholder="Email Address"
                       required>

            </div>

            <!-- PASSWORD -->

            <div class="input-group">

                <input type="password"
                       name="password"
                       placeholder="Password"
                       required>

            </div>

            <!-- CONFIRM PASSWORD -->

            <div class="input-group">

                <input type="password"
                       name="confirmPassword"
                       placeholder="Confirm Password"
                       required>

            </div>

            <!-- REGISTER BUTTON -->

            <button type="submit"
                    class="btn">

                Register

            </button>

        </form>

    </div>

</section>

<!-- ========================================
     JAVASCRIPT
======================================== -->

<script>

    const loginForm =
        document.getElementById("loginForm");

    const registerForm =
        document.getElementById("registerForm");

    const tabButtons =
        document.querySelectorAll(".tab-btn");

    function showForm(type){

        // REMOVE ACTIVE

        loginForm.classList.remove("active-form");

        registerForm.classList.remove("active-form");

        tabButtons.forEach(btn => {

            btn.classList.remove("active");
        });

        // SHOW SELECTED

        if(type === "login"){

            loginForm.classList.add("active-form");

            tabButtons[0].classList.add("active");

        } else {

            registerForm.classList.add("active-form");

            tabButtons[1].classList.add("active");
        }
    }

</script>

</body>
</html>