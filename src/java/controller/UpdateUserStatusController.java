package controller;

import java.io.IOException;
import javax.servlet.ServletException;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;
import model.UserDAO;
import model.UserDTO;

public class UpdateUserStatusController extends HttpServlet {

    protected void processRequest(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession();
        String url = "MainController?action=manageUsers";

        try {
            UserDTO loginUser = (UserDTO) session.getAttribute("user");

            if (loginUser == null) {
                response.sendRedirect("login.jsp?error=loginRequired");
                return;
            }

            if (!"ADMIN".equalsIgnoreCase(loginUser.getRole())) {
                session.setAttribute("error", "Bạn không có quyền cập nhật trạng thái user.");
                response.sendRedirect(url);
                return;
            }

            String action = request.getParameter("action");
            int userID = Integer.parseInt(request.getParameter("userID"));

            // Không cho admin tự khóa / mở chính mình
            if (loginUser.getUserID() == userID) {
                session.setAttribute("error", "Bạn không thể tự khóa hoặc mở khóa tài khoản của chính mình.");
                response.sendRedirect(url);
                return;
            }

            UserDAO dao = new UserDAO();
            UserDTO targetUser = dao.getUserById(userID);

            if (targetUser == null) {
                session.setAttribute("error", "Không tìm thấy user.");
                response.sendRedirect(url);
                return;
            }

            // Không cho khóa / mở khóa ADMIN
            if ("ADMIN".equalsIgnoreCase(targetUser.getRole())) {
                session.setAttribute("error", "Không thể khóa hoặc mở khóa tài khoản ADMIN.");
                response.sendRedirect(url);
                return;
            }

            boolean result = false;

            if ("lockUser".equals(action)) {
                result = dao.updateUserStatus(userID, false);
            } else if ("unlockUser".equals(action)) {
                result = dao.updateUserStatus(userID, true);
            } else {
                session.setAttribute("error", "Action không hợp lệ.");
                response.sendRedirect(url);
                return;
            }

            if (result) {
                session.setAttribute("message", "Cập nhật trạng thái user thành công.");
            } else {
                session.setAttribute("error", "Không thể cập nhật trạng thái user.");
            }

        } catch (Exception e) {
            log("Error at UpdateUserStatusController: " + e.getMessage());
            request.getSession().setAttribute("error", "Lỗi hệ thống khi cập nhật trạng thái user.");
        }

        response.sendRedirect(url);
    }

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        processRequest(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        processRequest(request, response);
    }

    @Override
    public String getServletInfo() {
        return "Update User Status Controller";
    }
}