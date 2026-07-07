package controller;
import java.io.IOException;
import javax.servlet.ServletException;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import model.EntertainmentDTO;
import model.TicketBookingDAO;
public class EntertainmentDetailController extends HttpServlet {
    protected void processRequest(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        request.setCharacterEncoding("UTF-8");
        response.setCharacterEncoding("UTF-8");
        String idStr = request.getParameter("id");
        if (idStr == null) {
            response.sendRedirect("MainController?action=entertainment");
            return;
        }
        int entertainmentID = Integer.parseInt(idStr);
        TicketBookingDAO dao = new TicketBookingDAO();
        EntertainmentDTO e = dao.getEntertainmentByID(entertainmentID);
        if (e == null) {
            response.sendRedirect("MainController?action=entertainment");
            return;
        }
        request.setAttribute("entertainment", e);

        // Lưu referer để nút Quay lại về đúng trang result
        String referer = request.getHeader("Referer");
        if (referer == null || referer.isEmpty()) {
            referer = "MainController?action=entertainment";
        }
        request.setAttribute("referer", referer);

        request.getRequestDispatcher("entertainmentDetail.jsp").forward(request, response);
    }
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException { processRequest(request, response); }
    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException { processRequest(request, response); }
}