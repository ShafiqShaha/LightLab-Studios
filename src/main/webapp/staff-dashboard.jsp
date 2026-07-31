<%@ page contentType="text/html;charset=UTF-8" import="java.sql.*,util.DBConnection" %>

<%
    Integer staffUserID = (Integer) session.getAttribute("userID");
    String username = (String) session.getAttribute("username");
    String firstName = (String) session.getAttribute("firstName");
    String role = (String) session.getAttribute("role");

    if(username == null || role == null || !role.equals("STAFF") || staffUserID == null){
        response.sendRedirect("authentication.jsp");
        return;
    }

    int totalAssigned = 0;
    int upcomingShoots = 0;
    int completedShoots = 0;
    int pendingShoots = 0;

    Connection conn = null;
    PreparedStatement psCounts = null;
    ResultSet rsCounts = null;

    try {
        conn = DBConnection.getConnection();
        
        // Count 1: Assigned
        psCounts = conn.prepareStatement("SELECT COUNT(*) FROM booking WHERE StaffID = ?");
        psCounts.setInt(1, staffUserID);
        rsCounts = psCounts.executeQuery();
        if (rsCounts.next()) totalAssigned = rsCounts.getInt(1);
        rsCounts.close();
        psCounts.close();

        // Count 2: Upcoming
        psCounts = conn.prepareStatement("SELECT COUNT(*) FROM booking WHERE StaffID = ? AND EventDate >= CURDATE() AND BookingStatus = 'CONFIRMED'");
        psCounts.setInt(1, staffUserID);
        rsCounts = psCounts.executeQuery();
        if (rsCounts.next()) upcomingShoots = rsCounts.getInt(1);
        rsCounts.close();
        psCounts.close();

        // Count 3: Completed
        psCounts = conn.prepareStatement("SELECT COUNT(*) FROM booking WHERE StaffID = ? AND EventDate < CURDATE() AND BookingStatus = 'CONFIRMED'");
        psCounts.setInt(1, staffUserID);
        rsCounts = psCounts.executeQuery();
        if (rsCounts.next()) completedShoots = rsCounts.getInt(1);
        rsCounts.close();
        psCounts.close();

        // Count 4: Pending
        psCounts = conn.prepareStatement("SELECT COUNT(*) FROM booking WHERE StaffID = ? AND BookingStatus = 'PENDING'");
        psCounts.setInt(1, staffUserID);
        rsCounts = psCounts.executeQuery();
        if (rsCounts.next()) pendingShoots = rsCounts.getInt(1);
        
    } catch (Exception e) {
        e.printStackTrace();
    } finally {
        try { if (rsCounts != null) rsCounts.close(); } catch(Exception e) {}
        try { if (psCounts != null) psCounts.close(); } catch(Exception e) {}
        try { if (conn != null) conn.close(); } catch(Exception e) {}
    }
%>

<!DOCTYPE html>
<html lang="en">

