<%@ page contentType="text/html;charset=UTF-8" %>

<!DOCTYPE html>
<html lang="en">

<head>

    <meta charset="UTF-8">

    <meta name="viewport"
          content="width=device-width, initial-scale=1.0">

    <title>LightLab Authentication</title>

    <!-- GOOGLE FONTS -->
    <link href="https://fonts.googleapis.com/css2?family=Playfair+Display:ital,wght@0,400..900;1,400..900&family=Poppins:wght@300;400;500;600;700&display=swap" rel="stylesheet">

    <!-- CSS -->
    <link rel="stylesheet" href="css/style.css?v=20">

    <style>
        /* Modern Serif heading typography */
        h2, .auth-title {
            font-family: 'Playfair Display', serif !important;
            font-weight: 700;
            letter-spacing: 1px;
        }

        /* Cinematic Background Overrides */
        .register-page {
            display: flex;
            justify-content: flex-end;
            align-items: center;
            padding-right: 8%;
            background-image: url('img/register.jpeg') !important;
            position: relative;
        }

        /* Glassmorphic Auth Form Box */
        .register-form {
            background-color: rgba(18, 18, 18, 0.8) !important;
            border: 1px solid rgba(180, 126, 73, 0.25) !important;
            box-shadow: 0 20px 50px rgba(0, 0, 0, 0.65), 0 0 30px rgba(180, 126, 73, 0.08) !important;
            backdrop-filter: blur(15px);
            -webkit-backdrop-filter: blur(15px);
            padding: 3rem 2.5rem !important;
            border-radius: 1.5rem !important;
            transition: 0.3s ease;
        }

        /* Brand logo header inside the card */
        .auth-logo {
            text-align: center;
            margin-bottom: 25px;
            font-family: 'Playfair Display', serif;
            font-size: 2.2rem;
            color: #fff;
            font-style: italic;
            letter-spacing: 1px;
            font-weight: 700;
        }
        .auth-logo span {
            color: var(--primary);
        }

        /* Modern input groups */
        .register-form .input-group {
            background-color: rgba(0, 0, 0, 0.45) !important;
            border: 1px solid rgba(255, 255, 255, 0.1) !important;
            border-radius: 0.6rem !important;
            padding-left: 1.2rem !important;
            margin-top: 1rem !important;
            transition: 0.3s ease;
        }

        .register-form .input-group:focus-within {
            border-color: var(--primary) !important;
            box-shadow: 0 0 10px rgba(180, 126, 73, 0.2);
        }

        .register-form .input-group input {
            padding: 1rem !important;
            font-size: 1rem !important;
        }

        /* Custom Auth Tabs styles */
        .auth-tabs {
            background: rgba(0, 0, 0, 0.6) !important;
            border: 1px solid rgba(255, 255, 255, 0.08) !important;
            border-radius: 50px !important;
            padding: 4px !important;
            margin-bottom: 2rem !important;
        }

        .tab-btn {
            border-radius: 50px !important;
            font-weight: 600 !important;
            letter-spacing: 1px;
            text-transform: uppercase;
            font-size: 0.85rem !important;
            padding: 10px 20px !important;
            transition: 0.3s ease !important;
            border: none !important;
            color: #aaa;
            background: transparent;
            cursor: pointer;
        }

        .tab-btn.active {
            background: linear-gradient(135deg, #c69b63, #8d6238) !important;
            color: white !important;
            box-shadow: 0 4px 15px rgba(180, 126, 73, 0.3) !important;
        }

        /* Cinematic Submit Button */
        .register-form .btn {
            background: linear-gradient(135deg, #c69b63, #8d6238) !important;
            color: white !important;
            border-radius: 50px !important;
            font-weight: 600 !important;
            letter-spacing: 1.5px;
            text-transform: uppercase;
            padding: 1.1rem !important;
            font-size: 0.95rem !important;
            margin-top: 1.8rem !important;
            transition: 0.4s ease !important;
            box-shadow: 0 4px 15px rgba(180, 126, 73, 0.25) !important;
        }

        .register-form .btn:hover {
            transform: translateY(-2px);
            box-shadow: 0 6px 20px rgba(180, 126, 73, 0.45) !important;
        }
    </style>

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

        <div class="auth-logo">
            LightLab<span> Production</span>
        </div>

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

            <%
                String packageId = request.getParameter("packageId");
                if (packageId != null && !packageId.trim().isEmpty()) {
            %>
                <input type="hidden" name="packageId" value="<%= packageId %>">
            <%
                }
            %>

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
            <div id="loginAlertBox" style="
                 background: rgba(192, 57, 43, 0.15);
                 border: 1px solid rgba(192, 57, 43, 0.45);
                 color: #ff9f9f;
                 padding: 12px 20px;
                 border-radius: 8px;
                 margin-top: 1.5rem;
                 font-size: 0.9rem;
                 display: flex;
                 align-items: center;
                 justify-content: center;
                 gap: 8px;
                 font-weight: 500;
            ">
                <i data-feather="alert-triangle" style="width:16px; height:16px; color:#ff9f9f; flex-shrink:0;"></i>
                Invalid Username or Password
            </div>
            <%
                }
            %>

            <!-- REGISTER SUCCESS -->
            <%
                String register =
                        request.getParameter("register");

                if(register != null){
            %>
            <div style="
                 background: rgba(46, 204, 113, 0.12);
                 border: 1px solid rgba(46, 204, 113, 0.45);
                 color: #a3ffd6;
                 padding: 12px 20px;
                 border-radius: 8px;
                 margin-top: 1.5rem;
                 font-size: 0.9rem;
                 display: flex;
                 align-items: center;
                 justify-content: center;
                 gap: 8px;
                 font-weight: 500;
            ">
                <i data-feather="check-circle" style="width:16px; height:16px; color:#a3ffd6; flex-shrink:0;"></i>
                Registration Successful. Please Login.
            </div>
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

            <%
                if (packageId != null && !packageId.trim().isEmpty()) {
            %>
                <input type="hidden" name="packageId" value="<%= packageId %>">
            <%
                }
            %>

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
     CINEMATIC LOGIN SUCCESS MODAL
======================================== -->
<div id="loginSuccessModal" style="
     display:none;
     position:fixed;
     inset:0;
     background:rgba(0,0,0,0.9);
     z-index:9999;
     justify-content:center;
     align-items:center;
     backdrop-filter:blur(15px);
">
    <div style="
         text-align:center;
         width:380px;
    ">
        <!-- Spinner / Success circle -->
        <div id="loaderCircle" style="
             width:95px;
             height:95px;
             margin:auto;
             border-radius:50%;
             border: 3px solid rgba(180, 126, 73, 0.15);
             border-top: 3px solid var(--primary);
             animation: spin 1s linear infinite;
             display: flex;
             justify-content:center;
             align-items:center;
             box-shadow: 0 0 20px rgba(180,126,73,0.1);
        ">
        </div>

        <h1 id="successTitle" style="font-family:'Playfair Display', serif; margin-top:35px; font-size:2.2rem; color:white; letter-spacing:2px; text-transform:uppercase;">
            Authenticating
        </h1>

        <p id="successText" style="color:#888; font-size:0.95rem; margin-top:12px; line-height:1.6; letter-spacing: 0.5px;">
            Verifying secure credentials...
        </p>
    </div>
</div>

<style>
    @keyframes spin {
        0% { transform: rotate(0deg); }
        100% { transform: rotate(360deg); }
    }
</style>

<!-- Feather Icons script and custom loader JS -->
<script src="https://unpkg.com/feather-icons"></script>
<script>
    if (window.feather) {
        window.feather.replace();
    }

    const loginForm = document.getElementById("loginForm");
    const registerForm = document.getElementById("registerForm");
    const tabButtons = document.querySelectorAll(".tab-btn");

    function showForm(type){
        loginForm.classList.remove("active-form");
        registerForm.classList.remove("active-form");
        tabButtons.forEach(btn => btn.classList.remove("active"));

        if(type === "login"){
            loginForm.classList.add("active-form");
            tabButtons[0].classList.add("active");
        } else {
            registerForm.classList.add("active-form");
            tabButtons[1].classList.add("active");
        }
    }

    document.addEventListener("DOMContentLoaded", function() {
        // Auto-select the Login or Register tab based on the ?tab= URL
        // parameter, so links like authentication.jsp?tab=register open
        // directly on the correct form instead of always defaulting to Login.
        const urlParams = new URLSearchParams(window.location.search);
        const requestedTab = urlParams.get("tab");
        if (requestedTab === "register") {
            showForm("register");
        } else if (requestedTab === "login") {
            showForm("login");
        }

        if (loginForm) {
            loginForm.addEventListener("submit", function(e) {
                e.preventDefault();
                
                // Show Loader Modal
                const modal = document.getElementById("loginSuccessModal");
                const loader = document.getElementById("loaderCircle");
                const title = document.getElementById("successTitle");
                const text = document.getElementById("successText");
                
                // Reset loader state in case of repeat login attempts
                loader.style.animation = "spin 1s linear infinite";
                loader.style.border = "3px solid rgba(180, 126, 73, 0.15)";
                loader.style.borderTop = "3px solid var(--primary)";
                loader.style.background = "none";
                loader.style.boxShadow = "0 0 20px rgba(180,126,73,0.1)";
                loader.innerHTML = "";
                title.innerHTML = "Authenticating";
                text.innerHTML = "Verifying secure credentials...";
                
                modal.style.display = "flex";
                
                // AJAX Submit
                const formData = new FormData(loginForm);
                formData.append("ajax", "true");
                const params = new URLSearchParams(formData);
                
                fetch("LoginServlet", {
                    method: "POST",
                    headers: { "Content-Type": "application/x-www-form-urlencoded" },
                    body: params.toString()
                })
                .then(res => res.text())
                .then(data => {
                    const responseStr = data.trim();
                    if (responseStr.startsWith("success")) {
                        // Update Loader to Success Checkmark
                        loader.style.animation = "none";
                        loader.style.border = "none";
                        loader.style.background = "linear-gradient(135deg, #c69b63, #8d6238)";
                        loader.style.boxShadow = "0 0 30px rgba(180, 126, 73, 0.5)";
                        loader.innerHTML = '<i data-feather="check" style="width:50px; height:50px; color:white; stroke-width:3;"></i>';
                        if (window.feather) { window.feather.replace(); }
                        
                        let redirectUrl = "customer-dashboard.jsp";
                        let firstName = "User";
                        if (responseStr.includes(":")) {
                            const parts = responseStr.split(":");
                            redirectUrl = parts[1];
                            if (parts.length > 2) {
                                firstName = parts[2];
                            }
                        }
                        
                        title.innerHTML = "Access <span>Granted</span>";
                        text.innerHTML = "Welcome back, " + firstName + "! Redirecting to your dashboard...";
                        
                        setTimeout(() => {
                            window.location.href = redirectUrl;
                        }, 1800);
                    } else {
                        // Hide Modal and show error alert inline
                        modal.style.display = "none";
                        
                        // Remove old errors
                        const existingAlert = document.getElementById("loginAlertBox");
                        if (existingAlert) { existingAlert.remove(); }
                        
                        // Inject new styled alert box
                        const alertHtml = `
                            <div id="loginAlertBox" style="
                                 background: rgba(192, 57, 43, 0.15);
                                 border: 1px solid rgba(192, 57, 43, 0.45);
                                 color: #ff9f9f;
                                 padding: 12px 20px;
                                 border-radius: 8px;
                                 margin-top: 1.5rem;
                                 font-size: 0.9rem;
                                 display: flex;
                                 align-items: center;
                                 justify-content: center;
                                 gap: 8px;
                                 font-weight: 500;
                            ">
                                <i data-feather="alert-triangle" style="width:16px; height:16px; color:#ff9f9f; flex-shrink:0;"></i>
                                Invalid Username or Password
                            </div>
                        `;
                        loginForm.insertAdjacentHTML('beforeend', alertHtml);
                        if (window.feather) { window.feather.replace(); }
                    }
                })
                .catch(err => {
                    console.error(err);
                    modal.style.display = "none";
                    alert("An error occurred during authentication.");
                });
            });
        }
    });
</script>

</body>
</html>