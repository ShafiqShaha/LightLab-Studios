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
        <a href="customer-dashboard.jsp#booking">Booking</a>
        <a href="customer-booking-history.jsp">Booking History</a>
    </div>

    <div class="navbar-extra">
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
                <th>ID</th>
                <th>Package</th>
                <th>Date</th>
                <th>Time</th>
                <th>Status</th>
                <th>Total (RM)</th>
            </tr>
        </thead>

        <tbody>
        <%
            try {
                Connection conn = DBConnection.getConnection();

                String sql = "SELECT b.*, p.PackageName " +
                             "FROM booking b " +
                             "JOIN photo_package p ON b.PackageID = p.PackageID " +
                             "WHERE b.CustomerID = ? " +
                             "ORDER BY b.BookingDate DESC";

                PreparedStatement ps = conn.prepareStatement(sql);
                ps.setInt(1, userID);

                ResultSet rs = ps.executeQuery();

                while (rs.next()) {
        %>

            <tr>
                <td>B<%= rs.getInt("BookingID") %></td>

                <td><%= rs.getString("PackageName") %></td>

                <td><%= rs.getDate("EventDate") %></td>

                <%
                java.sql.Time time = rs.getTime("EventTime");
                java.text.SimpleDateFormat sdf = new java.text.SimpleDateFormat("hh:mm a");
                String formattedTime = sdf.format(time);
                %>

                <td><%= formattedTime %></td>

                <td>
                    <span class="status-confirmed">
                        <%= rs.getString("BookingStatus") %>
                    </span>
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

<script>
    feather.replace();
</script>

</body>
</html>