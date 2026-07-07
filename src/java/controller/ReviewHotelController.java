package controller;

import java.io.IOException;
import javax.servlet.*;
import javax.servlet.http.*;
import model.HotelDAO;
import model.UserDTO;

public class ReviewHotelController extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        request.setCharacterEncoding("UTF-8");

        // Kiểm tra đăng nhập
        UserDTO user = (UserDTO) request.getSession().getAttribute("user");
        if (user == null) {
            response.sendRedirect("login.jsp");
            return;
        }

        try {
            String hotelIdStr = request.getParameter("hotelId");
            String ratingStr  = request.getParameter("rating");

            if (hotelIdStr == null || ratingStr == null) {
                response.sendRedirect("MainController?action=myBookings&error=invalid");
                return;
            }

            int hotelId = Integer.parseInt(hotelIdStr);
            double rating = Double.parseDouble(ratingStr);

            // Validate: rating từ 1–10
            if (rating < 1 || rating > 10) {
                response.sendRedirect("MainController?action=myBookings&error=invalid_rating");
                return;
            }

            HotelDAO hotelDAO = new HotelDAO();
            boolean ok = hotelDAO.addReview(hotelId, rating);

            if (ok) {
                response.sendRedirect("MainController?action=myBookings&success=reviewed");
            } else {
                response.sendRedirect("MainController?action=myBookings&error=review_failed");
            }

        } catch (Exception e) {
            e.printStackTrace();
            response.sendRedirect("MainController?action=myBookings&error=system");
        }
    }

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        response.sendRedirect("MainController?action=myBookings");
    }
}