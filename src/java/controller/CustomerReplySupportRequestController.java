package controller;

import java.io.IOException;
import javax.servlet.ServletException;
import javax.servlet.http.*;
import model.SupportDAO;
import model.SupportRequestDTO;
import model.UserDTO;

public class CustomerReplySupportRequestController extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        request.setCharacterEncoding("UTF-8");

        try {
            HttpSession session = request.getSession(false);
            UserDTO user = (session != null) ? (UserDTO) session.getAttribute("user") : null;

            if (user == null) {
                // Trả trang trắng — iframe sẽ load xong và JS xử lý
                response.setContentType("text/html;charset=UTF-8");
                response.getWriter().write("<html><body></body></html>");
                return;
            }

            int requestID = Integer.parseInt(request.getParameter("requestID"));
            String replyMessage = request.getParameter("replyMessage");

            if (replyMessage == null || replyMessage.trim().isEmpty()) {
                response.setContentType("text/html;charset=UTF-8");
                response.getWriter().write("<html><body></body></html>");
                return;
            }

            SupportDAO dao = new SupportDAO();
            SupportRequestDTO supportRequest = dao.getSupportRequestByIdAndUserId(requestID, user.getUserID());

            if (supportRequest == null) {
                response.setContentType("text/html;charset=UTF-8");
                response.getWriter().write("<html><body></body></html>");
                return;
            }

            dao.addReply(requestID, user.getUserID(), replyMessage.trim());

            // Nếu request đã resolved/closed → mở lại IN_PROGRESS
            if ("RESOLVED".equalsIgnoreCase(supportRequest.getStatus())
                    || "CLOSED".equalsIgnoreCase(supportRequest.getStatus())) {
                dao.updateRequestStatus(requestID, "IN_PROGRESS");
            }

        } catch (Exception e) {
            e.printStackTrace();
        }

        // Trả trang trắng để iframe load xong → JS trang cha biết submit xong
        response.setContentType("text/html;charset=UTF-8");
        response.getWriter().write("<html><body></body></html>");
    }
}