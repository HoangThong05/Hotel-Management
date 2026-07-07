package controller;

import java.io.IOException;
import java.util.List;
import javax.servlet.ServletException;
import javax.servlet.http.*;
import model.DestinationDAO;
import model.DestinationDTO;
import model.UserDTO;

public class HomeController extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        try {
            HttpSession session = request.getSession(false);
            UserDTO user = (session != null) ? (UserDTO) session.getAttribute("user") : null;

            if (user != null) {
                String role = user.getRole();

                if ("ADMIN".equals(role)) {
                    response.sendRedirect("MainController?action=adminDashboard");
                    return;
                } else if ("MANAGER".equals(role)) {
                    response.sendRedirect("manager.jsp");
                    return;
                } else if ("STAFF".equals(role)) {
                    response.sendRedirect("staff.jsp");
                    return;
                }
            }

            DestinationDAO dao = new DestinationDAO();
            List<DestinationDTO> destinations = dao.getAllDestinations();
            request.setAttribute("DESTINATION_LIST", destinations);

            request.getRequestDispatcher("index.jsp").forward(request, response);

        } catch (Exception e) {
            e.printStackTrace();
            request.setAttribute("error", "System error!");
            request.getRequestDispatcher("index.jsp").forward(request, response);
        }
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        doGet(request, response);
    }
}