<%@ page contentType="text/html;charset=UTF-8" %>
<!DOCTYPE html>
<html lang="en">

<head>

    <meta charset="UTF-8">

    <meta name="viewport"
          content="width=device-width, initial-scale=1.0">

    <title>LightLab Registration</title>

    <!-- Google Font -->

    <link href="https://fonts.googleapis.com/css2?family=Poppins:wght@300;400;500;600;700&display=swap"
          rel="stylesheet">

    <!-- Main CSS -->

    <link rel="stylesheet"
          href="css/style.css">

</head>

<body>

<!-- ========================================
     REGISTER PAGE
======================================== -->

<section class="register-page">

    <!-- DARK OVERLAY -->

    <div class="register-overlay"></div>

    <!-- REGISTER FORM -->

    <div class="register-form-container">

        <form action="RegisterServlet"
              method="post"
              class="register-form">

            <h2>Create Account</h2>

            <div class="input-group">

                <input type="text"
                       name="firstName"
                       placeholder="First Name"
                       required>

            </div>

            <div class="input-group">

                <input type="text"
                       name="lastName"
                       placeholder="Last Name"
                       required>

            </div>

            <div class="input-group">

                <input type="text"
                       name="username"
                       placeholder="Username"
                       required>

            </div>

            <div class="input-group">

                <input type="email"
                       name="email"
                       placeholder="Enter Email"
                       required>
            </div>

            <div class="input-group">

                <input type="password"
                       name="password"
                       placeholder="Password"
                       required>

            </div>

            <div class="input-group">

                <input type="password"
                       name="confirmPassword"
                       placeholder="Confirm Password"
                       required>

            </div>

            <button type="submit"
                    class="btn">

                Register

            </button>

            <div class="register-login-link">

                Already have an account?

                <a href="login.jsp">
                    Login Here
                </a>

            </div>

        </form>

    </div>

</section>

</body>
</html>