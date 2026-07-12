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

@WebServlet("/DisableUserServlet")

public class DisableUserServlet extends HttpServlet {

    protected void doGet(HttpServletRequest request,
                         HttpServletResponse response)
            throws ServletException, IOException {

        String userID =
                request.getParameter("id");

        Connection conn = null;

        PreparedStatement ps = null;

        try {

            conn =
                    DBConnection.getConnection();

            String sql =
                    "UPDATE USERS " +
                            "SET AccountStatus='DISABLED' " +
                            "WHERE UserID=?";

            ps =
                    conn.prepareStatement(sql);

            ps.setInt(1,
                    Integer.parseInt(userID));

            ps.executeUpdate();

            String isAjax = request.getParameter("ajax");
            if ("true".equals(isAjax)) {
                response.setContentType("text/plain");
                response.getWriter().write("success");
            } else {
                response.sendRedirect("manage-users.jsp?success=disabled");
            }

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

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        doGet(request, response);
    }
}