package controller;

import java.io.IOException;
import javax.servlet.ServletException;
import javax.servlet.http.*;

public class VerifyOTPController extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        int otpInput = Integer.parseInt(request.getParameter("otp"));

        HttpSession session = request.getSession();
        int otp = (int) session.getAttribute("otp");

        if (otpInput == otp) {
            response.sendRedirect("reset_password.jsp");
        } else {
            request.setAttribute("error", "OTP không đúng!");
            request.getRequestDispatcher("verify_otp.jsp").forward(request, response);
        }
    }
}