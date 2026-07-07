package controller;

import java.io.IOException;
import javax.servlet.*;
import javax.servlet.http.*;
import model.EntertainmentDAO;
import model.UserDTO;

public class ReviewEntertainmentController extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        request.setCharacterEncoding("UTF-8");

        UserDTO user = (UserDTO) request.getSession().getAttribute("user");
        if (user == null) {
            response.sendRedirect("login.jsp");
            return;
        }

        try {
            String entIdStr  = request.getParameter("hotelId");   // reuse same param name
            String ratingStr = request.getParameter("rating");

            if (entIdStr == null || ratingStr == null) {
                response.sendRedirect("MainController?action=myTickets&error=invalid");
                return;
            }

            int entId    = Integer.parseInt(entIdStr);
            double rating = Double.parseDouble(ratingStr);

            if (rating < 1 || rating > 10) {
                response.sendRedirect("MainController?action=myTickets&error=invalid_rating");
                return;
            }

            // Cập nhật rating Entertainment
            EntertainmentDAO dao = new EntertainmentDAO();
            boolean ok = dao.addReview(entId, rating);

            if (ok) {
                response.sendRedirect("MainController?action=myTickets&success=reviewed");
            } else {
                response.sendRedirect("MainController?action=myTickets&error=review_failed");
            }

        } catch (Exception e) {
            e.printStackTrace();
            response.sendRedirect("MainController?action=myTickets&error=system");
        }
    }

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        response.sendRedirect("MainController?action=myTickets");
    }
}