package servlet;

import java.io.IOException;
import java.sql.Connection;
import java.sql.PreparedStatement;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

import util.DBConnection;

@WebServlet("/DeleteUserServlet")
public class DeleteUserServlet extends HttpServlet {
    
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String idParam = request.getParameter("id");
        String isAjax = request.getParameter("ajax");
        boolean success = false;
        String errorMessage = "";

        if (idParam != null && !idParam.trim().isEmpty()) {
            int id = Integer.parseInt(idParam);
            Connection conn = null;
            PreparedStatement psStaffBookings = null;
            PreparedStatement psPay = null;
            PreparedStatement psBook = null;
            PreparedStatement psUser = null;

            try {
                conn = DBConnection.getConnection();
                conn.setAutoCommit(false);

                // 1. Unassign staff from bookings
                psStaffBookings = conn.prepareStatement("UPDATE BOOKING SET StaffID = NULL WHERE StaffID = ?");
                psStaffBookings.setInt(1, id);
                psStaffBookings.executeUpdate();

                // 2. Delete customer payments & bookings if customer
                psPay = conn.prepareStatement("DELETE FROM PAYMENT WHERE BookingID IN (SELECT BookingID FROM BOOKING WHERE CustomerID=?)");
                psPay.setInt(1, id);
                psPay.executeUpdate();

                psBook = conn.prepareStatement("DELETE FROM BOOKING WHERE CustomerID=?");
                psBook.setInt(1, id);
                psBook.executeUpdate();

                // 3. Delete user record
                psUser = conn.prepareStatement("DELETE FROM USERS WHERE UserID = ?");
                psUser.setInt(1, id);
                psUser.executeUpdate();

                conn.commit();
                success = true;
            } catch (Exception e) {
                if (conn != null) {
                    try { conn.rollback(); } catch(Exception ex) {}
                }
                e.printStackTrace();
                errorMessage = e.getMessage();
            } finally {
                try {
                    if (psStaffBookings != null) psStaffBookings.close();
                    if (psPay != null) psPay.close();
                    if (psBook != null) psBook.close();
                    if (psUser != null) psUser.close();
                    if (conn != null) conn.close();
                } catch (Exception ex) {}
            }
        }

        // Return proper response
        if ("true".equals(isAjax)) {
            response.setContentType("text/plain");
            if (success) {
                response.getWriter().write("success");
            } else {
                response.getWriter().write("error: " + (errorMessage.isEmpty() ? "Failed to delete user" : errorMessage));
            }
        } else {
            response.sendRedirect("manage-users.jsp" + (success ? "?success=deleted" : "?error=delete_failed"));
        }
    }

    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        doPost(request, response);
    }
}
