<%@ page contentType="text/html;charset=UTF-8" %>
<%@ page import="java.sql.*" %>
<%@ page import="util.DBConnection" %>

<%
    String role =
            (String) session.getAttribute("role");

    if(role == null || !role.equals("ADMIN")){

        response.sendRedirect("authentication.jsp");

        return;
    }

    int totalUsers = 0;

    int totalBookings = 0;

    int totalPayments = 0;

    int activeUsers = 0;

    int disabledUsers = 0;

    double totalRevenue = 0;

    Connection conn = null;

    PreparedStatement ps = null;

    ResultSet rs = null;

    try {

        conn = DBConnection.getConnection();

        // TOTAL USERS

        ps = conn.prepareStatement(
                "SELECT COUNT(*) FROM USERS"
        );

        rs = ps.executeQuery();

        if(rs.next()){

            totalUsers = rs.getInt(1);
        }

        rs.close();
        ps.close();

        // TOTAL BOOKINGS

        ps = conn.prepareStatement(
                "SELECT COUNT(*) FROM BOOKING"
        );

        rs = ps.executeQuery();

        if(rs.next()){

            totalBookings = rs.getInt(1);
        }

        rs.close();
        ps.close();

        // TOTAL PAYMENTS

        ps = conn.prepareStatement(
                "SELECT COUNT(*) FROM PAYMENT"
        );

        rs = ps.executeQuery();

        if(rs.next()){

            totalPayments = rs.getInt(1);
        }

        rs.close();
        ps.close();

        // ACTIVE USERS

        ps = conn.prepareStatement(
                "SELECT COUNT(*) FROM USERS " +
                "WHERE AccountStatus='ACTIVE'"
        );

        rs = ps.executeQuery();

        if(rs.next()){

            activeUsers = rs.getInt(1);
        }

        rs.close();
        ps.close();

        // DISABLED USERS

        ps = conn.prepareStatement(
                "SELECT COUNT(*) FROM USERS " +
                "WHERE AccountStatus='DISABLED'"
        );

        rs = ps.executeQuery();

        if(rs.next()){

            disabledUsers = rs.getInt(1);
        }

        rs.close();
        ps.close();

        // TOTAL REVENUE

        ps = conn.prepareStatement(
                "SELECT IFNULL(SUM(PaymentAmount),0) " +
                "FROM PAYMENT"
        );

        rs = ps.executeQuery();

        if(rs.next()){

            totalRevenue = rs.getDouble(1);
        }

    } catch(Exception e){

        e.printStackTrace();

    } finally {

        try {

            if(rs != null){

                rs.close();
            }

        } catch(Exception e){

            e.printStackTrace();
        }

        try {

            if(ps != null){

                ps.close();
            }

        } catch(Exception e){

            e.printStackTrace();
        }

        try {

            if(conn != null){

                conn.close();
            }

        } catch(Exception e){

            e.printStackTrace();
        }
    }
%>

<!DOCTYPE html>
<html lang="en">

<head>

    <meta charset="UTF-8">

    <meta name="viewport"
          content="width=device-width, initial-scale=1.0">

    <title>Reports</title>

    <link href="https://fonts.googleapis.com/css2?family=Poppins:wght@300;400;500;600;700&display=swap"
          rel="stylesheet">

    <script src="https://unpkg.com/feather-icons"></script>

    <link rel="stylesheet"
          href="css/style.css?v=25">

</head>

<body>

