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

@WebServlet("/UpdateUserServlet")

public class UpdateUserServlet extends HttpServlet {

    protected void doPost(HttpServletRequest request,
                          HttpServletResponse response)
            throws ServletException, IOException {

        // GET FORM DATA

        String userID =
                request.getParameter("userID");

        String firstName =
                request.getParameter("firstName");

        String lastName =
                request.getParameter("lastName");

        String username =
                request.getParameter("username");

        String email =
                request.getParameter("email");

        String role =
                request.getParameter("role");

        String status =
                request.getParameter("status");

        Connection conn = null;

        PreparedStatement ps = null;

        try {

            conn =
                    DBConnection.getConnection();

            String sql =
                    "UPDATE USERS " +
                            "SET FirstName=?, " +
                            "LastName=?, " +
                            "Username=?, " +
                            "Email=?, " +
                            "Role=?, " +
                            "AccountStatus=? " +
                            "WHERE UserID=?";

            ps =
                    conn.prepareStatement(sql);

            ps.setString(1, firstName);

            ps.setString(2, lastName);

            ps.setString(3, username);

            ps.setString(4, email);

            ps.setString(5, role);

            ps.setString(6, status);

            ps.setInt(7,
                    Integer.parseInt(userID));

            ps.executeUpdate();

            // REDIRECT SUCCESS

            response.sendRedirect(
                    "manage-users.jsp?success=updated"
            );

        } catch(Exception e) {

            e.printStackTrace();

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