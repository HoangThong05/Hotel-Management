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

public class ViewSupportRequestsController extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        try {
            HttpSession session = request.getSession(false);
            UserDTO user = (session != null) ? (UserDTO) session.getAttribute("user") : null;
            if (user == null) { response.sendRedirect("login.jsp"); return; }

            SupportDAO dao = new SupportDAO();
            List<SupportRequestDTO> requests = dao.getAllSupportRequests();

            // Load replies cho từng request để hiện conversation
            List<List<SupportReplyDTO>> repliesList = new ArrayList<>();
            for (SupportRequestDTO req : requests) {
                repliesList.add(dao.getRepliesByRequestId(req.getRequestID()));
            }

            // Auto-open card từ redirect
            String openCard = request.getParameter("openCard");

            request.setAttribute("requests", requests);
            request.setAttribute("repliesList", repliesList);
            if (openCard != null) request.setAttribute("openCard", openCard);

            request.getRequestDispatcher("view_support_requests.jsp").forward(request, response);

        } catch (Exception e) {
            e.printStackTrace();
            request.setAttribute("error", "Lỗi hệ thống.");
            request.getRequestDispatcher("staff.jsp").forward(request, response);
        }
    }
}