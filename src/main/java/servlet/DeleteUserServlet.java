package servlet;

import java.io.IOException;
import java.sql.Connection;
import java.sql.PreparedStatement;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import util.DBConnection;

@WebServlet("/DeleteUserServlet")
public class DeleteUserServlet extends HttpServlet {
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        int id = Integer.parseInt(request.getParameter("id"));

        Connection conn = null;
        PreparedStatement psStaffBookings = null;
        PreparedStatement psPay = null;
        PreparedStatement psBook = null;
        PreparedStatement psUser = null;

        try {
            conn = DBConnection.getConnection();
            conn.setAutoCommit(false);

            // 1. If user is staff, set staff ID in bookings to null
            psStaffBookings = conn.prepareStatement("UPDATE BOOKING SET StaffID = NULL WHERE StaffID = ?");
            psStaffBookings.setInt(1, id);
            psStaffBookings.executeUpdate();

            // 2. If user is customer, delete payments and bookings
            psPay = conn.prepareStatement("DELETE FROM PAYMENT WHERE BookingID IN (SELECT BookingID FROM BOOKING WHERE CustomerID=?)");
            psPay.setInt(1, id);
            psPay.executeUpdate();

            psBook = conn.prepareStatement("DELETE FROM BOOKING WHERE CustomerID=?");
            psBook.setInt(1, id);
            psBook.executeUpdate();

            // 3. Delete the user
            psUser = conn.prepareStatement("DELETE FROM USERS WHERE UserID = ?");
            psUser.setInt(1, id);
            psUser.executeUpdate();

            conn.commit();
        } catch (Exception e) {
            if (conn != null) {
                try { conn.rollback(); } catch(Exception ex) {}
            }
            e.printStackTrace();
        } finally {
            try {
                if (psStaffBookings != null) psStaffBookings.close();
                if (psPay != null) psPay.close();
                if (psBook != null) psBook.close();
                if (psUser != null) psUser.close();
                if (conn != null) conn.close();
            } catch (Exception ex) {}
        }

        String isAjax = request.getParameter("ajax");
        if ("true".equals(isAjax)) {
            response.setContentType("text/plain");
            response.getWriter().write("success");
        } else {
            response.sendRedirect("manage-users.jsp");
        }
    }

    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        doPost(request, response);
    }
}
