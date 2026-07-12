package servlet;

import java.io.IOException;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.SQLIntegrityConstraintViolationException;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

import util.DBConnection;

@WebServlet("/DeletePackageServlet")
public class DeletePackageServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest req,
                         HttpServletResponse res)
            throws ServletException, IOException {

        Connection conn = null;
        PreparedStatement psDelete = null;
        PreparedStatement psUpdate = null;

        try {
            int id = Integer.parseInt(req.getParameter("id"));
            conn = DBConnection.getConnection();

            try {
                // Try hard delete first
                psDelete = conn.prepareStatement("DELETE FROM photo_package WHERE PackageID=?");
                psDelete.setInt(1, id);
                int rows = psDelete.executeUpdate();
                System.out.println("Hard deleted package rows: " + rows);
            } catch (SQLIntegrityConstraintViolationException e) {
                System.out.println("FK constraint fails, soft-deleting instead.");
                // Fallback to soft delete
                psUpdate = conn.prepareStatement("UPDATE photo_package SET PackageStatus='UNAVAILABLE' WHERE PackageID=?");
                psUpdate.setInt(1, id);
                int rows = psUpdate.executeUpdate();
                System.out.println("Soft deleted package rows: " + rows);
            }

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
        } finally {
            try { if (psDelete != null) psDelete.close(); } catch (Exception e) {}
            try { if (psUpdate != null) psUpdate.close(); } catch (Exception e) {}
            try { if (conn != null) conn.close(); } catch (Exception e) {}
        }
    }
}