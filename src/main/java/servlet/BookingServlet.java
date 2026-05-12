package servlet;

import java.sql.ResultSet;
import java.io.IOException;
import java.sql.Connection;
import java.sql.PreparedStatement;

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

        // SESSION

        HttpSession session =
                request.getSession();

        Integer customerID =
                (Integer) session.getAttribute("userID");

        // CHECK LOGIN

        if (customerID == null) {

            response.sendRedirect(
                    "authentication.jsp"
            );

            return;
        }

        // GET FORM DATA

        String contactName =
                request.getParameter("contactName");

        String contactPhone =
                request.getParameter("contactPhone");

        String contactEmail =
                request.getParameter("contactEmail");

        String packageID =
                request.getParameter("packageID");

        String eventDate =
                request.getParameter("eventDate");

        String eventTime =
                request.getParameter("eventTime");

        String eventAddress =
                request.getParameter("eventAddress");

        String additionalDetails =
                request.getParameter("additionalDetails");

        Connection conn = null;

        PreparedStatement ps = null;
        PreparedStatement countPs = null;

        ResultSet countRs = null;

        try {

            // DATABASE CONNECTION

            conn = DBConnection.getConnection();

            // ========================================
// ROUND ROBIN STAFF ASSIGNMENT
// ========================================

            int assignedStaffID = 2;

/*
    STAFF IDs:

    2 = LLS001
    3 = LLS002
    4 = LLS003
*/

// GET TOTAL BOOKINGS

            String countSql =
                    "SELECT COUNT(*) FROM BOOKING";

            countPs =
                    conn.prepareStatement(countSql);

            countRs =
                    countPs.executeQuery();

            int totalBookings = 0;

            if (countRs.next()) {

                totalBookings =
                        countRs.getInt(1);
            }

            // ROUND ROBIN LOGIC

            int remainder =
                    totalBookings % 3;

            if (remainder == 0) {

                assignedStaffID = 2;
            } else if (remainder == 1) {

                assignedStaffID = 3;
            } else {

                assignedStaffID = 4;
            }
            // INSERT BOOKING

            String sql =
                    "INSERT INTO BOOKING " +
                            "(" +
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
                            "BookingStatus" +
                            ") " +
                            "VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?)";

            ps = conn.prepareStatement(sql);

            ps.setInt(1, customerID);

            ps.setInt(2, assignedStaffID);

            ps.setInt(3,
                    Integer.parseInt(packageID));

            ps.setString(4, contactName);

            ps.setString(5, contactPhone);

            ps.setString(6, contactEmail);

            ps.setString(7, eventDate);

            ps.setString(8, eventTime);

            ps.setString(9, eventAddress);

            ps.setString(10, additionalDetails);

            ps.setString(11, "PENDING");

            // EXECUTE INSERT

            ps.executeUpdate();

            // REDIRECT SUCCESS

            response.sendRedirect(
                    "customer-dashboard.jsp?booking=success#booking"
            );

        } catch (Exception e) {

            e.printStackTrace();

            response.setContentType("text/html");

            response.getWriter().println(
                    "<h2 style='color:red;'>BOOKING ERROR</h2>"
            );

            response.getWriter().println(
                    "<p>" + e.getMessage() + "</p>"
            );

        } finally {
// CLOSE COUNT RESULTSET

            try {

                if (countRs != null) {

                    countRs.close();
                }

            } catch (Exception e) {

                e.printStackTrace();
            }

// CLOSE COUNT PREPAREDSTATEMENT

            try {

                if (countPs != null) {

                    countPs.close();
                }

            } catch (Exception e) {

                e.printStackTrace();
            }

            // CLOSE PREPAREDSTATEMENT

            try {

                if (ps != null) {

                    ps.close();
                }

            } catch (Exception e) {

                e.printStackTrace();
            }

            // CLOSE CONNECTION

            try {

                if (conn != null) {

                    conn.close();
                }

            } catch (Exception e) {

                e.printStackTrace();
            }
        }
    }
}