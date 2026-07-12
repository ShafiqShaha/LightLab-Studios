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

@WebServlet("/AddPackageServlet")
public class AddPackageServlet extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest req,
                          HttpServletResponse res)
            throws ServletException, IOException {

        try {
            String name = req.getParameter("name");
            double price = Double.parseDouble(req.getParameter("price"));
            String coverage = req.getParameter("coverage");
            String desc = req.getParameter("desc");
            String status = req.getParameter("status");

            Connection conn = DBConnection.getConnection();

            PreparedStatement ps = conn.prepareStatement(
                    "INSERT INTO photo_package " +
                            "(PackageName, PackagePrice, CoverageTime, PackageDescription, PackageStatus) " +
                            "VALUES (?, ?, ?, ?, ?)"
            );

            ps.setString(1, name);
            ps.setDouble(2, price);
            ps.setString(3, coverage);
            ps.setString(4, desc);
            ps.setString(5, status);

            ps.executeUpdate();

            ps.close();
            conn.close();

            String isAjax = req.getParameter("ajax");
            if ("true".equals(isAjax)) {
                res.setContentType("text/plain");
                res.getWriter().write("success");
            } else {
                res.sendRedirect("packages.jsp");
            }

        } catch (Exception e) {
            e.printStackTrace();
            throw new ServletException(e);
        }
    }
}