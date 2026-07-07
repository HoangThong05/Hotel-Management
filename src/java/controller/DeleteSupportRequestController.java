package controller;

import java.io.IOException;
import javax.servlet.ServletException;
import javax.servlet.http.*;
import model.SupportDAO;
import model.UserDTO;

public class DeleteSupportRequestController extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        request.setCharacterEncoding("UTF-8");
        try {
            HttpSession session = request.getSession(false);
            UserDTO user = (session != null) ? (UserDTO) session.getAttribute("user") : null;
            if (user == null) {
                response.setContentType("text/html;charset=UTF-8");
                response.getWriter().write("<html><body></body></html>");
                return;
            }

            int requestID = Integer.parseInt(request.getParameter("requestID"));
            SupportDAO dao = new SupportDAO();
            dao.deleteRequest(requestID);

        } catch (Exception e) {
            e.printStackTrace();
        }

        // Trả trang trắng cho iframe
        response.setContentType("text/html;charset=UTF-8");
        response.getWriter().write("<html><body></body></html>");
    }

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        doPost(request, response);
    }
}