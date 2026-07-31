<%@ page contentType="text/html;charset=UTF-8" import="java.sql.*,util.DBConnection" %>
<%
String fullName = (String) session.getAttribute("fullName");
String role = (String) session.getAttribute("role");

if (fullName == null || role == null || !role.equals("ADMIN")) {
    response.sendRedirect("authentication.jsp");
    return;
}

int totalCustomers = 0;
int totalBookings = 0;
int pendingPayments = 0;
double totalRevenue = 0.0;
String monthsJson = "[]";
String revenueJson = "[]";

Connection connCards = null;
PreparedStatement psCards = null;
ResultSet rsCards = null;
try {
    connCards = DBConnection.getConnection();
    
    // Total Customers
    psCards = connCards.prepareStatement("SELECT COUNT(*) FROM USERS WHERE Role='CUSTOMER'");
    rsCards = psCards.executeQuery();
    if (rsCards.next()) {
        totalCustomers = rsCards.getInt(1);
    }
    rsCards.close();
    
    // Total Bookings
    psCards = connCards.prepareStatement("SELECT COUNT(*) FROM BOOKING");
    rsCards = psCards.executeQuery();
    if (rsCards.next()) {
        totalBookings = rsCards.getInt(1);
    }
    rsCards.close();
    
    // Pending Payments
    psCards = connCards.prepareStatement("SELECT COUNT(*) FROM BOOKING WHERE BookingStatus='PENDING'");
    rsCards = psCards.executeQuery();
    if (rsCards.next()) {
        pendingPayments = rsCards.getInt(1);
    }
    rsCards.close();
    
    // Total Revenue
    psCards = connCards.prepareStatement("SELECT SUM(PaymentAmount) FROM PAYMENT WHERE PaymentStatus='PAID' AND PaymentMethod != 'CASH'");
    rsCards = psCards.executeQuery();
    if (rsCards.next()) {
        totalRevenue = rsCards.getDouble(1);
    }
    rsCards.close();

    // Chart Data
    StringBuilder mJson = new StringBuilder("[");
    StringBuilder rJson = new StringBuilder("[");
    psCards = connCards.prepareStatement("SELECT MONTHNAME(PaymentDate) AS MonthName, SUM(PaymentAmount) AS MonthlyRevenue FROM PAYMENT WHERE PaymentStatus='PAID' AND PaymentMethod != 'CASH' GROUP BY MONTH(PaymentDate) ORDER BY MONTH(PaymentDate) LIMIT 6");
    rsCards = psCards.executeQuery();
    boolean isFirst = true;
    while (rsCards.next()) {
        if (!isFirst) {
            mJson.append(",");
            rJson.append(",");
        }
        mJson.append("\"").append(rsCards.getString("MonthName")).append("\"");
        rJson.append(rsCards.getDouble("MonthlyRevenue"));
        isFirst = false;
    }
    mJson.append("]");
    rJson.append("]");
    monthsJson = mJson.toString();
    revenueJson = rJson.toString();
} catch (Exception e) {
    e.printStackTrace();
} finally {
    if (rsCards != null) try { rsCards.close(); } catch(Exception e) {}
    if (psCards != null) try { psCards.close(); } catch(Exception e) {}
    if (connCards != null) try { connCards.close(); } catch(Exception e) {}
}
%>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Admin Dashboard</title>

    <link href="https://fonts.googleapis.com/css2?family=Playfair+Display:ital,wght@0,400..900;1,400..900&family=Poppins:wght@300;400;500;600;700&display=swap" rel="stylesheet">
    <script src="https://unpkg.com/feather-icons"></script>
    <script src="https://cdn.jsdelivr.net/npm/chart.js"></script>
    <link rel="stylesheet" href="css/style.css?v=12">
</head>

