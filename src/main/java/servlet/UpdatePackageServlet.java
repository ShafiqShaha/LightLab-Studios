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
            ps.close();
            conn.close();

            String isAjax = req.getParameter("ajax");
            if ("true".equals(isAjax)) {
                res.setContentType("text/plain");
                res.getWriter().write("success");
            } else {
                res.sendRedirect(
                        "packages.jsp?success=updated"
                );
            }

        } catch (Exception e) {
            e.printStackTrace();
        }
    }
}