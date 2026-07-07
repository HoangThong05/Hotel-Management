package model;
import utils.DbUtils;
import java.sql.*;
import java.util.ArrayList;
import java.util.List;

public class RoomDAO {

    /**
     * Lấy phòng trống theo hotelId VÀ khoảng ngày checkIn-checkOut.
     * Loại phòng đã có booking PENDING/BOOKED trùng ngày.
     */
    public List<RoomDTO> getAvailableRoomsByHotel(int hotelId, Date checkIn, Date checkOut) {
        List<RoomDTO> list = new ArrayList<>();
        String sql =
            "SELECT r.RoomID, r.HotelID, r.RoomTypeID, r.room_number, r.status, r.imageUrl, " +
            "       rt.name AS roomTypeName, rt.capacity, rt.price AS basePrice, h.stars " +
            "FROM Rooms r " +
            "JOIN Room_types rt ON r.RoomTypeID = rt.RoomTypeID " +
            "JOIN Hotels h ON r.HotelID = h.HotelID " +
            "WHERE r.HotelID = ? AND r.status = 'AVAILABLE' " +
            "AND r.RoomID NOT IN (" +
            "    SELECT b.RoomID FROM Bookings b " +
            "    WHERE b.status NOT IN ('CANCELLED','REJECTED') " +
            "    AND b.check_in < ? AND b.check_out > ?" +
            ") " +
            "ORDER BY rt.price ASC";
        try (Connection con = DbUtils.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {
            ps.setInt(1, hotelId);
            ps.setDate(2, checkOut);   // check_in < checkOut
            ps.setDate(3, checkIn);    // check_out > checkIn
            ResultSet rs = ps.executeQuery();
            while (rs.next()) {
                list.add(mapRow(rs));
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        return list;
    }

    /** Overload không ngày — dùng khi không cần lọc khoảng thời gian */
    public List<RoomDTO> getAvailableRoomsByHotel(int hotelId) {
        List<RoomDTO> list = new ArrayList<>();
        String sql =
            "SELECT r.RoomID, r.HotelID, r.RoomTypeID, r.room_number, r.status, r.imageUrl, " +
            "       rt.name AS roomTypeName, rt.capacity, rt.price AS basePrice, h.stars " +
            "FROM Rooms r " +
            "JOIN Room_types rt ON r.RoomTypeID = rt.RoomTypeID " +
            "JOIN Hotels h ON r.HotelID = h.HotelID " +
            "WHERE r.HotelID = ? AND r.status = 'AVAILABLE' " +
            "ORDER BY rt.price ASC";
        try (Connection con = DbUtils.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {
            ps.setInt(1, hotelId);
            ResultSet rs = ps.executeQuery();
            while (rs.next()) list.add(mapRow(rs));
        } catch (Exception e) {
            e.printStackTrace();
        }
        return list;
    }

    private RoomDTO mapRow(ResultSet rs) throws SQLException {
        RoomDTO r = new RoomDTO();
        r.setRoomId(rs.getInt("RoomID"));
        r.setHotelId(rs.getInt("HotelID"));
        r.setRoomTypeId(rs.getInt("RoomTypeID"));
        r.setRoomNumber(rs.getString("room_number"));
        r.setStatus(rs.getString("status"));
        r.setRoomTypeName(rs.getString("roomTypeName"));
        r.setCapacity(rs.getInt("capacity"));
        r.setImageUrl(rs.getString("imageUrl"));

        double basePrice = rs.getDouble("basePrice");
        int stars = rs.getInt("stars");
        double multiplier;
        if      (stars <= 2) multiplier = 0.7;
        else if (stars == 3) multiplier = 0.9;
        else if (stars == 4) multiplier = 1.3;
        else                 multiplier = 2.0;

        r.setPrice(Math.round((basePrice * multiplier) / 1000.0) * 1000.0);
        return r;
    }
}