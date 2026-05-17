<%@ page contentType="text/html;charset=UTF-8" %>

<%
String role = (String) session.getAttribute("role");

if (role == null || !role.equals("ADMIN")) {
    response.sendRedirect("authentication.jsp");
    return;
}
%>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Add Package</title>

    <!-- CSS -->
    <link href="https://fonts.googleapis.com/css2?family=Poppins&display=swap" rel="stylesheet">
    <link rel="stylesheet" href="<%= request.getContextPath() %>/css/style.css">
</head>

<body>

<div class="admin-container">

    <!-- SIDEBAR -->
    <aside class="sidebar">
        <div class="sidebar-logo">
            <h2>LightLab</h2>
        </div>
    </aside>

    <!-- MAIN -->
    <main class="admin-main">

        <!-- TOPBAR -->
        <div class="admin-topbar"
             style="display:flex; justify-content:space-between; align-items:center; margin-bottom:1.5rem;">

            <h1>Add New Package</h1>

            <a href="packages.jsp" class="nav-btn">
                ← Back
            </a>

        </div>

        <!-- FORM -->
        <div class="admin-section">

            <form class="booking-form" action="AddPackageServlet" method="post">

                <!-- NAME -->
                <div class="input-box">
                    <label>Package Name</label>
                    <input type="text" name="name" required>
                </div>

                <!-- PRICE -->
                <div class="input-box">
                    <label>Price (RM)</label>
                    <input type="number" step="0.01" name="price" required>
                </div>

                <!-- COVERAGE -->
                <div class="input-box">
                    <label>Coverage Time</label>
                    <input type="text" name="coverage" placeholder="e.g. 12 Hours" required>
                </div>

                <!-- DESCRIPTION -->
                <div class="input-box full-width">
                    <label>Description</label>
                    <textarea name="desc" required></textarea>
                </div>

                <!-- STATUS -->
                <div class="input-box">
                    <label>Status</label>
                    <select name="status">
                        <option value="AVAILABLE">AVAILABLE</option>
                        <option value="UNAVAILABLE">UNAVAILABLE</option>
                    </select>
                </div>

                <!-- BUTTON -->
                <div class="full-width">
                    <button type="submit" class="submit-btn">
                        + Add Package
                    </button>
                </div>

            </form>

        </div>

    </main>

</div>

</body>
</html>