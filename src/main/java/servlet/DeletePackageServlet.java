package servlet;

import java.sql.Connection;
import java.sql.PreparedStatement;
import javax.servlet.*;
import javax.servlet.http.*;
import javax.servlet.annotation.WebServlet;
import util.DBConnection;

@WebServlet("/DeletePackageServlet")

public class DeletePackageServlet extends HttpServlet {

    protected void doGet(HttpServletRequest req, HttpServletResponse res) {
        try {
            int id = Integer.parseInt(req.getParameter("id"));

            Connection conn = DBConnection.getConnection();

            PreparedStatement ps = conn.prepareStatement(
                    "DELETE FROM photo_package WHERE PackageID=?"
            );

            ps.setInt(1, id);
            ps.executeUpdate();

            res.sendRedirect("packages.jsp");

        } catch (Exception e) {
            e.printStackTrace();
        }
    }
}