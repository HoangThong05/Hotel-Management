package controller;

import java.io.File;
import java.io.IOException;
import java.nio.file.Paths;
import java.util.List;
import javax.servlet.ServletException;
import javax.servlet.annotation.MultipartConfig;
import javax.servlet.http.*;
import model.SupportDAO;
import model.SupportRequestDTO;
import model.UserDTO;

@MultipartConfig(
    fileSizeThreshold = 1024 * 1024 * 1,
    maxFileSize = 1024 * 1024 * 10,
    maxRequestSize = 1024 * 1024 * 20
)
public class CreateSupportRequestController extends HttpServlet {

    private static final String SUPPORT_UPLOAD_DIR = "D:/HotelUploads/support";

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        try {
            HttpSession session = request.getSession(false);
            UserDTO user = (session != null) ? (UserDTO) session.getAttribute("user") : null;
            if (user != null) {
                SupportDAO dao = new SupportDAO();
                List<SupportRequestDTO> recent = dao.getSupportRequestsByUserId(user.getUserID());
                long oneHourAgo = System.currentTimeMillis() - (60 * 60 * 1000);
                int count = 0;
                for (SupportRequestDTO r : recent) {
                    if (r.getCreatedAt() != null && r.getCreatedAt().getTime() > oneHourAgo) {
                        count++;
                    }
                }
                request.setAttribute("rateLimitExceeded", count >= 2);
                request.setAttribute("recentRequestCount", count);
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        request.getRequestDispatcher("customer_support.jsp").forward(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        request.setCharacterEncoding("UTF-8");

        try {
            HttpSession session = request.getSession(false);
            UserDTO user = (session != null) ? (UserDTO) session.getAttribute("user") : null;

            if (user == null) {
                response.sendRedirect("login.jsp");
                return;
            }

            SupportDAO dao = new SupportDAO();
            List<SupportRequestDTO> recent = dao.getSupportRequestsByUserId(user.getUserID());
            long oneHourAgo = System.currentTimeMillis() - (60 * 60 * 1000);
            int recentCount = 0;
            for (SupportRequestDTO r : recent) {
                if (r.getCreatedAt() != null && r.getCreatedAt().getTime() > oneHourAgo) {
                    recentCount++;
                }
            }

            if (recentCount >= 2) {
                session.setAttribute("error", "⚠️ Thao tác quá nhiều! Bạn chỉ được gửi tối đa 2 yêu cầu mỗi giờ. Vui lòng thử lại sau.");
                response.sendRedirect("MainController?action=mySupportRequests");
                return;
            }

            String bookingIDRaw = request.getParameter("bookingId");
            String category = request.getParameter("category");
            String subject = request.getParameter("subject");
            String message = request.getParameter("message");
            String priorityRaw = request.getParameter("priority");

            Integer bookingID = null;
            if (bookingIDRaw != null && !bookingIDRaw.trim().isEmpty()) {
                try {
                    bookingID = Integer.parseInt(bookingIDRaw.trim());
                } catch (Exception ignored) {
                }
            }

            if (category == null || category.trim().isEmpty()
                    || subject == null || subject.trim().isEmpty()
                    || message == null || message.trim().isEmpty()) {
                session.setAttribute("error", "Vui lòng nhập đầy đủ thông tin bắt buộc.");
                response.sendRedirect("MainController?action=createSupportRequest");
                return;
            }

            String priority = "MEDIUM";
            if ("low".equalsIgnoreCase(priorityRaw)) {
                priority = "LOW";
            } else if ("high".equalsIgnoreCase(priorityRaw)) {
                priority = "HIGH";
            }

            String savedFileName = null;
            String savedFilePath = null;

            Part filePart = request.getPart("attachment");
            if (filePart != null && filePart.getSize() > 0) {
                String originalFileName = Paths.get(filePart.getSubmittedFileName())
                        .getFileName().toString();

                String lower = originalFileName.toLowerCase();
                boolean allowed = lower.endsWith(".jpg")
                        || lower.endsWith(".jpeg")
                        || lower.endsWith(".png")
                        || lower.endsWith(".pdf")
                        || lower.endsWith(".doc")
                        || lower.endsWith(".docx")
                        || lower.endsWith(".xls")
                        || lower.endsWith(".xlsx")
                        || lower.endsWith(".txt");

                if (!allowed) {
                    session.setAttribute("error", "File không hợp lệ. Chỉ chấp nhận JPG, PNG, PDF, DOC, DOCX, XLS, XLSX, TXT.");
                    response.sendRedirect("MainController?action=createSupportRequest");
                    return;
                }

                File uploadDir = new File(SUPPORT_UPLOAD_DIR);
                if (!uploadDir.exists()) {
                    uploadDir.mkdirs();
                }

                savedFileName = System.currentTimeMillis() + "_" + originalFileName;
                savedFilePath = SUPPORT_UPLOAD_DIR + File.separator + savedFileName;
                filePart.write(savedFilePath);
            }

            boolean result = dao.createSupportRequest(
                    user.getUserID(),
                    bookingID,
                    category,
                    priority,
                    subject,
                    message,
                    savedFileName,
                    savedFilePath
            );

            if (result) {
                session.setAttribute("message", "Gửi yêu cầu hỗ trợ thành công! Đội ngũ sẽ phản hồi sớm nhất.");
            } else {
                session.setAttribute("error", "Không thể gửi yêu cầu. Vui lòng thử lại.");
            }

        } catch (Exception e) {
            e.printStackTrace();
            request.getSession().setAttribute("error", "Lỗi hệ thống khi gửi yêu cầu hỗ trợ.");
        }

        response.sendRedirect("MainController?action=mySupportRequests");
    }
}