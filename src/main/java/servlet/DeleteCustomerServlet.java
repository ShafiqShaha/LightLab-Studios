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

@WebServlet("/DeleteCustomerServlet")
public class DeleteCustomerServlet extends HttpServlet {

    protected void doGet(
            HttpServletRequest request,
            HttpServletResponse response)
            throws ServletException, IOException {

        int id =
                Integer.parseInt(
                        request.getParameter("id"));

        Connection conn=null;
        PreparedStatement psPay=null;
        PreparedStatement psBook=null;
        PreparedStatement psUser=null;

        try{
            conn = DBConnection.getConnection();
            conn.setAutoCommit(false);

            // 1. Delete payments associated with customer bookings
            psPay = conn.prepareStatement("DELETE FROM PAYMENT WHERE BookingID IN (SELECT BookingID FROM BOOKING WHERE CustomerID=?)");
            psPay.setInt(1, id);
            psPay.executeUpdate();

            // 2. Delete bookings associated with customer
            psBook = conn.prepareStatement("DELETE FROM BOOKING WHERE CustomerID=?");
            psBook.setInt(1, id);
            psBook.executeUpdate();

            // 3. Delete user record
            psUser = conn.prepareStatement("DELETE FROM USERS WHERE UserID=?");
            psUser.setInt(1, id);
            psUser.executeUpdate();

            conn.commit();
        }
        catch(Exception e){
            if (conn != null) {
                try { conn.rollback(); } catch(Exception ex) {}
            }
            e.printStackTrace();
        }
        finally{
            try{
                if(psPay!=null) psPay.close();
                if(psBook!=null) psBook.close();
                if(psUser!=null) psUser.close();
                if(conn!=null) conn.close();
            }
            catch(Exception ex){}
        }

        String isAjax = request.getParameter("ajax");
        if ("true".equals(isAjax)) {
            response.setContentType("text/plain");
            response.getWriter().write("success");
        } else {
            response.sendRedirect("customer-management.jsp");
        }
    }

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        doGet(request, response);
    }
}