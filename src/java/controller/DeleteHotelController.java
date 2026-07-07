package controller;

import java.io.IOException;
import javax.servlet.ServletException;
import javax.servlet.http.*;
import model.HotelDAO;
import model.UserDTO;

public class DeleteHotelController extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        try {
            HttpSession session = request.getSession(false);
            UserDTO loginUser = (session != null) ? (UserDTO) session.getAttribute("user") : null;

            if (loginUser == null) {
                response.sendRedirect("login.jsp");
                return;
            }

            if (!"ADMIN".equals(loginUser.getRole())) {
                request.getRequestDispatcher("e403.jsp").forward(request, response);
                return;
            }

            int hotelID = Integer.parseInt(request.getParameter("hotelID"));

            HotelDAO dao = new HotelDAO();
            boolean ok = dao.deleteHotel(hotelID);

            if (!ok) {
                session.setAttribute("error", "Không thể xóa khách sạn vì khách sạn này đã có phòng.");
            }

            response.sendRedirect("MainController?action=manageHotels");

        } catch (Exception e) {
            e.printStackTrace();
            request.getSession().setAttribute("error", "Delete hotel failed!");
            response.sendRedirect("MainController?action=manageHotels");
        }
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        doGet(request, response);
    }
}