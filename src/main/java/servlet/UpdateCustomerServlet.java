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

@WebServlet("/UpdateCustomerServlet")
public class UpdateCustomerServlet extends HttpServlet {

    protected void doPost(HttpServletRequest request,
                          HttpServletResponse response)
            throws ServletException, IOException {

        // GET FORM DATA
        String id = request.getParameter("id");
        String firstName = request.getParameter("firstName");
        String lastName = request.getParameter("lastName");
        String email = request.getParameter("email");
        String phone = request.getParameter("phone");
        String status = request.getParameter("status");
        String password = request.getParameter("password");

        if (phone != null) {
            phone = phone.trim();
        }
        if (phone == null || !phone.matches("^0[0-9]{9}$")) {
            response.sendRedirect("customer-management.jsp?error=" + java.net.URLEncoder.encode("Phone number must be exactly 10 digits following Malaysian format (e.g. 0123456789)", "UTF-8"));
            return;
        }

        Connection conn = null;
        PreparedStatement ps = null;

        try {
            conn = DBConnection.getConnection();

            boolean updatePass = (password != null && !password.trim().isEmpty());
            String sql = "";
            if (updatePass) {
                sql = "UPDATE USERS " +
                      "SET FirstName=?, " +
                      "LastName=?, " +
                      "Email=?, " +
                      "PhoneNumber=?, " +
                      "AccountStatus=?, " +
                      "Password=? " +
                      "WHERE UserID=?";
            } else {
                sql = "UPDATE USERS " +
                      "SET FirstName=?, " +
                      "LastName=?, " +
                      "Email=?, " +
                      "PhoneNumber=?, " +
                      "AccountStatus=? " +
                      "WHERE UserID=?";
            }

            ps = conn.prepareStatement(sql);
            ps.setString(1, firstName);
            ps.setString(2, lastName);
            ps.setString(3, email);
            ps.setString(4, phone);
            ps.setString(5, status);
            if (updatePass) {
                ps.setString(6, password.trim());
                ps.setInt(7, Integer.parseInt(id));
            } else {
                ps.setInt(6, Integer.parseInt(id));
            }

            ps.executeUpdate();

            // REDIRECT SUCCESS
            response.sendRedirect("customer-management.jsp?success=updated");

        } catch(Exception e) {
            e.printStackTrace();
            response.sendRedirect("customer-management.jsp?error=" + java.net.URLEncoder.encode(e.getMessage(), "UTF-8"));
        } finally {
            try {
                if(ps != null) {
                    ps.close();
                }
            } catch(Exception e) {
                e.printStackTrace();
            }
            try {
                if(conn != null) {
                    conn.close();
                }
            } catch(Exception e) {
                e.printStackTrace();
            }
        }
    }
}
