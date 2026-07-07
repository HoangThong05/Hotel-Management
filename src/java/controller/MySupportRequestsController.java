package controller;

import java.io.IOException;
import java.util.ArrayList;
import java.util.List;
import javax.servlet.ServletException;
import javax.servlet.http.*;
import model.SupportDAO;
import model.SupportReplyDTO;
import model.SupportRequestDTO;
import model.UserDTO;

public class MySupportRequestsController extends HttpServlet {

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

            SupportDAO dao = new SupportDAO();
            List<SupportRequestDTO> requests = dao.getSupportRequestsByUserId(user.getUserID());

            // Load replies cho từng request
            List<List<SupportReplyDTO>> repliesList = new ArrayList<>();
            for (SupportRequestDTO req : requests) {
                List<SupportReplyDTO> replies = dao.getRepliesByRequestId(req.getRequestID());
                repliesList.add(replies);
            }

            // Rate limit: đếm số request trong 1 giờ qua
            int recentCount = 0;
            long oneHourAgo = System.currentTimeMillis() - (60 * 60 * 1000);
            for (SupportRequestDTO req : requests) {
                if (req.getCreatedAt() != null && req.getCreatedAt().getTime() > oneHourAgo) {
                    recentCount++;
                }
            }
            request.setAttribute("recentRequestCount", recentCount);
            request.setAttribute("rateLimitExceeded", recentCount >= 2);

            request.setAttribute("requests", requests);
            request.setAttribute("repliesList", repliesList);
            request.getRequestDispatcher("my_support_requests.jsp").forward(request, response);

        } catch (Exception e) {
            e.printStackTrace();
            System.err.println("MySupportRequestsController ERROR: " + e.getClass().getName() + ": " + e.getMessage());
            request.setAttribute("error", "Lỗi hệ thống khi tải danh sách hỗ trợ: " + e.getMessage());
            // Forward về my_support_requests.jsp với empty list thay vì customer_support.jsp
            request.setAttribute("requests", new java.util.ArrayList<>());
            request.setAttribute("repliesList", new java.util.ArrayList<>());
            request.setAttribute("rateLimitExceeded", false);
            request.getRequestDispatcher("my_support_requests.jsp").forward(request, response);
        }
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        doGet(request, response);
    }
}