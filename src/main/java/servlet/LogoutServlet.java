package servlet;

import java.io.IOException;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

@WebServlet("/LogoutServlet")

public class LogoutServlet extends HttpServlet {

    protected void doGet(HttpServletRequest request,
                         HttpServletResponse response)
            throws ServletException, IOException {

        // GET CURRENT SESSION

        HttpSession session =
                request.getSession(false);

        // INVALIDATE SESSION

        if(session != null) {

            session.invalidate();
        }

        // REDIRECT TO HOMEPAGE

        response.sendRedirect("index.jsp");
    }
}