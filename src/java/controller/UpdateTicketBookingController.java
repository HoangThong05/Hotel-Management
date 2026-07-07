package controller;

import java.io.IOException;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import javax.servlet.ServletException;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;
import model.UserDAO;
import model.UserDTO;
import utils.DbUtils;
import utils.Email;

public class UpdateTicketBookingController extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        response.setContentType("application/json");
        response.setCharacterEncoding("UTF-8");

        HttpSession session = request.getSession(false);
        if (session == null || session.getAttribute("user") == null) {
            response.setStatus(401);
            response.getWriter().write("{\"ok\":false}");
            return;
        }

        UserDTO user = (UserDTO) session.getAttribute("user");
        String ticketIdStr = request.getParameter("ticketId");

        if (ticketIdStr == null || ticketIdStr.trim().isEmpty()) {
            response.getWriter().write("{\"ok\":false}");
            return;
        }

        int ticketId = Integer.parseInt(ticketIdStr.trim());
        Connection conn = null;

        try {
            conn = DbUtils.getConnection();

            String sqlUpdate =
                "UPDATE TicketBookings SET status = 'CONFIRMED' " +
                "WHERE TicketBookingID = ? AND UserID = ? AND status = 'PENDING'";

            PreparedStatement psUpdate = conn.prepareStatement(sqlUpdate);
            psUpdate.setInt(1, ticketId);
            psUpdate.setInt(2, user.getUserID());
            int rows = psUpdate.executeUpdate();
            psUpdate.close();

            if (rows > 0) {
                String sqlInfo =
                    "SELECT tb.visitDate, tb.quantity, tb.totalPrice, tb.paymentMethod, " +
                    "       u.UserID, u.name, u.email, " +
                    "       e.name AS entertainmentName, e.address AS entertainmentAddress " +
                    "FROM TicketBookings tb " +
                    "JOIN Users u ON u.UserID = tb.UserID " +
                    "JOIN Entertainment e ON e.EntertainmentID = tb.EntertainmentID " +
                    "WHERE tb.TicketBookingID = ? AND tb.UserID = ?";

                PreparedStatement psInfo = conn.prepareStatement(sqlInfo);
                psInfo.setInt(1, ticketId);
                psInfo.setInt(2, user.getUserID());
                ResultSet rsInfo = psInfo.executeQuery();

                if (rsInfo.next()) {
                    int userId = rsInfo.getInt("UserID");
                    String customerName = rsInfo.getString("name");
                    String customerEmail = rsInfo.getString("email");
                    String entertainmentName = rsInfo.getString("entertainmentName");
                    String entertainmentAddress = rsInfo.getString("entertainmentAddress");
                    String visitDate = rsInfo.getString("visitDate");
                    int quantity = rsInfo.getInt("quantity");
                    double totalPrice = rsInfo.getDouble("totalPrice");
                    String paymentMethod = rsInfo.getString("paymentMethod");

                    int expEarned = (int) (totalPrice / 1000);
                    if (expEarned > 0) {
                        UserDAO userDAO = new UserDAO();
                        userDAO.addExpPoints(userId, expEarned);

                        user.setExpPoints(user.getExpPoints() + expEarned);
                        session.setAttribute("user", user);
                    }

                    try {
                        String subject = "Vé vui chơi của bạn đã được xác nhận 🎉";

                        String html =
                            "<div style='font-family:Arial,sans-serif;background:#f5f7fb;padding:30px;'>"
                            + "<div style='max-width:640px;margin:auto;background:#ffffff;border-radius:18px;overflow:hidden;"
                            + "box-shadow:0 8px 30px rgba(0,0,0,0.08);'>"

                            + "<div style='background:linear-gradient(135deg,#001e50,#0d3b8c);padding:28px;text-align:center;'>"
                            + "<h1 style='margin:0;color:#febb02;font-size:28px;'>Au-Dela Booking</h1>"
                            + "<p style='margin:8px 0 0;color:#ffffff;'>Xác nhận vé vui chơi</p>"
                            + "</div>"

                            + "<div style='padding:28px;color:#1f2937;'>"
                            + "<p>Xin chào <b>" + customerName + "</b>,</p>"
                            + "<p>Vé vui chơi của bạn đã được <b>xác nhận thành công</b>.</p>"

                            + "<div style='margin-top:20px;border:1px solid #e5e7eb;border-radius:14px;overflow:hidden;'>"
                            + "<div style='background:#febb02;padding:12px 16px;font-weight:bold;color:#001e50;'>Thông tin vé</div>"
                            + "<div style='padding:16px;background:#ffffff;'>"
                            + "<p><b>Khu vui chơi:</b> " + entertainmentName + "</p>"
                            + "<p><b>Địa chỉ:</b> " + entertainmentAddress + "</p>"
                            + "<p><b>Ngày đi:</b> " + visitDate + "</p>"
                            + "<p><b>Số lượng vé:</b> " + quantity + "</p>"
                            + "<p><b>Tổng tiền:</b> " + String.format("%,.0f VND", totalPrice) + "</p>"
                            + "<p><b>Thanh toán:</b> " + paymentMethod + " / PAID</p>"
                            + "<p><b>Trạng thái:</b> CONFIRMED</p>"
                            + "<p><b>EXP nhận được:</b> " + expEarned + "</p>"
                            + "</div></div>"

                            + "<p style='margin-top:22px;'>Chúc bạn có chuyến đi thật vui cùng <b>Au-Dela Booking</b> ❤️</p>"
                            + "</div></div></div>";

                        Email.sendHtmlEmail(customerEmail, subject, html);

                    } catch (Exception mailEx) {
                        mailEx.printStackTrace();
                    }
                }

                rsInfo.close();
                psInfo.close();
            }

            response.getWriter().write("{\"ok\":" + (rows > 0) + "}");

        } catch (Exception e) {
            e.printStackTrace();
            response.setStatus(500);
            response.getWriter().write("{\"ok\":false}");
        } finally {
            try {
                if (conn != null) conn.close();
            } catch (Exception ignored) {
            }
        }
    }

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        doPost(request, response);
    }
}