<body>
<div class="admin-container">

    <aside class="sidebar">
        <div class="sidebar-logo">
            <h2>LightLab<span> Production</span></h2>
        </div>

        <ul class="sidebar-menu">
            <li><a href="#dashboard"><i data-feather="home"></i> Dashboard</a></li>
            <li><a href="admin-dashboard.jsp#bookings"><i data-feather="calendar"></i> Bookings</a></li>
            <li><a href="admin-dashboard.jsp#staff"><i data-feather="camera"></i> Staff</a></li>
            <li><a href="admin-dashboard.jsp#payments"><i data-feather="credit-card"></i> Payments</a></li>
            <li><a href="customer-management.jsp"><i data-feather="users"></i> Customers</a></li>
            <li><a href="packages.jsp"><i data-feather="image"></i> Packages</a></li>
            <li><a href="manage-users.jsp"><i data-feather="users"></i> Manage Users</a></li>
            <li><a href="reports.jsp"><i data-feather="bar-chart-2"></i> Reports</a></li>
            <li><a href="LogoutServlet"><i data-feather="log-out"></i> Logout</a></li>
        </ul>
    </aside>

    <main class="admin-main">
        <div class="admin-topbar" style="display: flex; justify-content: space-between; align-items: center; border-bottom: 1px solid #2a2a2a; padding-bottom: 1.5rem; margin-bottom: 2rem;">
            <h1>Welcome, <span>Admin</span></h1>
            <div class="navbar-logo" style="font-size: 1.8rem; font-weight: 700; font-style: italic; letter-spacing: 1px; color: #fff; cursor: default;">
                LightLab<span style="color: var(--primary);"> Production</span>
            </div>
        </div>

        <section class="dashboard-cards" id="dashboard">
            <div class="dashboard-card"><h3>Total Customers</h3><p><%= totalCustomers %></p></div>
            <div class="dashboard-card"><h3>Total Bookings</h3><p><%= totalBookings %></p></div>
            <div class="dashboard-card"><h3>Pending Payments</h3><p><%= pendingPayments %></p></div>
            <div class="dashboard-card"><h3>Total Revenue</h3><p>RM <%= String.format("%,.2f", totalRevenue) %></p></div>
        </section>


        <!-- BOOKING MANAGEMENT -->
        <section class="admin-section" id="bookings">
            <div class="section-header" style="display: flex; justify-content: space-between; align-items: center; margin-bottom: 1rem;">
                <h2>Booking Management</h2>
                <div style="display: flex; align-items: center; gap: 8px;">
                    <span style="color: #aaa; font-size: 0.85rem;">Show:</span>
                    <select onchange="applyTableLimit('bookingTable', this)" style="background: #222; border: 1px solid #444; color: white; padding: 6px 12px; border-radius: 6px; font-size: 0.85rem; cursor: pointer;">
                        <option value="10" selected>10 rows</option>
                        <option value="20">20 rows</option>
                        <option value="40">40 rows</option>
                        <option value="99999">All</option>
                    </select>
                </div>
            </div>
            <div style="max-height: 380px; overflow-y: auto; border: 1px solid #2a2a2a; border-radius: 8px;">
                <table id="bookingTable" class="admin-table" style="margin: 0; border: none; border-radius: 0;">
                    <thead>
                        <tr>
                            <th onclick="sortTable('bookingTable', 0, true)" style="cursor: pointer; user-select: none;">Booking ID <i data-feather="chevrons-up-down" style="width: 12px; height: 12px; margin-left: 4px; vertical-align: middle;"></i></th>
                            <th onclick="sortTable('bookingTable', 1, false)" style="cursor: pointer; user-select: none;">Customer <i data-feather="chevrons-up-down" style="width: 12px; height: 12px; margin-left: 4px; vertical-align: middle;"></i></th>
                            <th onclick="sortTable('bookingTable', 2, false)" style="cursor: pointer; user-select: none;">Package <i data-feather="chevrons-up-down" style="width: 12px; height: 12px; margin-left: 4px; vertical-align: middle;"></i></th>
                            <th onclick="sortTable('bookingTable', 3, false)" style="cursor: pointer; user-select: none;">Status <i data-feather="chevrons-up-down" style="width: 12px; height: 12px; margin-left: 4px; vertical-align: middle;"></i></th>
                            <th onclick="sortTable('bookingTable', 4, false)" style="cursor: pointer; user-select: none;">Assigned Staff <i data-feather="chevrons-up-down" style="width: 12px; height: 12px; margin-left: 4px; vertical-align: middle;"></i></th>
                        </tr>
                    </thead>
                    <tbody>
                    <%
                    Connection connBookings = null;
                    PreparedStatement psBookings = null;
                    ResultSet rsBookings = null;
                    try {
                        connBookings = DBConnection.getConnection();
                        String bookingSql = "SELECT b.BookingID, c.FirstName AS CustFirst, c.LastName AS CustLast, " +
                                            "p.PackageName, b.BookingStatus, s.FirstName AS StaffFirst, s.LastName AS StaffLast " +
                                            "FROM BOOKING b " +
                                            "INNER JOIN USERS c ON b.CustomerID = c.UserID " +
                                            "INNER JOIN PHOTO_PACKAGE p ON b.PackageID = p.PackageID " +
                                            "LEFT JOIN USERS s ON b.StaffID = s.UserID " +
                                            "ORDER BY b.BookingID DESC";
                        psBookings = connBookings.prepareStatement(bookingSql);
                        rsBookings = psBookings.executeQuery();
                        while (rsBookings.next()) {
                            String staffName = rsBookings.getString("StaffFirst") != null ? 
                                (rsBookings.getString("StaffFirst") + " " + rsBookings.getString("StaffLast")) : "Not Assigned";
                    %>
                        <tr>
                            <td>B<%= rsBookings.getInt("BookingID") %></td>
                            <td><%= rsBookings.getString("CustFirst") %> <%= rsBookings.getString("CustLast") %></td>
                            <td><%= rsBookings.getString("PackageName") %></td>
                            <td>
                                <span class="<%= "CONFIRMED".equals(rsBookings.getString("BookingStatus")) ? "status-confirmed" : 
                                                ("COMPLETED".equals(rsBookings.getString("BookingStatus")) ? "status-completed" : "status-pending") %>">
                                    <%= rsBookings.getString("BookingStatus") %>
                                </span>
                            </td>
                            <td><%= staffName %></td>
                        </tr>
                    <%
                        }
                    } catch(Exception e) {
                    %>
                        <tr><td colspan="5">Error loading bookings: <%= e.getMessage() %></td></tr>
                    <%
                    } finally {
                        if (rsBookings != null) try { rsBookings.close(); } catch(Exception e) {}
                        if (psBookings != null) try { psBookings.close(); } catch(Exception e) {}
                        if (connBookings != null) try { connBookings.close(); } catch(Exception e) {}
                    }
                    %>
                    </tbody>
                </table>
            </div>
        </section>

        <section class="admin-section" id="staff">
            <div class="section-header" style="display: flex; justify-content: space-between; align-items: center; margin-bottom: 1rem;">
                <h2>Staff Management</h2>
                <div style="display: flex; align-items: center; gap: 8px;">
                    <span style="color: #aaa; font-size: 0.85rem;">Show:</span>
                    <select onchange="applyTableLimit('staffTable', this)" style="background: #222; border: 1px solid #444; color: white; padding: 6px 12px; border-radius: 6px; font-size: 0.85rem; cursor: pointer;">
                        <option value="10" selected>10 rows</option>
                        <option value="20">20 rows</option>
                        <option value="40">40 rows</option>
                        <option value="99999">All</option>
                    </select>
                </div>
            </div>
            <div style="max-height: 380px; overflow-y: auto; border: 1px solid #2a2a2a; border-radius: 8px;">
                <table id="staffTable" class="admin-table" style="margin: 0; border: none; border-radius: 0;">
                    <thead>
                        <tr>
                            <th onclick="sortTable('staffTable', 0, true)" style="cursor: pointer; user-select: none;">Staff ID <i data-feather="chevrons-up-down" style="width: 12px; height: 12px; margin-left: 4px; vertical-align: middle;"></i></th>
                            <th onclick="sortTable('staffTable', 1, false)" style="cursor: pointer; user-select: none;">Name <i data-feather="chevrons-up-down" style="width: 12px; height: 12px; margin-left: 4px; vertical-align: middle;"></i></th>
                            <th onclick="sortTable('staffTable', 2, false)" style="cursor: pointer; user-select: none;">Email <i data-feather="chevrons-up-down" style="width: 12px; height: 12px; margin-left: 4px; vertical-align: middle;"></i></th>
                            <th onclick="sortTable('staffTable', 3, true)" style="cursor: pointer; user-select: none;">Assigned Bookings <i data-feather="chevrons-up-down" style="width: 12px; height: 12px; margin-left: 4px; vertical-align: middle;"></i></th>
                        </tr>
                    </thead>
                    <tbody>
                    <%
                    Connection connStaff = null;
                    PreparedStatement psStaff = null;
                    ResultSet rsStaff = null;
                    try {
                        connStaff = DBConnection.getConnection();
                        String staffSql = "SELECT u.UserID, u.Username, u.FirstName, u.LastName, u.Email, COUNT(b.BookingID) AS AssignedCount " +
                                          "FROM USERS u " +
                                          "LEFT JOIN BOOKING b ON u.UserID = b.StaffID " +
                                          "WHERE u.Role = 'STAFF' " +
                                          "GROUP BY u.UserID, u.Username, u.FirstName, u.LastName, u.Email " +
                                          "ORDER BY u.UserID ASC";
                        psStaff = connStaff.prepareStatement(staffSql);
                        rsStaff = psStaff.executeQuery();
                        while (rsStaff.next()) {
                    %>
                        <tr>
                            <td><%= rsStaff.getString("Username") %></td>
                            <td><%= rsStaff.getString("FirstName") %> <%= rsStaff.getString("LastName") %></td>
                            <td><%= rsStaff.getString("Email") %></td>
                            <td><%= rsStaff.getInt("AssignedCount") %></td>
                        </tr>
                    <%
                        }
                    } catch(Exception e) {
                    %>
                        <tr><td colspan="4">Error loading staff: <%= e.getMessage() %></td></tr>
                    <%
                    } finally {
                        if (rsStaff != null) try { rsStaff.close(); } catch(Exception e) {}
                        if (psStaff != null) try { psStaff.close(); } catch(Exception e) {}
                        if (connStaff != null) try { connStaff.close(); } catch(Exception e) {}
                    }
                    %>
                    </tbody>
                </table>
            </div>
        </section>

        <section class="admin-section" id="payments">
            <div class="section-header" style="display: flex; justify-content: space-between; align-items: center; margin-bottom: 1rem;">
                <h2>Payment Management</h2>
                <div style="display: flex; align-items: center; gap: 8px;">
                    <span style="color: #aaa; font-size: 0.85rem;">Show:</span>
                    <select onchange="applyTableLimit('paymentsTable', this)" style="background: #222; border: 1px solid #444; color: white; padding: 6px 12px; border-radius: 6px; font-size: 0.85rem; cursor: pointer;">
                        <option value="10" selected>10 rows</option>
                        <option value="20">20 rows</option>
                        <option value="40">40 rows</option>
                        <option value="99999">All</option>
                    </select>
                </div>
            </div>
            <div style="max-height: 380px; overflow-y: auto; border: 1px solid #2a2a2a; border-radius: 8px;">
                <table id="paymentsTable" class="admin-table" style="margin: 0; border: none; border-radius: 0;">
                    <thead>
                        <tr>
                            <th onclick="sortTable('paymentsTable', 0, false)" style="cursor: pointer; user-select: none;">Username <i data-feather="chevrons-up-down" style="width: 12px; height: 12px; margin-left: 4px; vertical-align: middle;"></i></th>
                            <th onclick="sortTable('paymentsTable', 1, true)" style="cursor: pointer; user-select: none;">Amount <i data-feather="chevrons-up-down" style="width: 12px; height: 12px; margin-left: 4px; vertical-align: middle;"></i></th>
                            <th onclick="sortTable('paymentsTable', 2, false)" style="cursor: pointer; user-select: none;">Status <i data-feather="chevrons-up-down" style="width: 12px; height: 12px; margin-left: 4px; vertical-align: middle;"></i></th>
                        </tr>
                    </thead>
                    <tbody>
                    <%
                    Connection connPayments = null;
                    PreparedStatement psPayments = null;
                    ResultSet rsPayments = null;
                    try {
                        connPayments = DBConnection.getConnection();
                        psPayments = connPayments.prepareStatement(
                            "SELECT p.PaymentAmount, p.PaymentStatus, u.Username " +
                            "FROM PAYMENT p " +
                            "INNER JOIN BOOKING b ON p.BookingID = b.BookingID " +
                            "INNER JOIN USERS u ON b.CustomerID = u.UserID " +
                            "WHERE p.PaymentMethod != 'CASH' " +
                            "ORDER BY p.PaymentID DESC"
                        );
                        rsPayments = psPayments.executeQuery();
                        while (rsPayments.next()) {
                    %>
                        <tr>
                            <td><%= rsPayments.getString("Username") %></td>
                            <td>RM <%= String.format("%,.2f", rsPayments.getDouble("PaymentAmount")) %></td>
                            <td>
                                <span class="<%= "PAID".equals(rsPayments.getString("PaymentStatus")) ? "status-completed" : "status-pending" %>">
                                    <%= rsPayments.getString("PaymentStatus") %>
                                </span>
                            </td>
                        </tr>
                    <%
                        }
                    } catch(Exception e) {
                    %>
                        <tr><td colspan="3">Error loading payments: <%= e.getMessage() %></td></tr>
                    <%
                    } finally {
                        if (rsPayments != null) try { rsPayments.close(); } catch(Exception e) {}
                        if (psPayments != null) try { psPayments.close(); } catch(Exception e) {}
                        if (connPayments != null) try { connPayments.close(); } catch(Exception e) {}
                    }
                    %>
                    </tbody>
                </table>
            </div>
        </section>

        <!-- ========================================
             FOOTER
        ======================================== -->

        <footer>

            <div class="credit">

                <p>

                    © 2026 LightLab Production |
                    Admin Dashboard

                </p>

            </div>

        </footer>

    </main>
