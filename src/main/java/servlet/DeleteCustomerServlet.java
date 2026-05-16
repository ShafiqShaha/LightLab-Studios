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

@WebServlet("/DeleteCustomerServlet")
public class DeleteCustomerServlet extends HttpServlet {

    protected void doGet(
            HttpServletRequest request,
            HttpServletResponse response)
            throws ServletException, IOException {

        int id =
                Integer.parseInt(
                        request.getParameter("id"));

        Connection conn=null;
        PreparedStatement ps=null;

        try{

            conn=
                    DBConnection.getConnection();

            ps=
                    conn.prepareStatement(

                            "DELETE FROM users WHERE UserID=?"

                    );

            ps.setInt(1,id);

            ps.executeUpdate();

        }
        catch(Exception e){

            e.printStackTrace();

        }
        finally{

            try{

                if(ps!=null)
                    ps.close();

                if(conn!=null)
                    conn.close();

            }
            catch(Exception ex){}
        }

        response.sendRedirect(
                "customer-management.jsp");
    }
}