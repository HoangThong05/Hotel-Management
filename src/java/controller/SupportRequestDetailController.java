package controller;

import java.io.IOException;
import javax.servlet.ServletException;
import javax.servlet.http.*;
import model.UserDTO;

public class SupportRequestDetailController extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        // Tất cả detail đã tích hợp vào my_support_requests.jsp
        // Redirect về đó và auto-open card
        try {
            HttpSession session = request.getSession(false);
            UserDTO user = (session != null) ? (UserDTO) session.getAttribute("user") : null;
            if (user == null) { response.sendRedirect("login.jsp"); return; }

            String requestID = request.getParameter("requestID");
            if (requestID != null) {
                response.sendRedirect("MainController?action=mySupportRequests&openCard=" + requestID);
            } else {
                response.sendRedirect("MainController?action=mySupportRequests");
            }
        } catch (Exception e) {
            response.sendRedirect("MainController?action=mySupportRequests");
        }
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        doGet(request, response);
    }
}