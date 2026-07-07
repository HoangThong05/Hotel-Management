package controller;

import java.io.IOException;
import javax.servlet.ServletException;
import javax.servlet.http.*;
import model.AdminDAO;
import model.UserDTO;

public class AdminDashboardController extends HttpServlet {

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

            if (!"ADMIN".equals(user.getRole())) {
                request.getRequestDispatcher("e403.jsp").forward(request, response);
                return;
            }

            AdminDAO dao = new AdminDAO();

            request.setAttribute("totalUsers", dao.countUsers());
            request.setAttribute("totalBookings", dao.countBookings());
            request.setAttribute("totalCustomers", dao.countCustomers());
            request.setAttribute("totalManagers", dao.countManagers());
            request.setAttribute("totalStaff", dao.countStaff());

            request.getRequestDispatcher("admin.jsp").forward(request, response);

        } catch (Exception e) {
            e.printStackTrace();
            request.setAttribute("error", "System error!");
            request.getRequestDispatcher("admin.jsp").forward(request, response);
        }
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        doGet(request, response);
    }
}