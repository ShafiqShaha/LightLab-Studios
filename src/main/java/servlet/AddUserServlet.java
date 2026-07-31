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

@WebServlet("/AddUserServlet")

public class AddUserServlet extends HttpServlet {

    protected void doPost(HttpServletRequest request,
                          HttpServletResponse response)
            throws ServletException, IOException {

        // GET FORM DATA

        String firstName =
                request.getParameter("firstName");

        String lastName =
                request.getParameter("lastName");

        String username =
                request.getParameter("username");

        String email =
                request.getParameter("email");

        String password =
                request.getParameter("password");

        String role =
                request.getParameter("role");

        Connection conn = null;

        PreparedStatement ps = null;

        try {

            conn =
                    DBConnection.getConnection();

            String sql =
                    "INSERT INTO USERS " +
                            "(" +
                            "FirstName, " +
                            "LastName, " +
                            "Username, " +
                            "Email, " +
                            "Password, " +
                            "Role, " +
                            "AccountStatus" +
                            ") " +
                            "VALUES (?, ?, ?, ?, ?, ?, ?)";

            ps =
                    conn.prepareStatement(sql);

            ps.setString(1, firstName);

            ps.setString(2, lastName);

            ps.setString(3, username);

            ps.setString(4, email);

            ps.setString(5, password);

            ps.setString(6, role);

            ps.setString(7, "ACTIVE");

            ps.executeUpdate();

            response.sendRedirect(
                    "manage-users.jsp?success=added"
            );

        } catch(Exception e){

            e.printStackTrace();

        } finally {

            try {

                if(ps != null){

                    ps.close();
                }

            } catch(Exception e){

                e.printStackTrace();
            }

            try {

                if(conn != null){

                    conn.close();
                }

            } catch(Exception e){

                e.printStackTrace();
            }
        }
    }
}

