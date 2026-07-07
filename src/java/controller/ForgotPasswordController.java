package controller;

import utils.Email;
import java.io.IOException;
import java.util.Random;
import javax.servlet.ServletException;
import javax.servlet.http.*;
import model.UserDAO;
import model.UserDTO;

public class ForgotPasswordController extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String email = request.getParameter("email");

        try {
            UserDAO dao = new UserDAO();
            UserDTO user = dao.getUserByEmail(email);

            // ❌ EMAIL KHÔNG TỒN TẠI
            if (user == null) {
                request.setAttribute("error", "Email không tồn tại!");
                request.getRequestDispatcher("forgot_password.jsp").forward(request, response);
                return;
            }

            // ✅ TẠO OTP
            int otp = new Random().nextInt(900000) + 100000;

            HttpSession session = request.getSession();
            session.setAttribute("otp", otp);
            session.setAttribute("email", email);

            // ✅ GỬI MAIL
            String subject = "Reset Password - Au-delà Booking";
            String content = "Xin chào,\n\n"
                    + "Mã OTP của bạn là: " + otp + "\n\n"
                    + "Không chia sẻ mã này cho bất kỳ ai.\n\n"
                    + "— Au-delà Booking";

            Email.sendEmail(email, subject, content);

            response.sendRedirect("verify_otp.jsp");

        } catch (Exception e) {
            e.printStackTrace();
            request.setAttribute("error", "System error!");
            request.getRequestDispatcher("forgot_password.jsp").forward(request, response);
        }
    }
}