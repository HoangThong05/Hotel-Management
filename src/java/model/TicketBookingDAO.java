package model;

import utils.DbUtils;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.util.ArrayList;

public class TicketBookingDAO {

    public EntertainmentDTO getEntertainmentByID(int id) {
        String sql = "SELECT * FROM Entertainment WHERE EntertainmentID = ?";
        try (Connection conn = DbUtils.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, id);
            ResultSet rs = ps.executeQuery();
            if (rs.next()) {
                EntertainmentDTO e = new EntertainmentDTO();
                e.setEntertainmentID(rs.getInt("EntertainmentID"));
                e.setDestinationID(rs.getInt("DestinationID"));
                e.setName(rs.getString("name"));
                e.setAddress(rs.getString("address"));
                e.setDescription(rs.getString("description"));
                e.setFeature1(rs.getString("feature1"));
                e.setFeature2(rs.getString("feature2"));
                e.setPrice(rs.getDouble("price"));
                e.setRating(rs.getDouble("rating"));
                e.setReviewCount(rs.getInt("reviewCount"));
                e.setBookedCount(rs.getInt("bookedCount"));
                e.setImageUrl(rs.getString("image_url"));
                return e;
            }
        } catch (Exception e) { e.printStackTrace(); }
        return null;
    }

    /**
     * Đặt vé — tự động set payment_status = 'PAID' vì đã qua QR
     */
    public boolean bookTicket(int userID, int entertainmentID, String visitDate,
                               int quantity, double totalPrice, String paymentMethod) {
        String sql = "INSERT INTO TicketBookings(UserID, EntertainmentID, visitDate, quantity, "
                   + "totalPrice, paymentMethod, status, payment_status) "
                   + "VALUES (?, ?, ?, ?, ?, ?, 'PENDING', 'PAID')";
        try (Connection conn = DbUtils.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, userID);
            ps.setInt(2, entertainmentID);
            ps.setString(3, visitDate);
            ps.setInt(4, quantity);
            ps.setDouble(5, totalPrice);
            ps.setString(6, paymentMethod);
            return ps.executeUpdate() > 0;
        } catch (Exception e) { e.printStackTrace(); }
        return false;
    }

    /**
     * Lấy lịch sử vé theo userID — bao gồm payment_status
     */
    public ArrayList<TicketBookingDTO> getTicketsByUser(int userID) {
        ArrayList<TicketBookingDTO> list = new ArrayList<>();
        String sql = "SELECT tb.*, e.name AS entertainmentName, "
                   + "e.image_url AS entertainmentImage, e.address AS entertainmentAddress "
                   + "FROM TicketBookings tb "
                   + "JOIN Entertainment e ON tb.EntertainmentID = e.EntertainmentID "
                   + "WHERE tb.UserID = ? "
                   + "ORDER BY tb.createdAt DESC";
        try (Connection conn = DbUtils.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, userID);
            ResultSet rs = ps.executeQuery();
            while (rs.next()) {
                TicketBookingDTO t = new TicketBookingDTO();
                t.setTicketBookingID(rs.getInt("TicketBookingID"));
                t.setUserID(rs.getInt("UserID"));
                t.setEntertainmentID(rs.getInt("EntertainmentID"));
                t.setVisitDate(rs.getDate("visitDate"));
                t.setQuantity(rs.getInt("quantity"));
                t.setTotalPrice(rs.getDouble("totalPrice"));
                t.setPaymentMethod(rs.getString("paymentMethod"));
                t.setStatus(rs.getString("status"));
                t.setPaymentStatus(rs.getString("payment_status")); // ✅ THÊM MỚI
                t.setCreatedAt(rs.getTimestamp("createdAt"));
                t.setEntertainmentName(rs.getString("entertainmentName"));
                t.setEntertainmentImage(rs.getString("entertainmentImage"));
                t.setEntertainmentAddress(rs.getString("entertainmentAddress"));
                list.add(t);
            }
        } catch (Exception e) { e.printStackTrace(); }
        return list;
    }

    public void incrementBookedCount(int entertainmentID) {
        String sql = "UPDATE Entertainment SET bookedCount = bookedCount + 1 WHERE EntertainmentID = ?";
        try (Connection conn = DbUtils.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, entertainmentID);
            ps.executeUpdate();
        } catch (Exception e) { e.printStackTrace(); }
    }

    public boolean cancelTicket(int ticketBookingID, int userID) {
        String sql = "UPDATE TicketBookings SET status = 'CANCELLED' "
                   + "WHERE TicketBookingID = ? AND UserID = ? AND status = 'PENDING'";
        try (Connection conn = DbUtils.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, ticketBookingID);
            ps.setInt(2, userID);
            return ps.executeUpdate() > 0;
        } catch (Exception e) { e.printStackTrace(); }
        return false;
    }

    /**
     * Lấy tất cả ticket bookings cho staff xem
     */
    public java.util.List<java.util.Map<String,Object>> getAllTicketBookings() throws Exception {
        java.util.List<java.util.Map<String,Object>> list = new java.util.ArrayList<>();
        String sql =
            "SELECT tb.TicketBookingID, tb.visitDate, tb.quantity, tb.totalPrice, " +
            "       tb.paymentMethod, tb.status, tb.payment_status, tb.createdAt, " +
            "       u.name AS customerName, u.email AS customerEmail, " +
            "       u.phone AS customerPhone, u.cccd AS customerCCCD, u.exp_points AS expPoints, " +
            "       e.name AS entertainmentName, e.address AS entertainmentAddress, e.price AS ticketPrice " +
            "FROM TicketBookings tb " +
            "JOIN Users u ON u.UserID = tb.UserID " +
            "JOIN Entertainment e ON e.EntertainmentID = tb.EntertainmentID " +
            "ORDER BY tb.createdAt DESC";
        try (Connection conn = DbUtils.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {
            while (rs.next()) {
                java.util.Map<String,Object> row = new java.util.HashMap<>();
                row.put("ticketBookingID",      rs.getInt("TicketBookingID"));
                row.put("visitDate",            rs.getDate("visitDate"));
                row.put("quantity",             rs.getInt("quantity"));
                row.put("totalPrice",           rs.getDouble("totalPrice"));
                row.put("paymentMethod",        rs.getString("paymentMethod"));
                row.put("status",               rs.getString("status"));
                row.put("payment_status",       rs.getString("payment_status"));
                row.put("createdAt",            rs.getTimestamp("createdAt"));
                row.put("customerName",         rs.getString("customerName"));
                row.put("customerEmail",        rs.getString("customerEmail"));
                row.put("customerPhone",        rs.getString("customerPhone"));
                row.put("customerCCCD",         rs.getString("customerCCCD"));
                row.put("expPoints",            rs.getInt("expPoints"));
                row.put("entertainmentName",    rs.getString("entertainmentName"));
                row.put("entertainmentAddress", rs.getString("entertainmentAddress"));
                row.put("ticketPrice",          rs.getDouble("ticketPrice"));
                list.add(row);
            }
        }
        return list;
    }
    public int bookTicketAndReturnId(int userID, int entertainmentID, String visitDate,
                                 int quantity, double totalPrice, String paymentMethod) {
    String sql = "INSERT INTO TicketBookings(UserID, EntertainmentID, visitDate, quantity, "
               + "totalPrice, paymentMethod, status, payment_status) "
               + "VALUES (?, ?, ?, ?, ?, ?, 'PENDING', 'PAID')";
    try (Connection conn = DbUtils.getConnection();
         PreparedStatement ps = conn.prepareStatement(sql, PreparedStatement.RETURN_GENERATED_KEYS)) {

        ps.setInt(1, userID);
        ps.setInt(2, entertainmentID);
        ps.setString(3, visitDate);
        ps.setInt(4, quantity);
        ps.setDouble(5, totalPrice);
        ps.setString(6, paymentMethod);

        int affected = ps.executeUpdate();
        if (affected > 0) {
            ResultSet rs = ps.getGeneratedKeys();
            if (rs.next()) {
                return rs.getInt(1);
            }
        }
    } catch (Exception e) {
        e.printStackTrace();
    }
    return -1;
}
}