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

import util.DBConnection;

@WebServlet("/RegisterServlet")

public class RegisterServlet extends HttpServlet {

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

        String phoneNumber =
                request.getParameter("phoneNumber");

        String email =
                request.getParameter("email");

        String password =
                request.getParameter("password");

        String confirmPassword =
                request.getParameter("confirmPassword");

        // CHECK PASSWORD MATCH

        if (!password.equals(confirmPassword)) {

            response.sendRedirect(
                    "register.jsp?error=password"
            );

            return;
        }

        Connection conn = null;

        PreparedStatement checkPs = null;

        PreparedStatement insertPs = null;

        ResultSet rs = null;

        try {

            // CONNECT DATABASE

            conn = DBConnection.getConnection();

            // CHECK DUPLICATE USERNAME

            String checkSql =
                    "SELECT * FROM USERS " +
                            "WHERE Username=?";

            checkPs =
                    conn.prepareStatement(checkSql);

            checkPs.setString(1, username);

            rs = checkPs.executeQuery();

            // USERNAME EXISTS

            if (rs.next()) {

                response.sendRedirect(
                        "register.jsp?error=username"
                );

                return;
            }

            // INSERT CUSTOMER ACCOUNT

            String insertSql =
                    "INSERT INTO USERS " +
                            "(FirstName, LastName, Username, PhoneNumber,Email, Password, Role) " +
                            "VALUES (?, ?, ?, ?, ?, ?, ?)";

            insertPs =
                    conn.prepareStatement(insertSql);

            insertPs.setString(1, firstName);

            insertPs.setString(2, lastName);

            insertPs.setString(3, username);

            insertPs.setString(4, phoneNumber);

            insertPs.setString(5, email);

            insertPs.setString(6, password);

            insertPs.setString(7, "CUSTOMER");

            insertPs.executeUpdate();

            // REDIRECT TO CUSTOMER LOGIN
            String packageId = request.getParameter("packageId");
            if (packageId != null && !packageId.trim().isEmpty()) {
                response.sendRedirect(
                        "authentication.jsp?register=success&packageId=" + packageId
                );
            } else {
                response.sendRedirect(
                        "authentication.jsp?register=success"
                );
            }

        } catch (Exception e) {

            response.setContentType("text/html");

            response.getWriter().println(
                    "<h1>Error Occurred</h1>"
            );

            response.getWriter().println(
                    "<pre>" + e.getMessage() + "</pre>"
            );

            e.printStackTrace();

        } finally {

            // CLOSE RESULTSET

            try {

                if (rs != null) {

                    rs.close();
                }

            } catch (Exception e) {

                e.printStackTrace();
            }

            // CLOSE CHECK PREPAREDSTATEMENT

            try {

                if (checkPs != null) {

                    checkPs.close();
                }

            } catch (Exception e) {

                e.printStackTrace();
            }

            // CLOSE INSERT PREPAREDSTATEMENT

            try {

                if (insertPs != null) {

                    insertPs.close();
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