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

@WebServlet("/LoginServlet")

public class LoginServlet extends HttpServlet {

    protected void doPost(HttpServletRequest request,
                          HttpServletResponse response)
            throws ServletException, IOException {

        String username =
                request.getParameter("username");

        String password =
                request.getParameter("password");

        Connection conn = null;

        PreparedStatement ps = null;

        ResultSet rs = null;

        try {

            conn =
                    DBConnection.getConnection();

            String sql =
                    "SELECT * FROM USERS " +
                            "WHERE Username=? " +
                            "AND Password=? " +
                            "AND AccountStatus='ACTIVE'";

            ps =
                    conn.prepareStatement(sql);

            ps.setString(1, username);

            ps.setString(2, password);

            rs =
                    ps.executeQuery();

            if(rs.next()) {

                HttpSession session =
                        request.getSession();

                session.setAttribute(
                        "userID",
                        rs.getInt("UserID")
                );

                session.setAttribute(
                        "username",
                        rs.getString("Username")
                );

                session.setAttribute(
                        "firstName",
                        rs.getString("FirstName")
                );

                session.setAttribute(
                        "fullName",
                        rs.getString("FirstName")
                                + " " +
                                rs.getString("LastName")
                );

                session.setAttribute(
                        "role",
                        rs.getString("Role")
                );

                String role =
                        rs.getString("Role");

                if(role.equals("ADMIN")) {

                    response.sendRedirect(
                            "admin-dashboard.jsp"
                    );

                }
                else if(role.equals("STAFF")) {

                    response.sendRedirect(
                            "staff-dashboard.jsp"
                    );

                }
                else {

                    response.sendRedirect(
                            "customer-dashboard.jsp"
                    );
                }

            } else {

                response.sendRedirect(
                        "authentication.jsp?error=1"
                );
            }

        } catch(Exception e) {

            e.printStackTrace();
        }
        finally {

            try {

                if(rs != null) {

                    rs.close();
                }

            } catch(Exception e) {

                e.printStackTrace();
            }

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