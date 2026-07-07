package controller;

import java.io.IOException;
import javax.servlet.ServletException;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;
import model.UserDAO;
import model.UserDTO;

public class UpdateInfoController extends HttpServlet {

    protected void processRequest(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        request.setCharacterEncoding("UTF-8");
        response.setCharacterEncoding("UTF-8");

        HttpSession session = request.getSession();
        UserDTO user = (UserDTO) session.getAttribute("user");

        if (user == null) {
            response.sendRedirect("login.jsp");
            return;
        }

        String name  = request.getParameter("name");
        String phone = request.getParameter("phone");
        String cccd  = request.getParameter("cccd");

        try {
            UserDAO dao = new UserDAO();
            dao.updateInfo(user.getUserID(), name, phone, cccd);

            // Cập nhật lại session
            user.setName(name);
            user.setPhone(phone);
            user.setCccd(cccd);
            session.setAttribute("user", user);

            request.setAttribute("successMsg", "Cập nhật thông tin thành công!");
        } catch (Exception e) {
            request.setAttribute("errorMsg", "Cập nhật thất bại, vui lòng thử lại.");
        }

        request.setAttribute("activeTab", "info");
        request.getRequestDispatcher("UserSettingController").forward(request, response);
    }

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse res) throws ServletException, IOException { processRequest(req, res); }
    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse res) throws ServletException, IOException { processRequest(req, res); }
}