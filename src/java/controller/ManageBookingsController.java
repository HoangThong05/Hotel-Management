package controller;

import java.io.IOException;
import javax.servlet.*;
import javax.servlet.http.*;
import model.BookingDAO;
import model.UserDTO;

public class ManageBookingsController extends HttpServlet {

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

            String role = user.getRole();
            if (!"MANAGER".equals(role) && !"STAFF".equals(role) && !"ADMIN".equals(role)) {
                request.getRequestDispatcher("e403.jsp").forward(request, response);
                return;
            }

            BookingDAO dao = new BookingDAO();
            request.setAttribute("bookings", dao.listAllBookingsForManager());
            request.getRequestDispatcher("manage_bookings.jsp").forward(request, response);

        } catch (Exception e) {
            e.printStackTrace();
            request.setAttribute("error", "System error!");
            request.getRequestDispatcher("manager.jsp").forward(request, response);
        }
    }
}