package controller;

import java.io.IOException;
import java.util.List;
import javax.servlet.ServletException;
import javax.servlet.http.*;
import model.UserDAO;
import model.UserDTO;

public class ManageUsersController extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        try {
            HttpSession session = request.getSession(false);
            UserDTO loginUser = (session != null) ? (UserDTO) session.getAttribute("user") : null;

            if (loginUser == null) {
                response.sendRedirect("login.jsp");
                return;
            }

            if (!"ADMIN".equalsIgnoreCase(loginUser.getRole())) {
                request.getRequestDispatcher("e403.jsp").forward(request, response);
                return;
            }

            UserDAO dao = new UserDAO();
            List<UserDTO> users = dao.getAllUsers();

            request.setAttribute("users", users);
            request.getRequestDispatcher("manage_users.jsp").forward(request, response);

        } catch (Exception e) {
            e.printStackTrace();
            request.setAttribute("error", "System error: " + e.getMessage());
            request.getRequestDispatcher("manage_users.jsp").forward(request, response);
        }
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        doGet(request, response);
    }
}