<%@ page contentType="text/html;charset=UTF-8" %>
<%@ page import="java.sql.*, util.DBConnection" %>

<%
Integer userID = (Integer) session.getAttribute("userID");
String firstName = (String) session.getAttribute("firstName");
String role = (String) session.getAttribute("role");

if (userID == null || role == null || !role.equals("CUSTOMER")) {
    response.sendRedirect("authentication.jsp");
    return;
}
%>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Booking History</title>

    <link href="https://fonts.googleapis.com/css2?family=Poppins&display=swap" rel="stylesheet">
    <link rel="stylesheet" href="<%= request.getContextPath() %>/css/style.css">
</head>

<body>

<!-- NAVBAR -->
<nav class="navbar">
    <a href="#" class="navbar-logo">
        LightLab<span> Production</span>
    </a>

    <div class="navbar-nav">
        <a href="customer-dashboard.jsp#portfolio">Portfolio</a>
        <a href="customer-dashboard.jsp#packages">Packages</a>
        <a href="customer-dashboard.jsp#booking">Booking</a>
        <a href="customer-booking-history.jsp" class="active">Booking History</a>
    </div>

    <div class="navbar-extra">
        <span class="welcome-user">
            <%= firstName.substring(0,1).toUpperCase() + firstName.substring(1).toLowerCase() %>
        </span>
        <a href="LogoutServlet" class="nav-btn">Logout</a>
    </div>
</nav>

<!-- HERO -->
<section class="booking-history-hero">
    <div class="booking-history-overlay"></div>

    <div class="booking-history-content">
        <h1>Your Booking <span>History</span></h1>
        <p>View all your bookings and their current status.</p>
    </div>
</section>

<!-- TABLE -->
<section class="admin-section booking-history-page">

    <div class="section-header">
        <h2>Booking History</h2>
        <p>Welcome back, <span><%= firstName %></span></p>
    </div>

    <table class="admin-table">
        <thead>
            <tr>
                <th>Package</th>
                <th>Event Date</th>
                <th>Event Time</th>
                <th>Payment Status</th>
                <th>Booking Status</th>
                <th>Action</th>
                <th>Total (RM)</th>
            </tr>
        </thead>

        <tbody>
        <%
            try {
                Connection conn = DBConnection.getConnection();

                String sql = "SELECT b.*, p.PackageName, pay.PaymentStatus " +
                             "FROM booking b " +
                             "JOIN photo_package p ON b.PackageID = p.PackageID " +
                             "LEFT JOIN PAYMENT pay ON b.BookingID = pay.BookingID " +
                             "WHERE b.CustomerID = ? " +
                             "ORDER BY b.BookingDate DESC";

                PreparedStatement ps = conn.prepareStatement(sql);
                ps.setInt(1, userID);

                ResultSet rs = ps.executeQuery();

                while (rs.next()) {
        %>

            <tr>
                <td><%= rs.getString("PackageName") %></td>

                <td><%= rs.getDate("EventDate") %></td>

                <%
                java.sql.Time time = rs.getTime("EventTime");
                java.text.SimpleDateFormat sdf = new java.text.SimpleDateFormat("hh:mm a");
                String formattedTime = sdf.format(time);
                %>

                <td><%= formattedTime %></td>

                <td>
                    <%
                    String payStatus = rs.getString("PaymentStatus");
                    if (payStatus == null) {
                        payStatus = "PENDING";
                    }
                    %>
                    <span class="<%= "PAID".equals(payStatus) ? "status-completed" : "status-pending" %>">
                        <%= payStatus %>
                    </span>
                </td>

                <td>
                    <span class="<%= "CONFIRMED".equals(rs.getString("BookingStatus")) ? "status-confirmed" : 
                                    ("COMPLETED".equals(rs.getString("BookingStatus")) ? "status-completed" : "status-pending") %>">
                        <%= rs.getString("BookingStatus") %>
                    </span>
                </td>

                <td>
                    <% if ("PENDING".equals(rs.getString("BookingStatus"))) { %>
                        <form action="PaymentServlet" method="post" style="display:inline-flex; flex-direction:column; gap:6px; align-items:stretch; min-width:140px;">
                            <input type="hidden" name="bookingID" value="<%= rs.getInt("BookingID") %>">
                            <input type="hidden" name="paymentAmount" value="<%= rs.getDouble("TotalPrice") %>">
                            <select name="paymentMethod" style="background:#222; border:1px solid #444; color:white; padding:6px; border-radius:4px; font-size:0.85rem; cursor:pointer;" required>
                                <option value="Credit Card">Credit Card</option>
                                <option value="Bank Transfer">Bank Transfer</option>
                                <option value="PayPal">PayPal</option>
                            </select>
                            <button type="submit" class="payment-btn" style="border:none; padding: 0.5rem 1rem; cursor:pointer; font-size: 0.9rem; border-radius:4px;">Pay Now</button>
                        </form>
                    <% } else { %>
                        <span style="color:#2ecc71; font-weight:600;">Completed</span>
                    <% } %>
                </td>

                <td>RM <%= rs.getDouble("TotalPrice") %></td>
            </tr>

        <%
                }

                rs.close();
                ps.close();
                conn.close();

            } catch(Exception e){
                e.printStackTrace();
                out.println("Error loading booking history");
            }
        %>
        </tbody>

    </table>

