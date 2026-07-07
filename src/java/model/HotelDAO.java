package model;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.Date;
import java.util.ArrayList;
import java.util.List;
import utils.DbUtils;

public class HotelDAO {

    private HotelDTO mapRow(ResultSet rs) throws Exception {
        HotelDTO h = new HotelDTO();
        h.setHotelID(rs.getInt("HotelID"));
        h.setDestinationID(rs.getInt("DestinationID"));
        h.setName(rs.getString("name"));
        h.setAddress(rs.getString("address"));
        h.setCity(rs.getString("city"));
        h.setDescription(rs.getString("description"));
        h.setRating(rs.getDouble("rating"));
        h.setImageUrl(rs.getString("imageUrl"));
        h.setStars(rs.getInt("stars"));
        h.setPricePerNight(rs.getDouble("pricePerNight"));
        h.setReviewCount(rs.getInt("reviewCount"));
        h.setAmenities(rs.getString("amenities"));
        return h;
    }

    public List<HotelDTO> searchHotelsAvailable(String destination,
            Date checkIn, Date checkOut, int capacity) throws Exception {
        List<HotelDTO> list = new ArrayList<>();
        // Chỉ lấy khách sạn có ÍT NHẤT 1 phòng không bị book trong khoảng checkIn-checkOut
        String sql =
            "SELECT DISTINCT h.HotelID, h.DestinationID, h.name, h.address, h.city, " +
            "h.description, h.rating, h.imageUrl, h.stars, h.pricePerNight, h.reviewCount, h.amenities " +
            "FROM Hotels h " +
            "JOIN Destinations d ON d.DestinationID = h.DestinationID " +
            "WHERE (h.name LIKE ? OR h.city LIKE ? OR d.name LIKE ? OR d.city LIKE ?) " +
            "AND EXISTS (" +
            "    SELECT 1 FROM Rooms r " +
            "    JOIN Room_types rt ON r.RoomTypeID = rt.RoomTypeID " +
            "    WHERE r.HotelID = h.HotelID " +
            "    AND rt.capacity >= ? " +
            "    AND r.RoomID NOT IN (" +
            "        SELECT b.RoomID FROM Bookings b " +
            "        WHERE b.status NOT IN ('CANCELLED','REJECTED') " +
            "        AND b.check_in < ? AND b.check_out > ?" +
            "    )" +
            ") " +
            "ORDER BY h.rating DESC";
        try (Connection con = DbUtils.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {
            ps.setString(1, "%" + destination + "%");
            ps.setString(2, "%" + destination + "%");
            ps.setString(3, "%" + destination + "%");
            ps.setString(4, "%" + destination + "%");
            ps.setInt(5, capacity);
            ps.setDate(6, checkOut);
            ps.setDate(7, checkIn);
            try (ResultSet rs = ps.executeQuery()) {
                while (rs.next()) list.add(mapRow(rs));
            }
        }
        return list;
    }

    public List<HotelDTO> getHotelsByDestination(int destinationId) throws Exception {
        List<HotelDTO> list = new ArrayList<>();
        String sql =
            "SELECT HotelID, DestinationID, name, address, city, description, " +
            "rating, imageUrl, stars, pricePerNight, reviewCount, amenities " +
            "FROM Hotels WHERE DestinationID=? ORDER BY rating DESC";
        try (Connection con = DbUtils.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {
            ps.setInt(1, destinationId);
            try (ResultSet rs = ps.executeQuery()) {
                while (rs.next()) list.add(mapRow(rs));
            }
        }
        return list;
    }

    public List<HotelDTO> getAllHotels() throws Exception {
        List<HotelDTO> list = new ArrayList<>();
        String sql =
            "SELECT HotelID, DestinationID, name, address, city, description, " +
            "rating, imageUrl, stars, pricePerNight, reviewCount, amenities " +
            "FROM Hotels ORDER BY rating DESC";
        try (Connection con = DbUtils.getConnection();
             PreparedStatement ps = con.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {
            while (rs.next()) list.add(mapRow(rs));
        }
        return list;
    }

    public HotelDTO findById(int hotelId) throws Exception {
        String sql =
            "SELECT HotelID, DestinationID, name, address, city, description, " +
            "rating, imageUrl, stars, pricePerNight, reviewCount, amenities " +
            "FROM Hotels WHERE HotelID=?";
        try (Connection con = DbUtils.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {
            ps.setInt(1, hotelId);
            try (ResultSet rs = ps.executeQuery()) {
                if (rs.next()) return mapRow(rs);
            }
        }
        return null;
    }

    /**
     * Thêm đánh giá: tính lại rating trung bình và tăng reviewCount
     * rating mới = (rating_cũ * reviewCount + ratingMới) / (reviewCount + 1)
     */
    public boolean addReview(int hotelId, double newRating) throws Exception {
        String sql =
            "UPDATE Hotels " +
            "SET rating = ROUND((rating * reviewCount + ?) / (reviewCount + 1.0), 1), " +
            "    reviewCount = reviewCount + 1 " +
            "WHERE HotelID = ?";
        try (Connection con = DbUtils.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {
            ps.setDouble(1, newRating);
            ps.setInt(2, hotelId);
            return ps.executeUpdate() > 0;
        }
    }

    // ===== ADMIN / HOTEL MANAGEMENT =====

    /** Tạo khách sạn mới, trả về HotelID vừa tạo */
    public int createHotelAndReturnId(HotelDTO hotel) throws Exception {
        String sql = "INSERT INTO Hotels(DestinationID, name, address, city, description, rating, imageUrl, stars, pricePerNight, reviewCount, amenities) " +
                     "VALUES(?,?,?,?,?,?,?,?,?,0,'')";
        try (Connection con = DbUtils.getConnection();
             PreparedStatement ps = con.prepareStatement(sql, PreparedStatement.RETURN_GENERATED_KEYS)) {
            ps.setInt(1, hotel.getDestinationID());
            ps.setString(2, hotel.getName());
            ps.setString(3, hotel.getAddress());
            ps.setString(4, hotel.getCity());
            ps.setString(5, hotel.getDescription());
            ps.setDouble(6, hotel.getRating());
            ps.setString(7, hotel.getImageUrl() != null ? hotel.getImageUrl() : "default.jpg");
            ps.setInt(8, hotel.getStars() > 0 ? hotel.getStars() : 3);
            ps.setDouble(9, hotel.getPricePerNight() > 0 ? hotel.getPricePerNight() : 500000);
            ps.executeUpdate();
            try (ResultSet rs = ps.getGeneratedKeys()) {
                if (rs.next()) return rs.getInt(1);
            }
        }
        return -1;
    }

    /** Tạo 3 phòng mặc định cho khách sạn mới (RoomTypeID 1,2,3) */
    public void createDefaultRoomsForHotel(int hotelID) throws Exception {
        // Lấy các RoomTypeID có trong Room_types
        String sqlTypes = "SELECT TOP 3 RoomTypeID FROM Room_types ORDER BY RoomTypeID ASC";
        List<Integer> typeIds = new ArrayList<>();
        try (Connection con = DbUtils.getConnection();
             PreparedStatement ps = con.prepareStatement(sqlTypes);
             ResultSet rs = ps.executeQuery()) {
            while (rs.next()) typeIds.add(rs.getInt("RoomTypeID"));
        }
        if (typeIds.isEmpty()) return;
        String sqlInsert = "INSERT INTO Rooms(HotelID, RoomTypeID, room_number, status) VALUES(?,?,?,?)";
        try (Connection con = DbUtils.getConnection();
             PreparedStatement ps = con.prepareStatement(sqlInsert)) {
            for (int i = 0; i < typeIds.size(); i++) {
                ps.setInt(1, hotelID);
                ps.setInt(2, typeIds.get(i));
                ps.setString(3, "10" + (i + 1));
                ps.setString(4, "AVAILABLE");
                ps.addBatch();
            }
            ps.executeBatch();
        }
    }

    /** Xóa khách sạn — chỉ xóa được nếu không có booking đang hoạt động */
    public boolean deleteHotel(int hotelID) throws Exception {
        // Kiểm tra có booking PENDING/BOOKED không
        String sqlCheck = "SELECT COUNT(*) FROM Bookings b JOIN Rooms r ON b.RoomID = r.RoomID " +
                          "WHERE r.HotelID = ? AND b.status NOT IN ('CANCELLED','REJECTED')";
        try (Connection con = DbUtils.getConnection();
             PreparedStatement ps = con.prepareStatement(sqlCheck)) {
            ps.setInt(1, hotelID);
            try (ResultSet rs = ps.executeQuery()) {
                if (rs.next() && rs.getInt(1) > 0) return false; // còn booking
            }
        }
        String sql = "DELETE FROM Hotels WHERE HotelID = ?";
        try (Connection con = DbUtils.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {
            ps.setInt(1, hotelID);
            return ps.executeUpdate() > 0;
        }
    }

    /** Tìm khách sạn theo tên hoặc thành phố (admin) */
    public List<HotelDTO> searchHotels(String keyword) throws Exception {
        List<HotelDTO> list = new ArrayList<>();
        String sql = "SELECT HotelID, DestinationID, name, address, city, description, " +
                     "rating, imageUrl, stars, pricePerNight, reviewCount, amenities " +
                     "FROM Hotels WHERE name LIKE ? OR city LIKE ? ORDER BY rating DESC";
        try (Connection con = DbUtils.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {
            String kw = "%" + keyword + "%";
            ps.setString(1, kw); ps.setString(2, kw);
            try (ResultSet rs = ps.executeQuery()) {
                while (rs.next()) list.add(mapRow(rs));
            }
        }
        return list;
    }

    /** Alias cho findById — dùng trong UpdateHotelController */
    public HotelDTO getHotelById(int hotelId) throws Exception {
        return findById(hotelId);
    }

    /** Cập nhật thông tin khách sạn */
    public boolean updateHotel(HotelDTO hotel) throws Exception {
        String sql = "UPDATE Hotels SET DestinationID=?, name=?, address=?, city=?, " +
                     "description=?, rating=? WHERE HotelID=?";
        try (Connection con = DbUtils.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {
            ps.setInt(1, hotel.getDestinationID());
            ps.setString(2, hotel.getName());
            ps.setString(3, hotel.getAddress());
            ps.setString(4, hotel.getCity());
            ps.setString(5, hotel.getDescription());
            ps.setDouble(6, hotel.getRating());
            ps.setInt(7, hotel.getHotelID());
            return ps.executeUpdate() > 0;
        }
    }


    public java.util.List<java.util.Map<String,Object>> getAllHotelsWithRoomCount() throws Exception {
        java.util.List<java.util.Map<String,Object>> list = new java.util.ArrayList<>();
        String sql =
            "SELECT h.HotelID, h.name, h.address, h.city, h.description, " +
            "       h.rating, h.stars, h.pricePerNight, h.reviewCount, h.amenities, h.imageUrl, " +
            "       d.name AS destinationName, " +
            "       COUNT(r.RoomID) AS roomCount " +
            "FROM Hotels h " +
            "LEFT JOIN Destinations d ON d.DestinationID = h.DestinationID " +
            "LEFT JOIN Rooms r ON r.HotelID = h.HotelID " +
            "GROUP BY h.HotelID, h.name, h.address, h.city, h.description, " +
            "         h.rating, h.stars, h.pricePerNight, h.reviewCount, h.amenities, h.imageUrl, d.name " +
            "ORDER BY h.HotelID ASC";
        try (Connection con = DbUtils.getConnection();
             java.sql.PreparedStatement ps = con.prepareStatement(sql);
             java.sql.ResultSet rs = ps.executeQuery()) {
            while (rs.next()) {
                java.util.Map<String,Object> row = new java.util.HashMap<>();
                row.put("hotelID",         rs.getInt("HotelID"));
                row.put("name",            rs.getString("name"));
                row.put("address",         rs.getString("address"));
                row.put("city",            rs.getString("city"));
                row.put("description",     rs.getString("description"));
                row.put("rating",          rs.getDouble("rating"));
                row.put("stars",           rs.getInt("stars"));
                row.put("pricePerNight",   rs.getLong("pricePerNight"));
                row.put("reviewCount",     rs.getInt("reviewCount"));
                row.put("amenities",       rs.getString("amenities"));
                row.put("imageUrl",        rs.getString("imageUrl"));
                row.put("destinationName", rs.getString("destinationName"));
                row.put("roomCount",       rs.getInt("roomCount"));
                list.add(row);
            }
        }
        return list;
    }

}