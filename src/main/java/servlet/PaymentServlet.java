package servlet;

import java.io.IOException;
import java.sql.Connection;
import java.sql.PreparedStatement;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;



public class PaymentServlet extends HttpServlet {

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String name = request.getParameter("name");
        String event = request.getParameter("event");
        String amount = request.getParameter("amount");
        String cardNumber = request.getParameter("card-number");
        String expiry = request.getParameter("expiry");
        String cvv = request.getParameter("cvv");

        try {
            Connection con = DBConnection.getConnection();
            PreparedStatement ps = con.prepareStatement(
                    "INSERT INTO payments (name, event, amount, card_number, expiry, cvv) VALUES (?, ?, ?, ?, ?, ?)");

            ps.setString(1, name);
            ps.setString(2, event);
            ps.setString(3, amount);
            ps.setString(4, cardNumber);
            ps.setString(5, expiry);
            ps.setString(6, cvv);

            int i = ps.executeUpdate();
            if (i > 0) {
                response.sendRedirect("success.html");
            } else {
                response.getWriter().println("Payment Failed");
            }

            con.close();
        } catch (Exception e) {
            e.printStackTrace();
            response.getWriter().println("Error: " + e.getMessage());
        }
    }
}