</section>

<!-- ========================================
     CINEMATIC PAYMENT SUCCESS MODAL
======================================== -->
<div id="paymentSuccessModal" style="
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
             box-shadow: 0 0 35px rgba(180,126,73,.45);
        ">
            <i data-feather="check" style="width:55px; height:55px; color:white; stroke-width:3;"></i>
        </div>

        <h1 style="margin-top:30px; font-size:2.5rem; color:white; letter-spacing:2px; text-transform:uppercase;">
            Payment <span>Successful</span>
        </h1>

        <p style="color:#d3d3d3; line-height:1.9; margin-top:18px;">
            Thank you, <span><%= firstName %></span>
        </p>

        <p class="payment-description" style="color:#bfbfbf; line-height:1.9; margin-top:10px;">
            Your booking has been confirmed successfully.
            <br>
            We look forward to capturing your special moments.
        </p>

        <div class="popup-line" style="width:70%; height:1px; margin:35px auto; background: linear-gradient(to right, transparent, rgba(180,126,73,.7), transparent);"></div>

        <p class="booking-status" style="color:#888; letter-spacing:2px; font-size:.85rem; text-transform:uppercase;">
            Booking Status
        </p>

        <span class="status-badge" style="display:inline-block; margin-top:18px; padding:12px 32px; border-radius:50px; background:rgba(180,126,73,.15); border:1px solid var(--primary); color:var(--primary); font-weight:700; letter-spacing:2px;">
            CONFIRMED
        </span>

        <br><br>

        <button onclick="location.reload()" class="btn-success" style="border:none; cursor:pointer; font-size:1rem;">
            Back To History
        </button>
    </div>
</div>

<!-- ========================================
     CINEMATIC PAYMENT FAILURE MODAL
======================================== -->
<div id="paymentFailureModal" style="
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
            Payment <span>Failed</span>
        </h1>

        <p id="failureMessage" style="color:#d3d3d3; line-height:1.9; margin-top:18px;">
            The transaction could not be completed.
        </p>

        <div class="popup-line" style="width:70%; height:1px; margin:35px auto; background: linear-gradient(to right, transparent, rgba(192, 57, 43, 0.7), transparent);"></div>

        <button onclick="document.getElementById('paymentFailureModal').style.display='none'" class="btn-success" style="border:none; cursor:pointer; font-size:1rem; background: #e74c3c;">
            Try Again
        </button>
    </div>
</div>

<!-- Load Feather Icons script in case it wasn't already in head -->
<script src="https://unpkg.com/feather-icons"></script>
<script>
    feather.replace();

    document.addEventListener("DOMContentLoaded", function() {
        // Intercept form submits
        const forms = document.querySelectorAll("form[action='PaymentServlet']");
        forms.forEach(form => {
            form.addEventListener("submit", function(e) {
                e.preventDefault();
                
                const formData = new FormData(form);
                formData.append("ajax", "true");
                
                const params = new URLSearchParams();
                for (const pair of formData) {
                    params.append(pair[0], pair[1]);
                }
                
                // Show processing status
                const submitBtn = form.querySelector("button[type='submit']");
                const originalText = submitBtn.innerText;
                submitBtn.innerText = "Processing...";
                submitBtn.disabled = true;

                fetch("PaymentServlet", {
                    method: "POST",
                    headers: {
                        "Content-Type": "application/x-www-form-urlencoded"
                    },
                    body: params.toString()
                })
                .then(response => response.text())
                .then(data => {
                    if (data.trim() === "success") {
                        // Show modal
                        const modal = document.getElementById("paymentSuccessModal");
                        modal.style.display = "flex";
                        // Re-run feather replacement for checkmark icon inside modal
                        if (window.feather) {
                            window.feather.replace();
                        }
                    } else {
                        const failureModal = document.getElementById("paymentFailureModal");
                        const failureMsg = document.getElementById("failureMessage");
                        failureMsg.innerHTML = "Payment failed: " + (data.trim() || "Unknown error");
                        failureModal.style.display = "flex";
                        if (window.feather) {
                            window.feather.replace();
                        }
                        submitBtn.innerText = originalText;
                        submitBtn.disabled = false;
                    }
                })
                .catch(err => {
                    console.error(err);
                    const failureModal = document.getElementById("paymentFailureModal");
                    const failureMsg = document.getElementById("failureMessage");
                    failureMsg.innerHTML = "An error occurred while processing your payment. Please try again.";
                    failureModal.style.display = "flex";
                    if (window.feather) {
                        window.feather.replace();
                    }
                    submitBtn.innerText = originalText;
                    submitBtn.disabled = false;
                });
            });
        });
    });
</script>

</body>
</html>