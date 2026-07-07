package controller;

import java.io.IOException;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import javax.servlet.ServletException;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import model.UserDAO;
import utils.DbUtils;
import utils.Email;

public class UpdateBookingStatusController extends HttpServlet {

    protected void processRequest(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String bookingId = request.getParameter("bookingId");
        String actionType = request.getParameter("actionType");

        Connection conn = null;
        PreparedStatement psBooking = null;
        PreparedStatement psPayment = null;

        String customerEmail = null;
        String customerName = null;
        String paymentMethod = null;
        String paymentStatus = null;
        String hotelName = null;
        String roomNumber = null;
        String checkIn = null;
        String checkOut = null;

        try {
            conn = DbUtils.getConnection();
            conn.setAutoCommit(false);

            // Lấy thông tin customer để gửi mail
            String sqlCustomerInfo =
                    "SELECT u.email, u.name, " +
                    "       h.name AS hotelName, r.room_number, " +
                    "       CONVERT(VARCHAR, b.check_in, 23) AS checkIn, " +
                    "       CONVERT(VARCHAR, b.check_out, 23) AS checkOut, " +
                    "       p.payment_method, p.payment_status " +
                    "FROM Bookings b " +
                    "JOIN Customers c ON c.CustomerID = b.CustomerID " +
                    "JOIN Users u ON u.UserID = c.UserID " +
                    "JOIN Rooms r ON r.RoomID = b.RoomID " +
                    "JOIN Hotels h ON h.HotelID = r.HotelID " +
                    "LEFT JOIN Payments p ON p.BookingID = b.BookingID " +
                    "WHERE b.BookingID = ?";

            try (PreparedStatement psCus = conn.prepareStatement(sqlCustomerInfo)) {
                psCus.setInt(1, Integer.parseInt(bookingId));
                try (ResultSet rsCus = psCus.executeQuery()) {
                    if (rsCus.next()) {
                        customerEmail = rsCus.getString("email");
                        customerName = rsCus.getString("name");
                        hotelName = rsCus.getString("hotelName");
                        roomNumber = rsCus.getString("room_number");
                        checkIn = rsCus.getString("checkIn");
                        checkOut = rsCus.getString("checkOut");
                        paymentMethod = rsCus.getString("payment_method");
                        paymentStatus = rsCus.getString("payment_status");
                    }
                }
            }

            if ("APPROVE".equals(actionType)) {

                String sql = "UPDATE Bookings SET status='BOOKED' WHERE BookingID=? AND status='PENDING'";
                psBooking = conn.prepareStatement(sql);
                psBooking.setInt(1, Integer.parseInt(bookingId));
                int rows = psBooking.executeUpdate();

                if (rows > 0) {
                    try {
                        String sqlInfo =
                                "SELECT u.UserID, p.amount " +
                                "FROM Bookings b " +
                                "JOIN Customers c ON c.CustomerID = b.CustomerID " +
                                "JOIN Users u ON u.UserID = c.UserID " +
                                "LEFT JOIN Payments p ON p.BookingID = b.BookingID " +
                                "WHERE b.BookingID = ?";

                        PreparedStatement psInfo = conn.prepareStatement(sqlInfo);
                        psInfo.setInt(1, Integer.parseInt(bookingId));
                        ResultSet rs = psInfo.executeQuery();

                        if (rs.next()) {
                            int userId = rs.getInt("UserID");
                            double amount = rs.getDouble("amount");
                            int expEarned = (int) (amount / 1000);

                            if (expEarned > 0) {
                                UserDAO userDAO = new UserDAO();
                                userDAO.addExpPoints(userId, expEarned);
                            }
                        }

                        rs.close();
                        psInfo.close();
                    } catch (Exception expEx) {
                        expEx.printStackTrace();
                    }
                }

            } else if ("REJECT".equals(actionType)) {

                String sqlBooking = "UPDATE Bookings SET status='REJECTED' WHERE BookingID=? AND status='PENDING'";
                psBooking = conn.prepareStatement(sqlBooking);
                psBooking.setInt(1, Integer.parseInt(bookingId));
                psBooking.executeUpdate();

                String sqlPayment = "UPDATE Payments SET payment_status='CANCELLED' WHERE BookingID=?";
                psPayment = conn.prepareStatement(sqlPayment);
                psPayment.setInt(1, Integer.parseInt(bookingId));
                psPayment.executeUpdate();
            }

            conn.commit();

            // Gửi mail sau khi commit thành công
            if (customerEmail != null && !customerEmail.trim().isEmpty()) {
                try {
                    if ("APPROVE".equals(actionType)) {
                        String subject = "Booking Approved - Au-delà Booking ✅";

                        String content = "Xin chào " + customerName + ",\n\n"
                                + "Booking của bạn đã được xác nhận thành công.\n\n"
                                + "Thông tin booking:\n"
                                + "- Booking ID: " + bookingId + "\n"
                                + "- Hotel: " + hotelName + "\n"
                                + "- Room: " + roomNumber + "\n"
                                + "- Check-in: " + checkIn + "\n"
                                + "- Check-out: " + checkOut + "\n"
                                + "- Payment Method: " + paymentMethod + "\n"
                                + "- Payment Status: " + paymentStatus + "\n\n"
                                + "Chúc bạn có trải nghiệm tuyệt vời cùng Au-delà Booking ❤️";

                        Email.sendEmail(customerEmail, subject, content);

                    } else if ("REJECT".equals(actionType)) {
                        String subject = "Booking Rejected - Au-delà Booking ❌";

                        String content = "Xin chào " + customerName + ",\n\n"
                                + "Rất tiếc, booking của bạn đã bị từ chối.\n\n"
                                + "Thông tin booking:\n"
                                + "- Booking ID: " + bookingId + "\n"
                                + "- Hotel: " + hotelName + "\n"
                                + "- Room: " + roomNumber + "\n"
                                + "- Check-in: " + checkIn + "\n"
                                + "- Check-out: " + checkOut + "\n\n"
                                + "Nếu cần, bạn vui lòng đặt lại booking khác trong hệ thống.\n\n"
                                + "— Au-delà Booking";

                        Email.sendEmail(customerEmail, subject, content);
                    }
                } catch (Exception mailEx) {
                    mailEx.printStackTrace();
                }
            }

        } catch (Exception e) {
            e.printStackTrace();
            try {
                if (conn != null) conn.rollback();
            } catch (Exception ex) {
                ex.printStackTrace();
            }
        } finally {
            try {
                if (psPayment != null) psPayment.close();
                if (psBooking != null) psBooking.close();
                if (conn != null) {
                    conn.setAutoCommit(true);
                    conn.close();
                }
            } catch (Exception e) {
                e.printStackTrace();
            }
        }

        response.sendRedirect("MainController?action=manageBookings");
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