package controller;

import java.io.IOException;
import java.util.List;
import javax.servlet.ServletException;
import javax.servlet.http.*;
import model.UserDAO;
import model.UserDTO;

public class SearchUsersController extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        try {
            HttpSession session = request.getSession(false);
            UserDTO loginUser = (session != null) ? (UserDTO) session.getAttribute("user") : null;

            if (loginUser == null) {
                response.sendRedirect("login.jsp");
                return;
            }

            if (!"ADMIN".equals(loginUser.getRole())) {
                request.getRequestDispatcher("e403.jsp").forward(request, response);
                return;
            }

            String keyword = request.getParameter("keyword");
            if (keyword == null) {
                keyword = "";
            }

            UserDAO dao = new UserDAO();
            List<UserDTO> list = dao.searchUsers(keyword);

            request.setAttribute("users", list);
            request.getRequestDispatcher("manage_users.jsp").forward(request, response);

        } catch (Exception e) {
            e.printStackTrace();
            request.setAttribute("error", "System error!");
            request.getRequestDispatcher("manage_users.jsp").forward(request, response);
        }
    }
}