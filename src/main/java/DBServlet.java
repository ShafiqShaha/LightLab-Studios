//import jakarta.servlet.*;
//import jakarta.servlet.http.*;
//import jakarta.servlet.annotation.WebServlet;
//import java.io.*;
//import java.sql.*;
//
//@WebServlet("/photography_db")
//public class DBServlet extends HttpServlet {
//
//    protected void doGet(HttpServletRequest request, HttpServletResponse response)
//            throws IOException {
//
//        response.setContentType("text/html");
//        PrintWriter out = response.getWriter();
//
//        try {
//            Class.forName("com.mysql.cj.jdbc.Driver");
//
//            Connection conn = DriverManager.getConnection(
//                    "jdbc:mysql://localhost:3306/photography_db",
//                    "root",
//                    "rootpasswordsendiri"
//            );
//
//            Statement stmt = conn.createStatement();
//            ResultSet rs = stmt.executeQuery("SELECT * FROM customer");
//
//            out.println("<h2>DB Connected ✅</h2>");
//
//            while (rs.next()) {
//                out.println(rs.getInt("CustID") + " - " + rs.getString("CustName") + "<br>");
//            }
//
//            conn.close();
//
//        } catch (Exception e) {
//            out.println("Error: " + e.getMessage());
//        }
//    }
//}