package controller;

import java.io.IOException;
import java.util.List;
import java.util.Map;
import javax.servlet.ServletException;
import javax.servlet.http.*;
import model.BookingDAO;
import model.UserDTO;

public class ViewBookingsStaffController extends HttpServlet {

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
            if (!"STAFF".equalsIgnoreCase(role) && !"ADMIN".equalsIgnoreCase(role)) {
                response.sendRedirect("MainController?action=home");
                return;
            }

            BookingDAO dao = new BookingDAO();
            List<Map<String, Object>> bookings = dao.listAllBookingsForStaff();
            request.setAttribute("bookings", bookings);
            request.getRequestDispatcher("view_bookings_staff.jsp").forward(request, response);

        } catch (Exception e) {
            e.printStackTrace();
            request.setAttribute("error", "Lỗi hệ thống: " + e.getMessage());
            request.getRequestDispatcher("view_bookings_staff.jsp").forward(request, response);
        }
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        doGet(request, response);
    }
}