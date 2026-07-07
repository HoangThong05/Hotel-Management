package controller;

import java.io.IOException;
import javax.servlet.RequestDispatcher;
import javax.servlet.ServletException;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import model.UserDAO;
import utils.Email;

public class SignupController extends HttpServlet {

    protected void processRequest(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        response.setContentType("text/html;charset=UTF-8");
        request.setCharacterEncoding("UTF-8");

        String error = "";
        String msg = "";
        String url = "signup.jsp";

        String email = "";
        String name = "";
        String password = "";
        String phone = "";
        String cccd = "";

        try {
            email = request.getParameter("email");
            name = request.getParameter("name");
            password = request.getParameter("password");
            phone = request.getParameter("phone");
            cccd = request.getParameter("cccd");

            email = (email != null) ? email.trim() : "";
            name = (name != null) ? name.trim() : "";
            password = (password != null) ? password.trim() : "";
            phone = (phone != null) ? phone.trim() : "";
            cccd = (cccd != null) ? cccd.trim() : "";

            if (name.isEmpty()) {
                error += "Chưa nhập name <br>";
            }

            if (email.isEmpty()) {
                error += "Chưa nhập email <br>";
            }

            if (password.isEmpty()) {
                error += "Chưa nhập password <br>";
            }

            if (phone.isEmpty()) {
                error += "Chưa nhập số điện thoại <br>";
            }

            if (cccd.isEmpty()) {
                error += "Chưa nhập CCCD <br>";
            }

            if (error.isEmpty()) {
                UserDAO dao = new UserDAO();

                boolean check = dao.insertUser(name, email, password, phone, cccd);

                if (check) {
                    String subject = "Welcome to Au-delà Booking";
                    String content = "Xin chào " + name + ",\n\n"
                            + "Chào mừng bạn đến với hệ thống Au-delà Booking.\n"
                            + "Tài khoản của bạn đã được tạo thành công.\n\n"
                            + "Email đăng nhập: " + email + "\n\n"
                            + "Chúc bạn có trải nghiệm tuyệt vời!\n\n"
                            + "— Au-delà Booking";

                    boolean sent = Email.sendEmail(email, subject, content);

                    if (sent) {
                        msg = "Đăng ký thành công! Email chào mừng đã được gửi.";
                    } else {
                        msg = "Đăng ký thành công! Nhưng chưa gửi được email.";
                    }

                    url = "login.jsp";
                } else {
                    error = "Email đã tồn tại hoặc lỗi database";
                }
            }

        } catch (Exception e) {
            e.printStackTrace();
            error = "System error!";
        }

        request.setAttribute("error", error);
        request.setAttribute("msg", msg);

        request.setAttribute("oldName", name);
        request.setAttribute("oldEmail", email);
        request.setAttribute("oldPhone", phone);
        request.setAttribute("oldCccd", cccd);

        RequestDispatcher rd = request.getRequestDispatcher(url);
        rd.forward(request, response);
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
}