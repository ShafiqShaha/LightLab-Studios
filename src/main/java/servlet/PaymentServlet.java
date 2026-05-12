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

@WebServlet("/PaymentServlet")

public class PaymentServlet extends HttpServlet {

    protected void doPost(HttpServletRequest request,
                          HttpServletResponse response)
            throws ServletException, IOException {

        // GET FORM DATA

        String bookingID =
                request.getParameter("bookingID");

        String paymentAmount =
                request.getParameter("paymentAmount");

        String paymentMethod =
                request.getParameter("paymentMethod");

        Connection conn = null;

        PreparedStatement paymentPs = null;

        PreparedStatement bookingPs = null;

        try {

            // DATABASE CONNECTION

            conn = DBConnection.getConnection();

            // INSERT PAYMENT RECORD

            String paymentSql =
                    "INSERT INTO PAYMENT " +
                            "(" +
                            "BookingID, " +
                            "PaymentAmount, " +
                            "PaymentMethod, " +
                            "PaymentStatus" +
                            ") " +
                            "VALUES (?, ?, ?, ?)";

            paymentPs =
                    conn.prepareStatement(paymentSql);

            paymentPs.setInt(1,
                    Integer.parseInt(bookingID));

            paymentPs.setDouble(2,
                    Double.parseDouble(paymentAmount));

            paymentPs.setString(3,
                    paymentMethod);

            paymentPs.setString(4,
                    "PAID");

            paymentPs.executeUpdate();

            // UPDATE BOOKING STATUS

            String bookingSql =
                    "UPDATE BOOKING " +
                            "SET BookingStatus=? " +
                            "WHERE BookingID=?";

            bookingPs =
                    conn.prepareStatement(bookingSql);

            bookingPs.setString(1,
                    "CONFIRMED");

            bookingPs.setInt(2,
                    Integer.parseInt(bookingID));

            bookingPs.executeUpdate();

            // REDIRECT SUCCESS

            response.sendRedirect(
                    "payment-success.jsp"
            );

        } catch(Exception e) {

            e.printStackTrace();

        } finally {

            // CLOSE PAYMENT PREPAREDSTATEMENT

            try {

                if(paymentPs != null) {

                    paymentPs.close();
                }

            } catch(Exception e) {

                e.printStackTrace();
            }

            // CLOSE BOOKING PREPAREDSTATEMENT

            try {

                if(bookingPs != null) {

                    bookingPs.close();
                }

            } catch(Exception e) {

                e.printStackTrace();
            }

            // CLOSE CONNECTION

            try {

                if(conn != null) {

                    conn.close();
                }

            } catch(Exception e) {

                e.printStackTrace();
            }
        }
    }
}