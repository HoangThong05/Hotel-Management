package controller;

import java.io.IOException;
import java.util.List;
import javax.servlet.ServletException;
import javax.servlet.http.*;
import model.SupportDAO;
import model.SupportReplyDTO;
import model.SupportRequestDTO;
import model.UserDTO;

public class ReplySupportRequestController extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        try {
            HttpSession session = request.getSession(false);
            UserDTO user = (session != null) ? (UserDTO) session.getAttribute("user") : null;
            if (user == null) { response.sendRedirect("login.jsp"); return; }

            int requestID = Integer.parseInt(request.getParameter("requestID"));
            SupportDAO dao = new SupportDAO();
            SupportRequestDTO supportRequest = dao.getSupportRequestById(requestID);
            List<SupportReplyDTO> replies = dao.getRepliesByRequestId(requestID);
            request.setAttribute("supportRequest", supportRequest);
            request.setAttribute("replies", replies);
            request.getRequestDispatcher("reply_support_request.jsp").forward(request, response);

        } catch (Exception e) {
            e.printStackTrace();
            response.sendRedirect("MainController?action=viewSupportRequests");
        }
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        request.setCharacterEncoding("UTF-8");
        try {
            HttpSession session = request.getSession(false);
            UserDTO staff = (session != null) ? (UserDTO) session.getAttribute("user") : null;
            if (staff == null) {
                response.setContentType("text/html;charset=UTF-8");
                response.getWriter().write("<html><body></body></html>");
                return;
            }

            int requestID   = Integer.parseInt(request.getParameter("requestID"));
            String replyMsg = request.getParameter("replyMessage");
            String status   = request.getParameter("status");
            String priority = request.getParameter("priority");

            SupportDAO dao = new SupportDAO();

            // Thêm reply nếu có nội dung
            if (replyMsg != null && !replyMsg.trim().isEmpty()) {
                dao.addReply(requestID, staff.getUserID(), replyMsg.trim());
            }

            // Cập nhật status + priority
            if (status != null && priority != null) {
                dao.updateRequestStatusAndPriority(requestID, status, priority);
            }

        } catch (Exception e) {
            e.printStackTrace();
        }

        // Trả trang trắng để iframe load xong → JS trang cha append tin nhắn
        response.setContentType("text/html;charset=UTF-8");
        response.getWriter().write("<html><body></body></html>");
    }
}