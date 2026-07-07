package controller;

import java.io.IOException;
import java.util.List;
import java.util.Map;
import javax.servlet.ServletException;
import javax.servlet.http.*;
import model.TicketBookingDAO;
import model.UserDAO;
import model.UserDTO;
import utils.DbUtils;
import java.sql.*;

public class ManageTicketBookingsController extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        try {
            HttpSession session = request.getSession(false);
            UserDTO user = (session != null) ? (UserDTO) session.getAttribute("user") : null;
            if (user == null) { response.sendRedirect("login.jsp"); return; }

            TicketBookingDAO dao = new TicketBookingDAO();
            List<Map<String, Object>> tickets = dao.getAllTicketBookings();
            request.setAttribute("tickets", tickets);
            request.getRequestDispatcher("manage_ticket_bookings.jsp").forward(request, response);

        } catch (Exception e) {
            e.printStackTrace();
            request.setAttribute("error", "Lỗi hệ thống: " + e.getMessage());
            request.getRequestDispatcher("manage_ticket_bookings.jsp").forward(request, response);
        }
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        request.setCharacterEncoding("UTF-8");
        try {
            HttpSession session = request.getSession(false);
            UserDTO user = (session != null) ? (UserDTO) session.getAttribute("user") : null;
            if (user == null) { response.sendRedirect("login.jsp"); return; }

            int ticketID   = Integer.parseInt(request.getParameter("ticketID"));
            String action  = request.getParameter("actionType"); // APPROVE or REJECT

            Connection conn = DbUtils.getConnection();

            if ("APPROVE".equals(action)) {
                // CONFIRMED + cộng EXP cho customer
                String sql = "UPDATE TicketBookings SET status='CONFIRMED' WHERE TicketBookingID=? AND status='PENDING'";
                PreparedStatement ps = conn.prepareStatement(sql);
                ps.setInt(1, ticketID);
                int rows = ps.executeUpdate();
                ps.close();

                if (rows > 0) {
                    // Lấy totalPrice và userID để cộng EXP
                    String sqlInfo = "SELECT UserID, totalPrice FROM TicketBookings WHERE TicketBookingID=?";
                    PreparedStatement ps2 = conn.prepareStatement(sqlInfo);
                    ps2.setInt(1, ticketID);
                    ResultSet rs = ps2.executeQuery();
                    if (rs.next()) {
                        int uid = rs.getInt("UserID");
                        double total = rs.getDouble("totalPrice");
                        int exp = (int)(total / 1000);
                        if (exp > 0) new UserDAO().addExpPoints(uid, exp);
                    }
                    rs.close(); ps2.close();
                }
                session.setAttribute("message", "✅ Đã duyệt vé #" + ticketID + " thành công!");

            } else if ("REJECT".equals(action)) {
                String sql = "UPDATE TicketBookings SET status='CANCELLED' WHERE TicketBookingID=?";
                PreparedStatement ps = conn.prepareStatement(sql);
                ps.setInt(1, ticketID);
                ps.executeUpdate();
                ps.close();
                session.setAttribute("message", "❌ Đã từ chối vé #" + ticketID);
            }

            conn.close();

        } catch (Exception e) {
            e.printStackTrace();
            request.getSession().setAttribute("error", "Lỗi hệ thống: " + e.getMessage());
        }

        response.sendRedirect("MainController?action=manageTickets");
    }
}