package model;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.Date;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.List;
import java.util.Map;
import utils.DbUtils;

public class BookingDAO {

    public Integer getCustomerIdByUserId(int userId) throws Exception {
        String sql = "SELECT CustomerID FROM Customers WHERE UserID = ?";
        try (Connection con = DbUtils.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {
            ps.setInt(1, userId);
            try (ResultSet rs = ps.executeQuery()) {
                if (rs.next()) return rs.getInt("CustomerID");
            }
        }
        return null;
    }

    /**
     * Tạo booking + payment.
     * payStatus = "PAID"  → payment = PAID
     * payStatus = "UNPAID" → payment = UNPAID
     */
    public boolean createBookingWithPayment(int customerId, int roomId,
            Date checkIn, Date checkOut, String paymentMethod, String payStatus) throws Exception {
        return createBookingWithPayment(customerId, roomId, checkIn, checkOut, paymentMethod, payStatus, 0.0);
    }

    /** Overload cũ nhất để không break code khác */
    public boolean createBookingWithPayment(int customerId, int roomId,
            Date checkIn, Date checkOut, String paymentMethod) throws Exception {
        return createBookingWithPayment(customerId, roomId, checkIn, checkOut, paymentMethod, "UNPAID", 0.0);
    }

    /**
     * ✅ Method chính có discountRate theo rank EXP.
     * discountRate: 0.0 = không giảm, 0.05 = Bạc (-5%), 0.10 = Vàng (-10%)
     */
    public boolean createBookingWithPayment(int customerId, int roomId,
            Date checkIn, Date checkOut, String paymentMethod, String payStatus,
            double discountRate) throws Exception {

        Connection con = null;
        PreparedStatement psBooking = null;
        PreparedStatement psPayment = null;
        PreparedStatement psPrice   = null;
        ResultSet rs = null;

        try {
            con = DbUtils.getConnection();
            con.setAutoCommit(false);

            // Tính giá phòng
            String sqlPrice =
                "SELECT rt.price, h.stars " +
                "FROM Rooms r " +
                "JOIN Room_types rt ON r.RoomTypeID = rt.RoomTypeID " +
                "JOIN Hotels h ON r.HotelID = h.HotelID " +
                "WHERE r.RoomID = ?";
            psPrice = con.prepareStatement(sqlPrice);
            psPrice.setInt(1, roomId);
            rs = psPrice.executeQuery();

            double pricePerNight = 0;
            if (rs.next()) {
                double basePrice = rs.getDouble("price");
                int stars = rs.getInt("stars");
                double multiplier;
                if      (stars <= 2) multiplier = 0.7;
                else if (stars == 3) multiplier = 0.9;
                else if (stars == 4) multiplier = 1.3;
                else                 multiplier = 2.0;
                pricePerNight = Math.round((basePrice * multiplier) / 1000.0) * 1000.0;
            } else {
                con.rollback(); return false;
            }

            long nights = (checkOut.getTime() - checkIn.getTime()) / (1000 * 60 * 60 * 24);
            if (nights <= 0) nights = 1;

            double originalAmount = pricePerNight * nights;

            // ✅ Áp giảm giá theo rank, làm tròn 1000đ
            double finalAmount = Math.round(originalAmount * (1 - discountRate) / 1000.0) * 1000.0;

            String bookingStatus = "PENDING";

            String sqlBooking =
                "INSERT INTO Bookings(CustomerID, RoomID, check_in, check_out, status) " +
                "VALUES(?,?,?,?,?)";
            psBooking = con.prepareStatement(sqlBooking, PreparedStatement.RETURN_GENERATED_KEYS);
            psBooking.setInt(1, customerId);
            psBooking.setInt(2, roomId);
            psBooking.setDate(3, checkIn);
            psBooking.setDate(4, checkOut);
            psBooking.setString(5, bookingStatus);

            if (psBooking.executeUpdate() <= 0) { con.rollback(); return false; }

            ResultSet bookingKey = psBooking.getGeneratedKeys();
            int bookingId = 0;
            if (bookingKey.next()) bookingId = bookingKey.getInt(1);
            else { con.rollback(); return false; }

            String sqlPayment =
                "INSERT INTO Payments(BookingID, amount, payment_method, payment_status, payment_date) " +
                "VALUES(?,?,?,?,GETDATE())";
            psPayment = con.prepareStatement(sqlPayment);
            psPayment.setInt(1, bookingId);
            psPayment.setDouble(2, finalAmount);   // ✅ Lưu giá SAU khi giảm
            psPayment.setString(3, paymentMethod);
            psPayment.setString(4, "PAID".equals(payStatus) ? "PAID" : "UNPAID");

            if (psPayment.executeUpdate() <= 0) { con.rollback(); return false; }

            con.commit();
            return true;

        } catch (Exception e) {
            if (con != null) con.rollback();
            throw e;
        } finally {
            if (rs != null) rs.close();
            if (psPrice != null) psPrice.close();
            if (psBooking != null) psBooking.close();
            if (psPayment != null) psPayment.close();
            if (con != null) { con.setAutoCommit(true); con.close(); }
        }
    }

    public List<Map<String,Object>> listMyBookings(int customerId) throws Exception {
        List<Map<String,Object>> list = new ArrayList<>();

        String sql =
            "SELECT b.BookingID, b.check_in, b.check_out, b.status, b.created_at, " +
            "       h.HotelID, h.name AS hotelName, h.city AS hotelCity, h.stars AS hotelStars, " +
            "       r.room_number, rt.name AS roomTypeName, rt.price, " +
            "       p.amount, p.payment_method, p.payment_status " +
            "FROM Bookings b " +
            "JOIN Rooms r ON r.RoomID = b.RoomID " +
            "JOIN Hotels h ON h.HotelID = r.HotelID " +
            "JOIN Room_types rt ON rt.RoomTypeID = r.RoomTypeID " +
            "LEFT JOIN Payments p ON p.BookingID = b.BookingID " +
            "WHERE b.CustomerID = ? " +
            "ORDER BY b.BookingID DESC";

        try (Connection con = DbUtils.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {
            ps.setInt(1, customerId);
            try (ResultSet rs = ps.executeQuery()) {
                while (rs.next()) {
                    Map<String,Object> row = new HashMap<>();
                    row.put("BookingID",      rs.getInt("BookingID"));
                    row.put("check_in",       rs.getDate("check_in"));
                    row.put("check_out",      rs.getDate("check_out"));
                    row.put("status",         rs.getString("status"));
                    row.put("created_at",     rs.getTimestamp("created_at"));
                    row.put("hotelID",        rs.getInt("HotelID"));
                    row.put("hotelName",      rs.getString("hotelName"));
                    row.put("hotelCity",      rs.getString("hotelCity"));
                    row.put("hotelStars",     rs.getInt("hotelStars"));
                    row.put("room_number",    rs.getString("room_number"));
                    row.put("roomTypeName",   rs.getString("roomTypeName"));
                    row.put("price",          rs.getBigDecimal("price"));
                    row.put("amount",         rs.getBigDecimal("amount"));
                    row.put("payment_method", rs.getString("payment_method"));
                    row.put("payment_status", rs.getString("payment_status"));
                    list.add(row);
                }
            }
        }
        return list;
    }

    public List<Map<String,Object>> listPendingBookings() throws Exception {
        List<Map<String,Object>> list = new ArrayList<>();
        String sql =
            "SELECT b.BookingID, b.check_in, b.check_out, b.status, b.created_at, " +
            "       u.name AS customerName, u.email AS customerEmail, " +
            "       h.name AS hotelName, r.room_number, rt.name AS roomTypeName, " +
            "       p.amount, p.payment_method, p.payment_status " +
            "FROM Bookings b " +
            "JOIN Customers c ON c.CustomerID = b.CustomerID " +
            "JOIN Users u ON u.UserID = c.UserID " +
            "JOIN Rooms r ON r.RoomID = b.RoomID " +
            "JOIN Hotels h ON h.HotelID = r.HotelID " +
            "JOIN Room_types rt ON rt.RoomTypeID = r.RoomTypeID " +
            "LEFT JOIN Payments p ON p.BookingID = b.BookingID " +
            "WHERE b.status = 'PENDING' " +
            "ORDER BY b.created_at DESC";
        try (Connection con = DbUtils.getConnection();
             PreparedStatement ps = con.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {
            while (rs.next()) {
                Map<String,Object> row = new HashMap<>();
                row.put("BookingID",      rs.getInt("BookingID"));
                row.put("check_in",       rs.getDate("check_in"));
                row.put("check_out",      rs.getDate("check_out"));
                row.put("status",         rs.getString("status"));
                row.put("created_at",     rs.getTimestamp("created_at"));
                row.put("customerName",   rs.getString("customerName"));
                row.put("customerEmail",  rs.getString("customerEmail"));
                row.put("hotelName",      rs.getString("hotelName"));
                row.put("room_number",    rs.getString("room_number"));
                row.put("roomTypeName",   rs.getString("roomTypeName"));
                row.put("amount",         rs.getBigDecimal("amount"));
                row.put("payment_method", rs.getString("payment_method"));
                row.put("payment_status", rs.getString("payment_status"));
                list.add(row);
            }
        }
        return list;
    }

    public boolean approveBooking(int bookingId) throws Exception {
        String sql = "UPDATE Bookings SET status='BOOKED' WHERE BookingID=? AND status='PENDING'";
        try (Connection con = DbUtils.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {
            ps.setInt(1, bookingId);
            return ps.executeUpdate() > 0;
        }
    }

    public boolean rejectBooking(int bookingId) throws Exception {
        Connection con = null;
        try {
            con = DbUtils.getConnection();
            con.setAutoCommit(false);
            try (PreparedStatement ps = con.prepareStatement(
                    "UPDATE Bookings SET status='REJECTED' WHERE BookingID=? AND status='PENDING'")) {
                ps.setInt(1, bookingId);
                if (ps.executeUpdate() <= 0) { con.rollback(); return false; }
            }
            try (PreparedStatement ps = con.prepareStatement(
                    "UPDATE Payments SET payment_status='CANCELLED' WHERE BookingID=?")) {
                ps.setInt(1, bookingId);
                ps.executeUpdate();
            }
            con.commit(); return true;
        } catch (Exception e) {
            if (con != null) con.rollback(); throw e;
        } finally {
            if (con != null) { con.setAutoCommit(true); con.close(); }
        }
    }

    public boolean cancelBooking(int bookingId, int customerId) throws Exception {
        Connection con = null;
        try {
            con = DbUtils.getConnection();
            con.setAutoCommit(false);
            String sqlBook =
                "UPDATE Bookings SET status='CANCELLED' " +
                "WHERE BookingID=? AND CustomerID=? " +
                "AND (status='PENDING' OR (status='BOOKED' AND " +
                "     EXISTS(SELECT 1 FROM Payments WHERE BookingID=? AND payment_status='UNPAID')))";
            try (PreparedStatement ps = con.prepareStatement(sqlBook)) {
                ps.setInt(1, bookingId); ps.setInt(2, customerId); ps.setInt(3, bookingId);
                if (ps.executeUpdate() <= 0) { con.rollback(); return false; }
            }
            try (PreparedStatement ps = con.prepareStatement(
                    "UPDATE Payments SET payment_status='CANCELLED' WHERE BookingID=?")) {
                ps.setInt(1, bookingId); ps.executeUpdate();
            }
            con.commit(); return true;
        } catch (Exception e) {
            if (con != null) con.rollback(); throw e;
        } finally {
            if (con != null) { con.setAutoCommit(true); con.close(); }
        }
    }

    public boolean payBooking(int bookingId, int customerId) throws Exception {
        Connection con = null;
        try {
            con = DbUtils.getConnection();
            con.setAutoCommit(false);
            try (PreparedStatement ps = con.prepareStatement(
                    "UPDATE p SET p.payment_status='PAID', p.payment_date=GETDATE() " +
                    "FROM Payments p JOIN Bookings b ON p.BookingID=b.BookingID " +
                    "WHERE p.BookingID=? AND b.CustomerID=? " +
                    "AND b.status='BOOKED' AND p.payment_status='UNPAID'")) {
                ps.setInt(1, bookingId); ps.setInt(2, customerId);
                if (ps.executeUpdate() <= 0) { con.rollback(); return false; }
            }
            con.commit(); return true;
        } catch (Exception e) {
            if (con != null) con.rollback(); throw e;
        } finally {
            if (con != null) { con.setAutoCommit(true); con.close(); }
        }
    }

    public boolean markCashPaid(int bookingId) throws Exception {
        String sql =
            "UPDATE Payments SET payment_status='PAID', payment_date=GETDATE() " +
            "WHERE BookingID=? AND payment_method='CASH' AND payment_status='UNPAID'";
        try (Connection con = DbUtils.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {
            ps.setInt(1, bookingId);
            return ps.executeUpdate() > 0;
        }
    }

    public List<Map<String, Object>> listAllBookingsForStaff() throws Exception {
        List<Map<String, Object>> list = new ArrayList<>();
        String sql =
            "SELECT b.BookingID, b.check_in, b.check_out, b.status, b.created_at, " +
            "       u.name AS customerName, u.email AS customerEmail, u.phone AS customerPhone, u.cccd AS customerCCCD, u.exp_points AS expPoints, " +
            "       h.name AS hotelName, h.city AS hotelCity, h.stars AS hotelStars, " +
            "       r.room_number, rt.name AS roomTypeName, rt.capacity, " +
            "       p.amount, p.payment_status, p.payment_method " +
            "FROM Bookings b " +
            "JOIN Customers c ON c.CustomerID = b.CustomerID " +
            "JOIN Users u ON u.UserID = c.UserID " +
            "JOIN Rooms r ON r.RoomID = b.RoomID " +
            "JOIN Hotels h ON h.HotelID = r.HotelID " +
            "JOIN Room_types rt ON rt.RoomTypeID = r.RoomTypeID " +
            "LEFT JOIN Payments p ON p.BookingID = b.BookingID " +
            "ORDER BY b.created_at DESC";
        try (Connection con = DbUtils.getConnection();
             PreparedStatement ps = con.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {
            while (rs.next()) {
                Map<String, Object> row = new HashMap<>();
                row.put("BookingID",     rs.getInt("BookingID"));
                row.put("check_in",      rs.getDate("check_in"));
                row.put("check_out",     rs.getDate("check_out"));
                row.put("status",        rs.getString("status"));
                row.put("created_at",    rs.getTimestamp("created_at"));
                row.put("customerName",  rs.getString("customerName"));
                row.put("customerEmail", rs.getString("customerEmail"));
                row.put("customerPhone", rs.getString("customerPhone"));
                row.put("customerCCCD",  rs.getString("customerCCCD"));
                row.put("expPoints",     rs.getInt("expPoints"));
                row.put("hotelName",     rs.getString("hotelName"));
                row.put("hotelCity",     rs.getString("hotelCity"));
                row.put("hotelStars",    rs.getInt("hotelStars"));
                row.put("room_number",   rs.getString("room_number"));
                row.put("roomTypeName",  rs.getString("roomTypeName"));
                row.put("capacity",      rs.getInt("capacity"));
                row.put("amount",        rs.getObject("amount"));
                row.put("payment_status", rs.getString("payment_status"));
                row.put("payment_method", rs.getString("payment_method"));
                list.add(row);
            }
        }
        return list;
    }

    public List<Map<String, Object>> searchAvailableRoomsForStaff(
            Date checkIn, Date checkOut, String city) throws Exception {
        List<Map<String, Object>> list = new ArrayList<>();
        StringBuilder sql = new StringBuilder(
            "SELECT r.RoomID, r.room_number, " +
            "       h.HotelID, h.name AS hotelName, h.city, h.address, h.stars, " +
            "       rt.name AS roomTypeName, rt.capacity, rt.price AS basePrice " +
            "FROM Rooms r " +
            "JOIN Hotels h ON h.HotelID = r.HotelID " +
            "JOIN Room_types rt ON rt.RoomTypeID = r.RoomTypeID " +
            "WHERE r.status = 'AVAILABLE' " +
            "AND r.RoomID NOT IN (" +
            "    SELECT b.RoomID FROM Bookings b " +
            "    WHERE b.status NOT IN ('CANCELLED','REJECTED','COMPLETED') " +
            "    AND b.check_in < ? AND b.check_out > ?" +
            ") "
        );
        if (city != null && !city.trim().isEmpty()) {
            sql.append("AND h.city LIKE ? ");
        }
        sql.append("ORDER BY h.name, r.room_number");

        try (Connection con = DbUtils.getConnection();
             PreparedStatement ps = con.prepareStatement(sql.toString())) {
            ps.setDate(1, checkOut);
            ps.setDate(2, checkIn);
            if (city != null && !city.trim().isEmpty()) {
                ps.setString(3, "%" + city.trim() + "%");
            }
            try (ResultSet rs = ps.executeQuery()) {
                while (rs.next()) {
                    Map<String, Object> row = new HashMap<>();
                    row.put("roomID",       rs.getInt("RoomID"));
                    row.put("roomNumber",   rs.getString("room_number"));
                    row.put("hotelID",      rs.getInt("HotelID"));
                    row.put("hotelName",    rs.getString("hotelName"));
                    row.put("city",         rs.getString("city"));
                    row.put("address",      rs.getString("address"));
                    row.put("stars",        rs.getInt("stars"));
                    row.put("roomTypeName", rs.getString("roomTypeName"));
                    row.put("capacity",     rs.getInt("capacity"));
                    row.put("basePrice",    rs.getDouble("basePrice"));
                    list.add(row);
                }
            }
        }
        return list;
    }

    public List<Map<String,Object>> listAllBookingsForManager() throws Exception {
        List<Map<String,Object>> list = new ArrayList<>();
        String sql =
            "SELECT b.BookingID, b.check_in, b.check_out, b.status, b.created_at, " +
            "       u.name AS customerName, u.email AS customerEmail, " +
            "       h.name AS hotelName, r.room_number, rt.name AS roomTypeName, " +
            "       p.amount, p.payment_method, p.payment_status " +
            "FROM Bookings b " +
            "JOIN Customers c ON c.CustomerID = b.CustomerID " +
            "JOIN Users u ON u.UserID = c.UserID " +
            "JOIN Rooms r ON r.RoomID = b.RoomID " +
            "JOIN Hotels h ON h.HotelID = r.HotelID " +
            "JOIN Room_types rt ON rt.RoomTypeID = r.RoomTypeID " +
            "LEFT JOIN Payments p ON p.BookingID = b.BookingID " +
            "WHERE b.status IN ('PENDING','BOOKED','REJECTED') " +
            "ORDER BY b.created_at DESC";
        try (Connection con = DbUtils.getConnection();
             PreparedStatement ps = con.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {
            while (rs.next()) {
                Map<String,Object> row = new HashMap<>();
                row.put("BookingID",      rs.getInt("BookingID"));
                row.put("check_in",       rs.getDate("check_in"));
                row.put("check_out",      rs.getDate("check_out"));
                row.put("status",         rs.getString("status"));
                row.put("created_at",     rs.getTimestamp("created_at"));
                row.put("customerName",   rs.getString("customerName"));
                row.put("customerEmail",  rs.getString("customerEmail"));
                row.put("hotelName",      rs.getString("hotelName"));
                row.put("room_number",    rs.getString("room_number"));
                row.put("roomTypeName",   rs.getString("roomTypeName"));
                row.put("amount",         rs.getBigDecimal("amount"));
                row.put("payment_method", rs.getString("payment_method"));
                row.put("payment_status", rs.getString("payment_status"));
                list.add(row);
            }
        }
        return list;
    }
    public int createBookingWithPaymentAndReturnId(int customerId, int roomId,
        Date checkIn, Date checkOut, String paymentMethod, String payStatus, double discountRate) throws Exception {

    Connection con = null;
    PreparedStatement psBooking = null;
    PreparedStatement psPayment = null;
    PreparedStatement psPrice = null;
    ResultSet rs = null;

    try {
        con = DbUtils.getConnection();
        con.setAutoCommit(false);

        String sqlPrice =
            "SELECT rt.price, h.stars " +
            "FROM Rooms r " +
            "JOIN Room_types rt ON r.RoomTypeID = rt.RoomTypeID " +
            "JOIN Hotels h ON r.HotelID = h.HotelID " +
            "WHERE r.RoomID = ?";
        psPrice = con.prepareStatement(sqlPrice);
        psPrice.setInt(1, roomId);
        rs = psPrice.executeQuery();

        double pricePerNight = 0;
        if (rs.next()) {
            double basePrice = rs.getDouble("price");
            int stars = rs.getInt("stars");
            double multiplier;
            if (stars <= 2) multiplier = 0.7;
            else if (stars == 3) multiplier = 0.9;
            else if (stars == 4) multiplier = 1.3;
            else multiplier = 2.0;

            pricePerNight = Math.round((basePrice * multiplier) / 1000.0) * 1000.0;
        } else {
            con.rollback();
            return -1;
        }

        long nights = (checkOut.getTime() - checkIn.getTime()) / (1000 * 60 * 60 * 24);
        if (nights <= 0) nights = 1;

        double originalTotal = pricePerNight * nights;
        double finalTotal = originalTotal * (1 - discountRate);

        String bookingStatus = "PENDING";

        String sqlBooking =
            "INSERT INTO Bookings(CustomerID, RoomID, check_in, check_out, status) " +
            "VALUES(?,?,?,?,?)";
        psBooking = con.prepareStatement(sqlBooking, PreparedStatement.RETURN_GENERATED_KEYS);
        psBooking.setInt(1, customerId);
        psBooking.setInt(2, roomId);
        psBooking.setDate(3, checkIn);
        psBooking.setDate(4, checkOut);
        psBooking.setString(5, bookingStatus);

        if (psBooking.executeUpdate() <= 0) {
            con.rollback();
            return -1;
        }

        ResultSet bookingKey = psBooking.getGeneratedKeys();
        int bookingId = 0;
        if (bookingKey.next()) {
            bookingId = bookingKey.getInt(1);
        } else {
            con.rollback();
            return -1;
        }

        String sqlPayment =
            "INSERT INTO Payments(BookingID, amount, payment_method, payment_status, payment_date) " +
            "VALUES(?,?,?,?,GETDATE())";
        psPayment = con.prepareStatement(sqlPayment);
        psPayment.setInt(1, bookingId);
        psPayment.setDouble(2, finalTotal);
        psPayment.setString(3, paymentMethod);
        psPayment.setString(4, "PAID".equals(payStatus) ? "PAID" : "UNPAID");

        if (psPayment.executeUpdate() <= 0) {
            con.rollback();
            return -1;
        }

        con.commit();
        return bookingId;

    } catch (Exception e) {
        if (con != null) con.rollback();
        throw e;
    } finally {
        if (rs != null) rs.close();
        if (psPrice != null) psPrice.close();
        if (psBooking != null) psBooking.close();
        if (psPayment != null) psPayment.close();
        if (con != null) {
            con.setAutoCommit(true);
            con.close();
        }
    }
}
    public java.util.Map<String, Object> getBookingInfoForPdf(int bookingId) throws Exception {
    java.util.Map<String, Object> row = new java.util.HashMap<>();

    String sql =
        "SELECT b.BookingID, b.CustomerID, b.check_in, b.check_out, b.status, " +
        "       r.RoomID, r.room_number, " +
        "       h.HotelID, h.name AS hotelName, h.address AS hotelAddress, h.city AS hotelCity, h.stars, " +
        "       rt.name AS roomTypeName, " +
        "       p.amount, p.payment_method, p.payment_status " +
        "FROM Bookings b " +
        "JOIN Rooms r ON r.RoomID = b.RoomID " +
        "JOIN Hotels h ON h.HotelID = r.HotelID " +
        "JOIN Room_types rt ON rt.RoomTypeID = r.RoomTypeID " +
        "LEFT JOIN Payments p ON p.BookingID = b.BookingID " +
        "WHERE b.BookingID = ?";

    try (Connection con = DbUtils.getConnection();
         PreparedStatement ps = con.prepareStatement(sql)) {
        ps.setInt(1, bookingId);
        try (ResultSet rs = ps.executeQuery()) {
            if (rs.next()) {
                row.put("BookingID", rs.getInt("BookingID"));
                row.put("CustomerID", rs.getInt("CustomerID"));
                row.put("check_in", rs.getDate("check_in"));
                row.put("check_out", rs.getDate("check_out"));
                row.put("status", rs.getString("status"));
                row.put("RoomID", rs.getInt("RoomID"));
                row.put("room_number", rs.getString("room_number"));
                row.put("HotelID", rs.getInt("HotelID"));
                row.put("hotelName", rs.getString("hotelName"));
                row.put("hotelAddress", rs.getString("hotelAddress"));
                row.put("hotelCity", rs.getString("hotelCity"));
                row.put("stars", rs.getInt("stars"));
                row.put("roomTypeName", rs.getString("roomTypeName"));
                row.put("amount", rs.getDouble("amount"));
                row.put("payment_method", rs.getString("payment_method"));
                row.put("payment_status", rs.getString("payment_status"));
            }
        }
    }
    return row;
}
}