package servlet;

import java.sql.Connection;
import java.sql.PreparedStatement;
import javax.servlet.*;
import javax.servlet.http.*;
import javax.servlet.annotation.WebServlet;
import util.DBConnection;

@WebServlet("/UpdatePackageServlet")

public class UpdatePackageServlet extends HttpServlet {

    protected void doPost(HttpServletRequest req, HttpServletResponse res) {
        try {
            int id = Integer.parseInt(req.getParameter("id"));
            String name = req.getParameter("name");
            double price = Double.parseDouble(req.getParameter("price"));
            String coverage = req.getParameter("coverage");
            String desc = req.getParameter("desc");
            String status = req.getParameter("status");

            Connection conn = DBConnection.getConnection();

            PreparedStatement ps = conn.prepareStatement(
                    "UPDATE photo_package SET PackageName=?, PackagePrice=?, CoverageTime=?, PackageDescription=?, PackageStatus=? WHERE PackageID=?"
            );

            ps.setString(1, name);
            ps.setDouble(2, price);
            ps.setString(3, coverage);
            ps.setString(4, desc);
            ps.setString(5, status);
            ps.setInt(6, id);

            ps.executeUpdate();

            res.sendRedirect("packages.jsp");

        } catch (Exception e) {
            e.printStackTrace();
        }
    }
}