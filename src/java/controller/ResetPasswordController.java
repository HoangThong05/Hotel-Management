package controller;

import java.io.IOException;
import javax.servlet.ServletException;
import javax.servlet.http.*;
import model.UserDAO;

public class ResetPasswordController extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String newPassword = request.getParameter("password");

        HttpSession session = request.getSession();
        String email = (String) session.getAttribute("email");

        try {
            UserDAO dao = new UserDAO();

            boolean ok = dao.updatePasswordByEmail(email, newPassword);

            if (ok) {
                session.removeAttribute("otp");
                session.removeAttribute("email");

                request.setAttribute("msg", "Đổi mật khẩu thành công!");
                request.getRequestDispatcher("login.jsp").forward(request, response);
            } else {
                request.setAttribute("error", "Lỗi update password!");
                request.getRequestDispatcher("reset_password.jsp").forward(request, response);
            }

        } catch (Exception e) {
            e.printStackTrace();
            request.setAttribute("error", "System error!");
            request.getRequestDispatcher("reset_password.jsp").forward(request, response);
        }
    }
}