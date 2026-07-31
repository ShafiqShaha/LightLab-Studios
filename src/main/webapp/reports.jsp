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
                "SELECT COUNT(*) FROM PAYMENT WHERE PaymentMethod != 'CASH'"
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
                "FROM PAYMENT " +
                "WHERE PaymentMethod != 'CASH'"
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

    <link href="https://fonts.googleapis.com/css2?family=Playfair+Display:ital,wght@0,400..900;1,400..900&family=Poppins:wght@300;400;500;600;700&display=swap" rel="stylesheet">
    <script src="https://unpkg.com/feather-icons"></script>
    <link rel="stylesheet" href="css/style.css?v=25">
</head>

<body>

<div class="admin-container">

    <!-- SIDEBAR -->

    <aside class="sidebar">

        <div class="sidebar-logo">

            <h2>LightLab<span> Production</span></h2>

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
                <a href="customer-management.jsp">
                    <i data-feather="users"></i>
                    Customers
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
        <style>
            .cinematic-report-card {
                background: linear-gradient(135deg, #1c1c1c, #0a0a0a);
                padding: 2.2rem 2rem;
                border-radius: 16px;
                border: 1px solid rgba(180, 126, 73, 0.2);
                border-left: 4px solid var(--primary);
                color: white;
                box-shadow: 0 10px 30px rgba(0, 0, 0, 0.5);
                transition: all 0.3s ease;
                display: flex;
                flex-direction: column;
                justify-content: space-between;
                position: relative;
                overflow: hidden;
            }
            .cinematic-report-card:hover {
                transform: translateY(-5px);
                border-color: rgba(180, 126, 73, 0.5);
                box-shadow: 0 15px 35px rgba(180, 126, 73, 0.15);
            }
            .cinematic-card-icon {
                position: absolute;
                top: 25px;
                right: 25px;
                color: rgba(180, 126, 73, 0.15);
                width: 48px;
                height: 48px;
            }
            .cinematic-card-title {
                color: #aaa;
                font-size: 0.95rem;
                font-weight: 500;
                text-transform: uppercase;
                letter-spacing: 1px;
                margin-bottom: 0.8rem;
            }
            .cinematic-card-value {
                font-family: 'Playfair Display', serif;
                font-size: 2.4rem;
                font-weight: 700;
                margin: 0;
            }
        </style>

        <div style="
            display:grid;
            grid-template-columns:
            repeat(auto-fit,minmax(280px,1fr));
            gap:2rem;
            margin-top:2rem;
        ">

            <!-- TOTAL USERS -->
            <div class="cinematic-report-card">
                <i data-feather="users" class="cinematic-card-icon"></i>
                <div>
                    <h3 class="cinematic-card-title">Total Users</h3>
                    <h1 class="cinematic-card-value" style="color: #e8c49a;"><%= totalUsers %></h1>
                </div>
            </div>

            <!-- TOTAL BOOKINGS -->
            <div class="cinematic-report-card" style="border-left-color: rgba(180, 126, 73, 0.5);">
                <i data-feather="calendar" class="cinematic-card-icon"></i>
                <div>
                    <h3 class="cinematic-card-title">Total Bookings</h3>
                    <h1 class="cinematic-card-value" style="color: #ffffff;"><%= totalBookings %></h1>
                </div>
            </div>

            <!-- TOTAL PAYMENTS -->
            <div class="cinematic-report-card">
                <i data-feather="credit-card" class="cinematic-card-icon"></i>
                <div>
                    <h3 class="cinematic-card-title">Total Payments</h3>
                    <h1 class="cinematic-card-value" style="color: #e8c49a;"><%= totalPayments %></h1>
                </div>
            </div>

            <!-- TOTAL REVENUE -->
            <div class="cinematic-report-card" style="border-left-color: rgba(180, 126, 73, 0.5);">
                <i data-feather="dollar-sign" class="cinematic-card-icon"></i>
                <div>
                    <h3 class="cinematic-card-title">Total Revenue</h3>
                    <h1 class="cinematic-card-value" style="color: #ffffff;">RM <%= String.format("%,.2f", totalRevenue) %></h1>
                </div>
            </div>

            <!-- ACTIVE USERS -->
            <div class="cinematic-report-card">
                <i data-feather="user-check" class="cinematic-card-icon"></i>
                <div>
                    <h3 class="cinematic-card-title">Active Accounts</h3>
                    <h1 class="cinematic-card-value" style="color: #e8c49a;"><%= activeUsers %></h1>
                </div>
            </div>

            <!-- DISABLED USERS -->
            <div class="cinematic-report-card" style="border-left-color: rgba(166, 140, 138, 0.35);">
                <i data-feather="user-x" class="cinematic-card-icon" style="color: rgba(166, 140, 138, 0.1) !important;"></i>
                <div>
                    <h3 class="cinematic-card-title" style="color: #666;">Disabled Accounts</h3>
                    <h1 class="cinematic-card-value" style="color: #a68c8a;"><%= disabledUsers %></h1>
                </div>
            </div>

        </div>
        <!-- ========================================
             RECENT PAYMENTS REPORT
        ======================================== -->

        <div style="margin-top:3rem;">
            <h2 style="color:white; margin-bottom:1.5rem;">Recent Payment Transactions</h2>
            <div style="max-height:450px; overflow-y:auto; border:1px solid #2a2a2a; border-radius:8px;">
                <table id="reportsPaymentTable" class="admin-table" style="margin:0; border:none; border-radius:0;">

                <thead>

                <tr>

                    <th onclick="sortTable('reportsPaymentTable', 0, false)" style="cursor:pointer; user-select:none;">Username <i data-feather="chevrons-vertical" style="width:14px; height:14px; vertical-align:middle; margin-left:4px;"></i></th>

                    <th onclick="sortTable('reportsPaymentTable', 1, true)" style="cursor:pointer; user-select:none;">Amount <i data-feather="chevrons-vertical" style="width:14px; height:14px; vertical-align:middle; margin-left:4px;"></i></th>

                    <th onclick="sortTable('reportsPaymentTable', 2, false)" style="cursor:pointer; user-select:none;">Method <i data-feather="chevrons-vertical" style="width:14px; height:14px; vertical-align:middle; margin-left:4px;"></i></th>

                    <th onclick="sortTable('reportsPaymentTable', 3, false)" style="cursor:pointer; user-select:none;">Status <i data-feather="chevrons-vertical" style="width:14px; height:14px; vertical-align:middle; margin-left:4px;"></i></th>

                </tr>

                </thead>

                <tbody>

                <%
                    Connection connPay = null;
                    PreparedStatement paymentPs = null;
                    ResultSet paymentRs = null;

                    try {
                        connPay = DBConnection.getConnection();
                        String paymentSql =
                                "SELECT p.PaymentAmount, p.PaymentStatus, p.PaymentMethod, u.Username " +
                                "FROM PAYMENT p " +
                                "INNER JOIN BOOKING b ON p.BookingID = b.BookingID " +
                                "INNER JOIN USERS u ON b.CustomerID = u.UserID " +
                                "WHERE p.PaymentMethod != 'CASH' " +
                                "ORDER BY p.PaymentID DESC";

                        paymentPs =
                                connPay.prepareStatement(paymentSql);

                        paymentRs =
                                paymentPs.executeQuery();

                        while(paymentRs.next()){
                %>

                <tr>

                    <td>

                        <%= paymentRs.getString("Username") %>

                    </td>

                    <td>

                        RM <%= String.format("%,.2f", paymentRs.getDouble("PaymentAmount")) %>

                    </td>

                    <td>

                        <%= paymentRs.getString("PaymentMethod") %>

                    </td>

                    <td>

                        <span class="<%= "PAID".equals(paymentRs.getString("PaymentStatus")) ? "status-confirmed" : 
                                        ("FAILED".equals(paymentRs.getString("PaymentStatus")) ? "status-cancelled" : "status-pending") %>" style="padding: 5px 12px; border-radius: 20px; font-size: 0.8rem; font-weight: 600;">

                            <%= paymentRs.getString("PaymentStatus") %>

                        </span>

                    </td>

                </tr>

                <%
                        }

                    } catch(Exception e){
                        e.printStackTrace();
                    } finally {
                        try { if (paymentRs != null) paymentRs.close(); } catch(Exception e) {}
                        try { if (paymentPs != null) paymentPs.close(); } catch(Exception e) {}
                        try { if (connPay != null) connPay.close(); } catch(Exception e) {}
                    }
                %>

                </tbody>

            </table>
            </div>
        </div>
        <!-- ========================================
             FOOTER
        ======================================== -->

        <footer>

            <div class="credit">

                <p>

                    © 2026 LightLab Production |
                    Reports

                </p>

            </div>

        </footer>

    </main>

</div>

<script>
    feather.replace();

    function sortTable(tableId, colIndex, isNumeric) {
        const table = document.getElementById(tableId);
        if (!table) return;
        const tbody = table.querySelector('tbody');
        const rows = Array.from(tbody.querySelectorAll('tr'));
        
        let dir = table.getAttribute('data-sort-dir') === 'asc' ? 'desc' : 'asc';
        table.setAttribute('data-sort-dir', dir);
        
        const sortedRows = rows.sort((a, b) => {
            let cellA = a.cells[colIndex];
            let cellB = b.cells[colIndex];
            if (!cellA || !cellB) return 0;
            
            let valA = cellA.innerText.trim();
            let valB = cellB.innerText.trim();
            
            if (isNumeric) {
                let numA = parseFloat(valA.replace(/[^\d.-]/g, ''));
                let numB = parseFloat(valB.replace(/[^\d.-]/g, ''));
                if (isNaN(numA)) numA = 0;
                if (isNaN(numB)) numB = 0;
                return dir === 'asc' ? numA - numB : numB - numA;
            } else {
                return dir === 'asc' ? valA.localeCompare(valB) : valB.localeCompare(valA);
            }
        });
        
        tbody.innerHTML = '';
        sortedRows.forEach(row => tbody.appendChild(row));
        feather.replace();
    }
</script>

</body>
</html>
