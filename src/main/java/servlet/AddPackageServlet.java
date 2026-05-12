package servlet;

import java.io.IOException;
import java.sql.Connection;
import java.sql.PreparedStatement;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import util.DBConnection;

@WebServlet("/AddPackageServlet")

public class AddPackageServlet extends HttpServlet {

    protected void doPost(HttpServletRequest req, HttpServletResponse res) {
        try {
            String name = req.getParameter("name");
            double price = Double.parseDouble(req.getParameter("price"));
            String coverage = req.getParameter("coverage");
            String desc = req.getParameter("desc");
            String status = req.getParameter("status");

            Connection conn = DBConnection.getConnection();

            PreparedStatement ps = conn.prepareStatement(
                    "INSERT INTO photo_package (PackageName, PackagePrice, CoverageTime, PackageDescription, PackageStatus) VALUES (?, ?, ?, ?, ?)"
            );

            ps.setString(1, name);
            ps.setDouble(2, price);
            ps.setString(3, coverage);
            ps.setString(4, desc);
            ps.setString(5, status);

            ps.executeUpdate();

            res.sendRedirect("packages.jsp");

        } catch (Exception e) {
            e.printStackTrace();
        }
    }
}