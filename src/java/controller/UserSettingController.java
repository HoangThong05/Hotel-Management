package controller;

import java.io.IOException;
import javax.servlet.ServletException;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

public class UserSettingController extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession(false);
        if (session == null || session.getAttribute("user") == null) {
            response.sendRedirect("login.jsp");
            return;
        }

        // Lấy tab từ query param (để redirect về đúng tab sau đổi mật khẩu)
        String tab = request.getParameter("tab");
        if (tab != null) {
            request.setAttribute("activeTab", tab);
        }

        // Flash message từ ChangePasswordController
        String pwError = (String) session.getAttribute("pwError");
        String pwSuccess = (String) session.getAttribute("pwSuccess");
        if (pwError != null) {
            request.setAttribute("pwError", pwError);
            session.removeAttribute("pwError");
        }
        if (pwSuccess != null) {
            request.setAttribute("pwSuccess", pwSuccess);
            session.removeAttribute("pwSuccess");
        }

        request.getRequestDispatcher("settings.jsp").forward(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        doGet(request, response);
    }
}