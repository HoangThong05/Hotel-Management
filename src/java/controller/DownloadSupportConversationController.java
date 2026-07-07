package controller;

import java.io.IOException;
import java.util.List;
import javax.servlet.ServletException;
import javax.servlet.http.*;
import model.SupportDAO;
import model.SupportReplyDTO;
import model.SupportRequestDTO;

public class DownloadSupportConversationController extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        try {
            String requestIdRaw = request.getParameter("requestID");
            if (requestIdRaw == null || requestIdRaw.trim().isEmpty()) {
                response.getWriter().write("Thiếu requestID.");
                return;
            }

            int requestID = Integer.parseInt(requestIdRaw);

            SupportDAO dao = new SupportDAO();
            SupportRequestDTO support = dao.getSupportRequestById(requestID);

            if (support == null) {
                response.getWriter().write("Không tìm thấy yêu cầu hỗ trợ.");
                return;
            }

            List<SupportReplyDTO> replies = dao.getRepliesByRequestId(requestID);

            response.setContentType("text/plain; charset=UTF-8");
            response.setCharacterEncoding("UTF-8");
            response.setHeader("Content-Disposition",
                    "attachment; filename=\"support_request_" + requestID + ".txt\"");

            StringBuilder sb = new StringBuilder();
            sb.append("=== YEU CAU HO TRO ===\n");
            sb.append("Request ID: ").append(support.getRequestID()).append("\n");
            sb.append("Khach hang: ").append(support.getCustomerName()).append("\n");
            sb.append("Email: ").append(support.getCustomerEmail()).append("\n");
            sb.append("Booking ID: ").append(support.getBookingID() == null ? "-" : support.getBookingID()).append("\n");
            sb.append("Loai van de: ").append(support.getCategory()).append("\n");
            sb.append("Uu tien: ").append(support.getPriority()).append("\n");
            sb.append("Tieu de: ").append(support.getSubject()).append("\n");
            sb.append("Trang thai: ").append(support.getStatus()).append("\n");
            sb.append("Ngay tao: ").append(support.getCreatedAt()).append("\n\n");

            sb.append("=== NOI DUNG GOC ===\n");
            sb.append(support.getCustomerName()).append(" (CUSTOMER)\n");
            sb.append(support.getMessage()).append("\n");
            sb.append("Time: ").append(support.getCreatedAt()).append("\n\n");

            sb.append("=== PHAN HOI ===\n");
            if (replies == null || replies.isEmpty()) {
                sb.append("Chua co phan hoi nao.\n");
            } else {
                for (SupportReplyDTO rp : replies) {
                    sb.append(rp.getSenderName())
                      .append(" (").append(rp.getSenderRole()).append(")\n");
                    sb.append(rp.getReplyMessage()).append("\n");
                    sb.append("Time: ").append(rp.getCreatedAt()).append("\n");
                    sb.append("----------------------------------------\n");
                }
            }

            response.getWriter().write(sb.toString());

        } catch (Exception e) {
            e.printStackTrace();
            response.getWriter().write("Loi khi tai cuoc tro chuyen.");
        }
    }
}