<div class="admin-container">

    <!-- SIDEBAR -->

    <aside class="sidebar">

        <div class="sidebar-logo">

            <h2>LightLab</h2>

        </div>

        <ul class="sidebar-menu">

            <li>
                <a href="admin-dashboard.jsp#dashboard">
                    <i data-feather="home"></i>
                    Dashboard
                </a>
            </li>

            <li>
                <a href="admin-dashboard.jsp#bookings">
                    <i data-feather="calendar"></i>
                    Bookings
                </a>
            </li>

            <li>
                <a href="customer-management.jsp">
                    <i data-feather="users"></i>
                    Customers
                </a>
            </li>

            <li>
                <a href="admin-dashboard.jsp#staff">
                    <i data-feather="camera"></i>
                    Staff
                </a>
            </li>

            <li>
                <a href="admin-dashboard.jsp#payments">
                    <i data-feather="credit-card"></i>
                    Payments
                </a>
            </li>

            <li>
                <a href="packages.jsp">
                    <i data-feather="image"></i>
                    Packages
                </a>
            </li>

            <li>
                <a href="manage-users.jsp">
                    <i data-feather="users"></i>
                    Manage Users
                </a>
            </li>

            <li>
                <a href="reports.jsp"
                   class="active">

                    <i data-feather="bar-chart-2"></i>
                    Reports

                </a>
            </li>

            <li>
                <a href="LogoutServlet">
                    <i data-feather="log-out"></i>
                    Logout
                </a>
            </li>

        </ul>

    </aside>

    <!-- MAIN CONTENT -->

    <main class="admin-main">

        <div class="admin-topbar">

            <h1>

                System Reports

            </h1>

        </div>

        <!-- REPORT CARDS -->

        <div style="
            display:grid;
            grid-template-columns:
            repeat(auto-fit,minmax(250px,1fr));
            gap:2rem;
            margin-top:2rem;
        ">

            <!-- TOTAL USERS -->

            <div style="
                background:#1f1f1f;
                padding:2rem;
                border-radius:1rem;
                border:1px solid #5c4127;
                color:white;
            ">

                <h3>

                    Total Users

                </h3>

                <h1 style="
                    margin-top:1rem;
                    color:#f1c27d;
                ">

                    <%= totalUsers %>

                </h1>

            </div>

            <!-- TOTAL BOOKINGS -->

            <div style="
                background:#1f1f1f;
                padding:2rem;
                border-radius:1rem;
                border:1px solid #5c4127;
                color:white;
            ">

                <h3>

                    Total Bookings

                </h3>

                <h1 style="
                    margin-top:1rem;
                    color:#f1c27d;
                ">

                    <%= totalBookings %>

                </h1>

            </div>

            <!-- TOTAL PAYMENTS -->

            <div style="
                background:#1f1f1f;
                padding:2rem;
                border-radius:1rem;
                border:1px solid #5c4127;
                color:white;
            ">

                <h3>

                    Total Payments

                </h3>

                <h1 style="
                    margin-top:1rem;
                    color:#f1c27d;
                ">

                    <%= totalPayments %>

                </h1>

            </div>

            <!-- TOTAL REVENUE -->

            <div style="
                background:#1f1f1f;
                padding:2rem;
                border-radius:1rem;
                border:1px solid #5c4127;
                color:white;
            ">

                <h3>

                    Total Revenue

                </h3>

                <h1 style="
                    margin-top:1rem;
                    color:#2ecc71;
                ">

                    RM <%= totalRevenue %>

                </h1>

            </div>

            <!-- ACTIVE USERS -->

            <div style="
                background:#1f1f1f;
                padding:2rem;
                border-radius:1rem;
                border:1px solid #5c4127;
                color:white;
            ">

                <h3>

                    Active Users

                </h3>

                <h1 style="
                    margin-top:1rem;
                    color:#2ecc71;
                ">

                    <%= activeUsers %>

                </h1>

            </div>

            <!-- DISABLED USERS -->

            <div style="
                background:#1f1f1f;
                padding:2rem;
                border-radius:1rem;
                border:1px solid #5c4127;
                color:white;
            ">

                <h3>

                    Disabled Users

                </h3>

                <h1 style="
                    margin-top:1rem;
                    color:#e74c3c;
                ">

                    <%= disabledUsers %>

                </h1>

            </div>

        </div>
        <!-- ========================================
             RECENT PAYMENTS REPORT
        ======================================== -->

        <div style="
            margin-top:3rem;
        ">

            <h2 style="
                color:white;
                margin-bottom:1.5rem;
            ">

                Recent Payment Transactions

            </h2>

            <table class="admin-table">

                <thead>

                <tr>

                    <th>Payment ID</th>

                    <th>Booking ID</th>

                    <th>Amount</th>

                    <th>Method</th>

                    <th>Status</th>

                </tr>

                </thead>

                <tbody>

                <%
                    PreparedStatement paymentPs = null;

                    ResultSet paymentRs = null;

                    try {

                        String paymentSql =
                                "SELECT * FROM PAYMENT " +
                                "ORDER BY PaymentID DESC";

                        paymentPs =
                                conn.prepareStatement(paymentSql);

                        paymentRs =
                                paymentPs.executeQuery();

                        while(paymentRs.next()){
                %>

                <tr>

                    <td>

                        <%= paymentRs.getInt("PaymentID") %>

                    </td>

                    <td>

                        <%= paymentRs.getInt("BookingID") %>

                    </td>

                    <td>

                        RM <%= paymentRs.getDouble("PaymentAmount") %>

                    </td>

                    <td>

                        <%= paymentRs.getString("PaymentMethod") %>

                    </td>

                    <td>

                        <span class="status-active">

                            <%= paymentRs.getString("PaymentStatus") %>

                        </span>

                    </td>

                </tr>

                <%
                        }

                    } catch(Exception e){

                        e.printStackTrace();
                    }
                %>

                </tbody>

            </table>

        </div>
    </main>

</div>

<script>

    feather.replace();

</script>

</body>
</html>
