package servlet;

import java.io.IOException;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

import util.DBConnection;

@WebServlet("/BookingServlet")
public class BookingServlet extends HttpServlet {

    protected void doPost(HttpServletRequest request,
                          HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession();

        Integer customerID =
                (Integer) session.getAttribute("userID");

        // CHECK LOGIN
        if (customerID == null) {
            response.sendRedirect("authentication.jsp");
            return;
        }

        // GET FORM DATA
        String contactName = request.getParameter("contactName");
        // VALIDATE CONTACT NAME

        if (!contactName.matches("[A-Za-z\\s'-]+")) {

            response.sendRedirect(
                    "customer-dashboard.jsp?error=invalidname#booking"
            );

            return;
        }
        String contactPhone = request.getParameter("contactPhone");
        String contactEmail = request.getParameter("contactEmail");
        String packageID = request.getParameter("packageID");
        String eventDate = request.getParameter("eventDate");
        String eventTime = request.getParameter("eventTime");
        String eventAddress = request.getParameter("eventAddress");
        String additionalDetails = request.getParameter("additionalDetails");

        Connection conn = null;
        PreparedStatement ps = null;
        PreparedStatement countPs = null;
        PreparedStatement pricePs = null;

        ResultSet countRs = null;
        ResultSet priceRs = null;

        try {

            conn = DBConnection.getConnection();

            // ========================================
            // DYNAMIC ROUND ROBIN STAFF ASSIGNMENT
            // ========================================

            int assignedStaffID = -1;

            PreparedStatement staffPs = conn.prepareStatement("SELECT UserID FROM USERS WHERE Role='STAFF' ORDER BY UserID");
            ResultSet staffRs = staffPs.executeQuery();
            java.util.List<Integer> staffIds = new java.util.ArrayList<>();
            while (staffRs.next()) {
                staffIds.add(staffRs.getInt("UserID"));
            }
            staffRs.close();
            staffPs.close();

            if (!staffIds.isEmpty()) {
                String countSql = "SELECT COUNT(*) FROM BOOKING";
                countPs = conn.prepareStatement(countSql);
                countRs = countPs.executeQuery();

                int totalBookings = 0;
                if (countRs.next()) {
                    totalBookings = countRs.getInt(1);
                }
                int staffIndex = totalBookings % staffIds.size();
                assignedStaffID = staffIds.get(staffIndex);
            }

            // ========================================
            // GET PACKAGE PRICE (🔥 FIX)
            // ========================================

            double totalPrice = 0;

            String priceSql =
                    "SELECT PackagePrice FROM photo_package WHERE PackageID=?";

            pricePs = conn.prepareStatement(priceSql);
            pricePs.setInt(1, Integer.parseInt(packageID));

            priceRs = pricePs.executeQuery();

            if (priceRs.next()) {
                totalPrice = priceRs.getDouble("PackagePrice");
            }

            // ========================================
            // INSERT BOOKING (🔥 FIXED)
            // ========================================

            String sql =
                    "INSERT INTO BOOKING (" +
                            "CustomerID, " +
                            "StaffID, " +
                            "PackageID, " +
                            "ContactName, " +
                            "ContactPhone, " +
                            "ContactEmail, " +
                            "EventDate, " +
                            "EventTime, " +
                            "EventAddress, " +
                            "AdditionalDetails, " +
                            "TotalPrice, " +        // ✅ ADDED
                            "BookingStatus" +
                            ") VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?)";

            ps = conn.prepareStatement(sql);

            ps.setInt(1, customerID);
            if (assignedStaffID == -1) {
                ps.setNull(2, java.sql.Types.INTEGER);
            } else {
                ps.setInt(2, assignedStaffID);
            }
            ps.setInt(3, Integer.parseInt(packageID));
            ps.setString(4, contactName);
            ps.setString(5, contactPhone);
            ps.setString(6, contactEmail);

            // ✅ FIXED DATE & TIME
            ps.setDate(7, java.sql.Date.valueOf(eventDate));
            ps.setTime(8, java.sql.Time.valueOf(eventTime + ":00"));

            ps.setString(9, eventAddress);
            ps.setString(10, additionalDetails);

            // ✅ THIS FIXES RM 0.0
            ps.setDouble(11, totalPrice);

            ps.setString(12, "PENDING");

            ps.executeUpdate();

            // REDIRECT SUCCESS
            String isAjax = request.getParameter("ajax");
            if ("true".equals(isAjax)) {
                response.setContentType("text/plain");
                response.getWriter().write("success");
            } else {
                response.sendRedirect(
                        "customer-dashboard.jsp?booking=success#booking"
                );
            }

        } catch (Exception e) {

            e.printStackTrace();

            response.setContentType("text/html");
            response.getWriter().println("<h2 style='color:red;'>BOOKING ERROR</h2>");
            response.getWriter().println("<p>" + e.getMessage() + "</p>");

        } finally {

            try { if (priceRs != null) priceRs.close(); } catch (Exception e) {}
            try { if (pricePs != null) pricePs.close(); } catch (Exception e) {}
            try { if (countRs != null) countRs.close(); } catch (Exception e) {}
            try { if (countPs != null) countPs.close(); } catch (Exception e) {}
            try { if (ps != null) ps.close(); } catch (Exception e) {}
            try { if (conn != null) conn.close(); } catch (Exception e) {}

        }
    }
}