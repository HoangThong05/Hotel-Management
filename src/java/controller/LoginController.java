package controller;

import java.io.IOException;
import javax.servlet.RequestDispatcher;
import javax.servlet.ServletException;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;
import model.UserDAO;
import model.UserDTO;
import utils.HashUtil;

public class LoginController extends HttpServlet {

    protected void processRequest(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        request.setCharacterEncoding("UTF-8");

        String url = "login.jsp";

        try {
            String email = request.getParameter("txtUsername");
            String password = request.getParameter("txtPassword");

            System.out.println("txtUsername = " + email);
            System.out.println("txtPassword = " + password);

            request.setAttribute("oldUsername", email);

            UserDAO udao = new UserDAO();
            UserDTO user = udao.getUserByEmail(email);

            if (user == null) {
                request.setAttribute("message", "Email hoặc mật khẩu không đúng.");
                RequestDispatcher rd = request.getRequestDispatcher(url);
                rd.forward(request, response);
                return;
            }

            String hashed = HashUtil.hashSHA256(password);

            if (!hashed.equals(user.getPassword())) {
                request.setAttribute("message", "Email hoặc mật khẩu không đúng.");
                RequestDispatcher rd = request.getRequestDispatcher(url);
                rd.forward(request, response);
                return;
            }

            if (!user.isStatus()) {
                request.setAttribute("message", "Tài khoản của bạn đã bị khóa.");
                RequestDispatcher rd = request.getRequestDispatcher(url);
                rd.forward(request, response);
                return;
            }

            HttpSession session = request.getSession();
            session.setAttribute("user", user);

            String redirect = request.getParameter("redirect");
            if (redirect != null && !redirect.trim().isEmpty()) {
                response.sendRedirect(redirect);
                return;
            }

            String role = user.getRole();

            if ("ADMIN".equals(role)) {
                url = "admin.jsp";
                RequestDispatcher rd = request.getRequestDispatcher(url);
                rd.forward(request, response);
                return;

            } else if ("MANAGER".equals(role)) {
                url = "manager.jsp";
                RequestDispatcher rd = request.getRequestDispatcher(url);
                rd.forward(request, response);
                return;

            } else if ("STAFF".equals(role)) {
                url = "staff.jsp";
                RequestDispatcher rd = request.getRequestDispatcher(url);
                rd.forward(request, response);
                return;

            } else if ("CUSTOMER".equals(role)) {
                response.sendRedirect("HomeController");
                return;
            } else {
                request.setAttribute("message", "Vai trò tài khoản không hợp lệ.");
            }

        } catch (Exception e) {
            e.printStackTrace();
            request.setAttribute("message", "Có lỗi xảy ra trong quá trình đăng nhập.");
        }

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