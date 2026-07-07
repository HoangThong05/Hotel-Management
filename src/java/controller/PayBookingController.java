package controller;

import java.io.IOException;
import javax.servlet.ServletException;
import javax.servlet.http.*;
import model.BookingDAO;
import model.UserDTO;

public class PayBookingController extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        try {
            HttpSession session = request.getSession(false);
            UserDTO user = (session != null) ? (UserDTO) session.getAttribute("user") : null;

            if (user == null) {
                response.sendRedirect("login.jsp");
                return;
            }

            int bookingId = Integer.parseInt(request.getParameter("bookingId"));

            BookingDAO dao = new BookingDAO();
            Integer customerId = dao.getCustomerIdByUserId(user.getUserID());

            if (customerId == null) {
                response.sendRedirect("MyBookingController");
                return;
            }

            dao.payBooking(bookingId, customerId);
            response.sendRedirect("MyBookingController");

        } catch (Exception e) {
            e.printStackTrace();
            response.sendRedirect("MyBookingController");
        }
    }
}