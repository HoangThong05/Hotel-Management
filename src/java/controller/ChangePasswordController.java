package controller;

import java.io.IOException;
import javax.servlet.ServletException;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;
import model.UserDAO;
import model.UserDTO;

public class ChangePasswordController extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        request.setCharacterEncoding("UTF-8");

        HttpSession session = request.getSession(false);
        if (session == null || session.getAttribute("user") == null) {
            response.sendRedirect("login.jsp");
            return;
        }

        UserDTO currentUser = (UserDTO) session.getAttribute("user");
        int userID = currentUser.getUserID();

        // DEBUG — xóa sau khi fix xong
        System.out.println("=== ChangePassword DEBUG ===");
        System.out.println("UserID from session: " + userID);
        System.out.println("User name: " + currentUser.getName());

        String currentPassword = request.getParameter("currentPassword");
        String newPassword     = request.getParameter("newPassword");
        String confirmPassword = request.getParameter("confirmPassword");

        System.out.println("currentPassword param: [" + currentPassword + "]");

        // Validate phía server
        if (currentPassword == null || newPassword == null || confirmPassword == null
                || currentPassword.isEmpty() || newPassword.isEmpty() || confirmPassword.isEmpty()) {
            session.setAttribute("pwError", "Vui lòng điền đầy đủ thông tin.");
            response.sendRedirect("MainController?action=settings&tab=password");
            return;
        }

        if (!newPassword.equals(confirmPassword)) {
            session.setAttribute("pwError", "Mật khẩu mới và xác nhận không khớp.");
            response.sendRedirect("MainController?action=settings&tab=password");
            return;
        }

        if (newPassword.length() < 8) {
            session.setAttribute("pwError", "Mật khẩu mới phải có ít nhất 8 ký tự.");
            response.sendRedirect("MainController?action=settings&tab=password");
            return;
        }

        UserDAO dao = new UserDAO();

        // DEBUG query trực tiếp
        boolean check = dao.checkCurrentPassword(userID, currentPassword);
        System.out.println("checkCurrentPassword result: " + check);

        if (!check) {
            session.setAttribute("pwError", "Mật khẩu hiện tại không đúng.");
            response.sendRedirect("MainController?action=settings&tab=password");
            return;
        }

        if (newPassword.equals(currentPassword)) {
            session.setAttribute("pwError", "Mật khẩu mới không được trùng mật khẩu cũ.");
            response.sendRedirect("MainController?action=settings&tab=password");
            return;
        }

        boolean success = dao.updatePassword(userID, newPassword);
        System.out.println("updatePassword result: " + success);

        if (success) {
            session.setAttribute("pwSuccess", "Đổi mật khẩu thành công!");
        } else {
            session.setAttribute("pwError", "Có lỗi xảy ra. Vui lòng thử lại.");
        }

        response.sendRedirect("MainController?action=settings&tab=password");
    }
}