<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Staff Dashboard</title>

    <!-- GOOGLE FONTS -->
    <link href="https://fonts.googleapis.com/css2?family=Playfair+Display:ital,wght@0,400..900;1,400..900&family=Poppins:wght@300;400;500;600;700&display=swap" rel="stylesheet">
    
    <!-- FEATHER ICONS -->
    <script src="https://unpkg.com/feather-icons"></script>

    <!-- CSS -->
    <link rel="stylesheet" href="css/style.css?v=25">
    
    <style>
        h2 span {
            color: var(--primary);
        }
        .dashboard-cards {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(240px, 1fr));
            gap: 2rem;
            margin-bottom: 3rem;
        }
        .dashboard-card {
            background: linear-gradient(135deg, #1c1c1c, #0a0a0a);
            padding: 2.2rem 2rem;
            border-radius: 16px;
            border: 1px solid rgba(180, 126, 73, 0.2);
            border-left: 4px solid var(--primary);
            color: white;
            box-shadow: 0 10px 30px rgba(0, 0, 0, 0.5);
            transition: all 0.3s ease;
            position: relative;
            overflow: hidden;
            display: flex;
            flex-direction: column;
            justify-content: space-between;
        }
        .dashboard-card:hover {
            transform: translateY(-5px);
            border-color: rgba(180, 126, 73, 0.5);
            box-shadow: 0 15px 35px rgba(180, 126, 73, 0.15);
        }
        .dashboard-card-icon {
            position: absolute;
            top: 25px;
            right: 25px;
            color: rgba(180, 126, 73, 0.15);
            width: 48px;
            height: 48px;
        }
        .dashboard-card-title {
            color: #aaa;
            font-size: 0.95rem;
            font-weight: 500;
            text-transform: uppercase;
            letter-spacing: 1px;
            margin-bottom: 0.8rem;
        }
        .dashboard-card-value {
            font-family: 'Playfair Display', serif;
            font-size: 2.4rem;
            font-weight: 700;
            margin: 0;
            color: #f1c27d;
        }
    </style>
</head>

<body>

<div class="admin-container">

    <!-- ========================================
         SIDEBAR
    ======================================== -->
    <aside class="sidebar">
        <div class="sidebar-logo">
            <h2>LightLab<span> Staff</span></h2>
        </div>

        <ul class="sidebar-menu">
            <li>
                <a href="#dashboard">
                    <i data-feather="home"></i>
                    Dashboard
                </a>
            </li>
            <li>
                <a href="#bookings">
                    <i data-feather="calendar"></i>
                    Assigned Bookings
                </a>
            </li>
            <li>
                <a href="#schedule">
                    <i data-feather="clock"></i>
                    Schedule
                </a>
            </li>
            <li>
                <a href="#customers">
                    <i data-feather="users"></i>
                    Customers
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

    <!-- ========================================
         MAIN CONTENT
    ======================================== -->
    <main class="admin-main">

        <!-- TOPBAR -->
        <div class="admin-topbar">
            <h1>Welcome, <span><%= firstName %></span></h1>
        </div>

        <!-- ========================================
             DASHBOARD CARDS
        ======================================== -->
        <section class="dashboard-cards" id="dashboard" style="margin-top: 1rem;">
            <!-- CARD 1 -->
            <div class="dashboard-card">
                <i data-feather="calendar" class="dashboard-card-icon"></i>
                <div>
                    <h3 class="dashboard-card-title">Assigned Bookings</h3>
                    <h1 class="dashboard-card-value" style="color: #e8c49a;"><%= totalAssigned %></h1>
                </div>
            </div>

            <!-- CARD 2 -->
            <div class="dashboard-card" style="border-left-color: rgba(180, 126, 73, 0.5);">
                <i data-feather="clock" class="dashboard-card-icon"></i>
                <div>
                    <h3 class="dashboard-card-title">Upcoming Events</h3>
                    <h1 class="dashboard-card-value" style="color: #ffffff;"><%= upcomingShoots %></h1>
                </div>
            </div>

            <!-- CARD 3 -->
            <div class="dashboard-card">
                <i data-feather="check-circle" class="dashboard-card-icon"></i>
                <div>
                    <h3 class="dashboard-card-title">Completed Shoots</h3>
                    <h1 class="dashboard-card-value" style="color: #e8c49a;"><%= completedShoots %></h1>
                </div>
            </div>

            <!-- CARD 4 -->
            <div class="dashboard-card" style="border-left-color: rgba(180, 126, 73, 0.5);">
                <i data-feather="alert-circle" class="dashboard-card-icon"></i>
                <div>
                    <h3 class="dashboard-card-title">Pending Bookings</h3>
                    <h1 class="dashboard-card-value" style="color: #ffffff;"><%= pendingShoots %></h1>
                </div>
            </div>
        </section>

        <!-- ========================================
             ASSIGNED BOOKINGS
        ======================================== -->
        <section class="admin-section" id="bookings" style="margin-bottom: 3rem;">
            <div class="manage-header" style="display:flex; justify-content:space-between; align-items:center; margin-bottom:1.5rem;">
                <h2>Assigned <span>Bookings</span></h2>
                <div style="display:flex; gap:1rem; align-items:center;">
                    <label style="color:#aaa; font-size:0.9rem;">Show:</label>
                    <select onchange="applyTableLimit('assignedBookingsTable', this)" style="background:#1a1a1a; color:white; border:1px solid #444; padding:6px 12px; border-radius:6px; cursor:pointer;">
                        <option value="10">10 rows</option>
                        <option value="20">20 rows</option>
                        <option value="40">40 rows</option>
                        <option value="all">All</option>
                    </select>
                </div>
            </div>

            <div style="max-height: 380px; overflow-y: auto; border: 1px solid #2a2a2a; border-radius: 8px;">
                <table id="assignedBookingsTable" class="admin-table" style="margin: 0; border: none; border-radius: 0;">
                    <thead>
                        <tr>
                            <th onclick="sortTable('assignedBookingsTable', 0, true)" style="cursor:pointer; user-select:none;">Booking ID <i data-feather="chevrons-vertical" style="width:14px; height:14px; vertical-align:middle; margin-left:4px;"></i></th>
                            <th onclick="sortTable('assignedBookingsTable', 1, false)" style="cursor:pointer; user-select:none;">Customer <i data-feather="chevrons-vertical" style="width:14px; height:14px; vertical-align:middle; margin-left:4px;"></i></th>
                            <th onclick="sortTable('assignedBookingsTable', 2, false)" style="cursor:pointer; user-select:none;">Package <i data-feather="chevrons-vertical" style="width:14px; height:14px; vertical-align:middle; margin-left:4px;"></i></th>
                            <th onclick="sortTable('assignedBookingsTable', 3, false)" style="cursor:pointer; user-select:none;">Event Date <i data-feather="chevrons-vertical" style="width:14px; height:14px; vertical-align:middle; margin-left:4px;"></i></th>
                            <th onclick="sortTable('assignedBookingsTable', 4, false)" style="cursor:pointer; user-select:none;">Status <i data-feather="chevrons-vertical" style="width:14px; height:14px; vertical-align:middle; margin-left:4px;"></i></th>
                        </tr>
                    </thead>
                    <tbody>
                    <%
                        Connection connBook = null;
                        PreparedStatement psBook = null;
                        ResultSet rsBook = null;
                        try {
                            connBook = DBConnection.getConnection();
                            psBook = connBook.prepareStatement(
                                "SELECT b.BookingID, u.FirstName, u.LastName, p.PackageName, b.EventDate, b.BookingStatus " +
                                "FROM booking b " +
                                "JOIN users u ON b.CustomerID = u.UserID " +
                                "JOIN photo_package p ON b.PackageID = p.PackageID " +
                                "WHERE b.StaffID = ? " +
                                "ORDER BY b.BookingID DESC"
                            );
                            psBook.setInt(1, staffUserID);
                            rsBook = psBook.executeQuery();

                            while (rsBook.next()) {
                                String status = rsBook.getString("BookingStatus");
                                String badgeClass = "status-pending";
                                if ("CONFIRMED".equals(status)) badgeClass = "status-confirmed";
                                else if ("CANCELLED".equals(status)) badgeClass = "status-cancelled";
                    %>
                        <tr>
                            <td><%= rsBook.getInt("BookingID") %></td>
                            <td><%= rsBook.getString("FirstName") + " " + rsBook.getString("LastName") %></td>
                            <td><%= rsBook.getString("PackageName") %></td>
                            <td><%= rsBook.getDate("EventDate") %></td>
                            <td>
                                <span class="<%= badgeClass %>" style="display:inline-block; padding: 5px 12px; border-radius: 20px; font-size: 0.8rem; font-weight: 600;">
                                    <%= status %>
                                </span>
                            </td>
                        </tr>
                    <%
                            }
                        } catch (Exception e) {
                            e.printStackTrace();
                        } finally {
                            try { if (rsBook != null) rsBook.close(); } catch (Exception e) {}
                            try { if (psBook != null) psBook.close(); } catch (Exception e) {}
                            try { if (connBook != null) connBook.close(); } catch (Exception e) {}
                        }
                    %>
                    </tbody>
                </table>
            </div>
        </section>

        <!-- ========================================
             EVENT SCHEDULE
        ======================================== -->
        <section class="admin-section" id="schedule" style="margin-bottom: 3rem;">
            <div class="manage-header" style="display:flex; justify-content:space-between; align-items:center; margin-bottom:1.5rem;">
                <h2>Upcoming <span>Schedule</span></h2>
                <div style="display:flex; gap:1rem; align-items:center;">
                    <label style="color:#aaa; font-size:0.9rem;">Show:</label>
                    <select onchange="applyTableLimit('scheduleTable', this)" style="background:#1a1a1a; color:white; border:1px solid #444; padding:6px 12px; border-radius:6px; cursor:pointer;">
                        <option value="10">10 rows</option>
                        <option value="20">20 rows</option>
                        <option value="40">40 rows</option>
                        <option value="all">All</option>
                    </select>
                </div>
            </div>

            <div style="max-height: 380px; overflow-y: auto; border: 1px solid #2a2a2a; border-radius: 8px;">
                <table id="scheduleTable" class="admin-table" style="margin: 0; border: none; border-radius: 0;">
                    <thead>
                        <tr>
                            <th onclick="sortTable('scheduleTable', 0, false)" style="cursor:pointer; user-select:none;">Date <i data-feather="chevrons-vertical" style="width:14px; height:14px; vertical-align:middle; margin-left:4px;"></i></th>
                            <th onclick="sortTable('scheduleTable', 1, false)" style="cursor:pointer; user-select:none;">Event / Package <i data-feather="chevrons-vertical" style="width:14px; height:14px; vertical-align:middle; margin-left:4px;"></i></th>
                            <th onclick="sortTable('scheduleTable', 2, false)" style="cursor:pointer; user-select:none;">Location Address <i data-feather="chevrons-vertical" style="width:14px; height:14px; vertical-align:middle; margin-left:4px;"></i></th>
                        </tr>
                    </thead>
                    <tbody>
                    <%
                        Connection connSched = null;
                        PreparedStatement psSched = null;
                        ResultSet rsSched = null;
                        try {
                            connSched = DBConnection.getConnection();
                            psSched = connSched.prepareStatement(
                                "SELECT b.EventDate, p.PackageName, b.EventAddress " +
                                "FROM booking b " +
                                "JOIN photo_package p ON b.PackageID = p.PackageID " +
                                "WHERE b.StaffID = ? AND b.EventDate >= CURDATE() AND b.BookingStatus = 'CONFIRMED' " +
                                "ORDER BY b.EventDate ASC"
                            );
                            psSched.setInt(1, staffUserID);
                            rsSched = psSched.executeQuery();

                            while (rsSched.next()) {
                                String addr = rsSched.getString("EventAddress");
                                if (addr == null || addr.trim().isEmpty()) addr = "Studio Shoot (LightLab)";
                    %>
                        <tr>
                            <td><%= rsSched.getDate("EventDate") %></td>
                            <td><%= rsSched.getString("PackageName") %></td>
                            <td><%= addr %></td>
                        </tr>
                    <%
                            }
                        } catch (Exception e) {
                            e.printStackTrace();
                        } finally {
                            try { if (rsSched != null) rsSched.close(); } catch (Exception e) {}
                            try { if (psSched != null) psSched.close(); } catch (Exception e) {}
                            try { if (connSched != null) connSched.close(); } catch (Exception e) {}
                        }
                    %>
                    </tbody>
                </table>
            </div>
        </section>

        <!-- ========================================
             CUSTOMER DETAILS
        ======================================== -->
        <section class="admin-section" id="customers" style="margin-bottom: 3rem;">
            <div class="manage-header" style="display:flex; justify-content:space-between; align-items:center; margin-bottom:1.5rem;">
                <h2>Customer <span>Details</span></h2>
                <div style="display:flex; gap:1rem; align-items:center;">
                    <label style="color:#aaa; font-size:0.9rem;">Show:</label>
                    <select onchange="applyTableLimit('customersTable', this)" style="background:#1a1a1a; color:white; border:1px solid #444; padding:6px 12px; border-radius:6px; cursor:pointer;">
                        <option value="10">10 rows</option>
                        <option value="20">20 rows</option>
                        <option value="40">40 rows</option>
                        <option value="all">All</option>
                    </select>
                </div>
            </div>

            <div style="max-height: 380px; overflow-y: auto; border: 1px solid #2a2a2a; border-radius: 8px;">
                <table id="customersTable" class="admin-table" style="margin: 0; border: none; border-radius: 0;">
                    <thead>
                        <tr>
                            <th onclick="sortTable('customersTable', 0, false)" style="cursor:pointer; user-select:none;">Customer <i data-feather="chevrons-vertical" style="width:14px; height:14px; vertical-align:middle; margin-left:4px;"></i></th>
                            <th onclick="sortTable('customersTable', 1, false)" style="cursor:pointer; user-select:none;">Phone <i data-feather="chevrons-vertical" style="width:14px; height:14px; vertical-align:middle; margin-left:4px;"></i></th>
                            <th onclick="sortTable('customersTable', 2, false)" style="cursor:pointer; user-select:none;">Email <i data-feather="chevrons-vertical" style="width:14px; height:14px; vertical-align:middle; margin-left:4px;"></i></th>
                            <th onclick="sortTable('customersTable', 3, false)" style="cursor:pointer; user-select:none;">Assigned Package <i data-feather="chevrons-vertical" style="width:14px; height:14px; vertical-align:middle; margin-left:4px;"></i></th>
                        </tr>
                    </thead>
                    <tbody>
                    <%
                        Connection connCust = null;
                        PreparedStatement psCust = null;
                        ResultSet rsCust = null;
                        try {
                            connCust = DBConnection.getConnection();
                            psCust = connCust.prepareStatement(
                                "SELECT DISTINCT u.FirstName, u.LastName, u.PhoneNumber, u.Email, p.PackageName " +
                                "FROM booking b " +
                                "JOIN users u ON b.CustomerID = u.UserID " +
                                "JOIN photo_package p ON b.PackageID = p.PackageID " +
                                "WHERE b.StaffID = ? " +
                                "ORDER BY u.FirstName ASC"
                            );
                            psCust.setInt(1, staffUserID);
                            rsCust = psCust.executeQuery();

                            while (rsCust.next()) {
                                String phone = rsCust.getString("PhoneNumber");
                                if (phone == null || phone.trim().isEmpty()) phone = "N/A";
                    %>
                        <tr>
                            <td><%= rsCust.getString("FirstName") + " " + rsCust.getString("LastName") %></td>
                            <td><%= phone %></td>
                            <td><%= rsCust.getString("Email") %></td>
                            <td><%= rsCust.getString("PackageName") %></td>
                        </tr>
                    <%
                            }
                        } catch (Exception e) {
                            e.printStackTrace();
                        } finally {
                            try { if (rsCust != null) rsCust.close(); } catch (Exception e) {}
                            try { if (psCust != null) psCust.close(); } catch (Exception e) {}
                            try { if (connCust != null) connCust.close(); } catch (Exception e) {}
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
                    Staff Dashboard

                </p>

            </div>

        </footer>

    </main>
</div>

<script>
    feather.replace();

    // Table view limit function
    function applyTableLimit(tableId, selectEl) {
        const table = document.getElementById(tableId);
        if (!table) return;
        const rows = table.querySelectorAll('tbody tr');
        const limit = selectEl.value === 'all' ? rows.length : parseInt(selectEl.value);

        rows.forEach((row, index) => {
            if (index < limit) {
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
        applyTableLimit('assignedBookingsTable', { value: 10 });
        applyTableLimit('scheduleTable', { value: 10 });
        applyTableLimit('customersTable', { value: 10 });

        // Sidebar active link highlighting and scroll spying logic for staff
        const sidebarLinks = document.querySelectorAll(".sidebar-menu a");
        const sections = [
            document.getElementById("dashboard"),
            document.getElementById("bookings"),
            document.getElementById("schedule"),
            document.getElementById("customers")
        ].filter(Boolean);

        function updateSidebarActive() {
            let activeSectionId = sections.length > 0 ? sections[0].id : "dashboard";

            // At (or very near) the very top of the page, always keep the
            // first section active — even if a later, taller section happens
            // to fill more of the viewport than the short first one does.
            if (window.scrollY > 10) {
                let maxVisible = 0;

                // Otherwise, pick whichever section currently occupies the
                // most visible space in the viewport. This naturally handles
                // short sections, long sections, and end-of-page cases
                // without needing special thresholds or scroll-position hacks.
                sections.forEach(section => {
                    const rect = section.getBoundingClientRect();
                    const visibleTop = Math.max(rect.top, 0);
                    const visibleBottom = Math.min(rect.bottom, window.innerHeight);
                    const visibleHeight = Math.max(0, visibleBottom - visibleTop);

                    if (visibleHeight > maxVisible) {
                        maxVisible = visibleHeight;
                        activeSectionId = section.id;
                    }
                });
            }

            sidebarLinks.forEach(link => {
                const href = link.getAttribute("href");
                if (href === "#" + activeSectionId || href === "staff-dashboard.jsp#" + activeSectionId) {
                    link.classList.add("active");
                } else if (href.startsWith("#") || href.includes("staff-dashboard.jsp#")) {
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
            if (href.startsWith("#") || href.includes("staff-dashboard.jsp#")) {
                link.addEventListener("click", function() {
                    sidebarLinks.forEach(l => {
                        const h = l.getAttribute("href");
                        if (h.startsWith("#") || h.includes("staff-dashboard.jsp#")) {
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