</div>

<script>
    feather.replace();

    // Table Limit Utility
    function applyTableLimit(tableId, selectEl) {
        const limit = parseInt(selectEl.value);
        const table = document.getElementById(tableId);
        if (!table) return;
        const rows = table.querySelectorAll('tbody tr');
        rows.forEach((row, index) => {
            if (isNaN(limit) || index < limit) {
                row.style.display = '';
            } else {
                row.style.display = 'none';
            }
        });
    }

    // Table Column Sorting Utility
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

    // Initialize default row limit display on page load
    window.addEventListener('DOMContentLoaded', () => {
        applyTableLimit('bookingTable', { value: 10 });
        applyTableLimit('staffTable', { value: 10 });
        applyTableLimit('paymentsTable', { value: 10 });

        // Sidebar active link highlighting and scroll spying logic
        const sidebarLinks = document.querySelectorAll(".sidebar-menu a");
        const sections = [
            document.getElementById("dashboard"),
            document.getElementById("bookings"),
            document.getElementById("staff"),
            document.getElementById("payments")
        ].filter(Boolean);

        function updateSidebarActive() {
            // Classic scrollspy approach: track whichever section's top has
            // most recently crossed a small offset near the top of the
            // viewport (rather than comparing total visible pixels, which
            // unfairly favors taller sections over short ones like the
            // Dashboard cards row).
            const offset = 200;
            let activeSectionId = sections.length > 0 ? sections[0].id : "dashboard";
            let bestTop = -Infinity;

            sections.forEach(section => {
                const rect = section.getBoundingClientRect();
                if (rect.top <= offset && rect.top > bestTop) {
                    bestTop = rect.top;
                    activeSectionId = section.id;
                }
            });

            sidebarLinks.forEach(link => {
                const href = link.getAttribute("href");
                if (href === "#" + activeSectionId || href === "admin-dashboard.jsp#" + activeSectionId) {
                    link.classList.add("active");
                } else if (href.startsWith("#") || href.includes("admin-dashboard.jsp#")) {
                    link.classList.remove("active");
                }
            });
        }

        window.addEventListener("scroll", updateSidebarActive);
        window.addEventListener("hashchange", updateSidebarActive);
        updateSidebarActive(); // Run on initial load

        // Dynamic click behavior
        sidebarLinks.forEach(link => {
            const href = link.getAttribute("href");
            if (href.startsWith("#") || href.includes("admin-dashboard.jsp#")) {
                link.addEventListener("click", function() {
                    sidebarLinks.forEach(l => {
                        const h = l.getAttribute("href");
                        if (h.startsWith("#") || h.includes("admin-dashboard.jsp#")) {
                            l.classList.remove("active");
                        }
                    });
                    link.classList.add("active");
                });
            }
        });
    });
</script>
</body>
</html>