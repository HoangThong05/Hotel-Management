package controller;

import java.io.IOException;
import javax.servlet.*;
import javax.servlet.http.*;
import model.BookingDAO;
import model.UserDTO;

public class MyBookingsController extends HttpServlet {
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        try {
            HttpSession session = request.getSession(false);
            UserDTO user = (session != null) ? (UserDTO) session.getAttribute("user") : null;

            if (user == null) {
                response.sendRedirect("login.jsp");
                return;
            }

            BookingDAO dao = new BookingDAO();
            Integer customerId = dao.getCustomerIdByUserId(user.getUserID());

            request.setAttribute("bookings", dao.listMyBookings(customerId));
            request.getRequestDispatcher("my_bookings.jsp").forward(request, response);

        } catch (Exception e) {
            e.printStackTrace();
            request.setAttribute("error", "System error!");
            request.getRequestDispatcher("welcome.jsp").forward(request, response);
        }
    }
}