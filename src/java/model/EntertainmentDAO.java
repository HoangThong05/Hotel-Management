package model;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.util.ArrayList;
import utils.DbUtils;

public class EntertainmentDAO {

    public ArrayList<EntertainmentDTO> getAllEntertainment() {
        ArrayList<EntertainmentDTO> list = new ArrayList<>();
        try (Connection conn = DbUtils.getConnection();
             PreparedStatement ps = conn.prepareStatement("SELECT * FROM Entertainment");
             ResultSet rs = ps.executeQuery()) {
            while (rs.next()) list.add(mapRow(rs));
        } catch (Exception e) { e.printStackTrace(); }
        return list;
    }

    public ArrayList<EntertainmentDTO> searchEntertainment(String keyword) {
        ArrayList<EntertainmentDTO> list = new ArrayList<>();
        String sql = "SELECT e.* FROM Entertainment e "
                   + "LEFT JOIN Destinations d ON e.DestinationID = d.DestinationID "
                   + "WHERE e.name    COLLATE Latin1_General_CI_AI LIKE ? "
                   + "   OR d.name    COLLATE Latin1_General_CI_AI LIKE ? "
                   + "   OR e.address COLLATE Latin1_General_CI_AI LIKE ?";
        try (Connection conn = DbUtils.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            String kw = "%" + keyword + "%";
            ps.setString(1, kw); ps.setString(2, kw); ps.setString(3, kw);
            ResultSet rs = ps.executeQuery();
            while (rs.next()) list.add(mapRow(rs));
        } catch (Exception e) { e.printStackTrace(); }
        return list;
    }

    public ArrayList<EntertainmentDTO> getTop6Hot() {
        ArrayList<EntertainmentDTO> list = new ArrayList<>();
        String sql = "SELECT TOP 6 * FROM Entertainment ORDER BY bookedCount DESC";
        try (Connection conn = DbUtils.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {
            while (rs.next()) list.add(mapRow(rs));
        } catch (Exception e) { e.printStackTrace(); }
        return list;
    }

    public ArrayList<EntertainmentDTO> getTop6Parks() {
        ArrayList<EntertainmentDTO> list = new ArrayList<>();
        // ✅ Fix: bỏ 3 dấu nháy đơn thừa, dùng ? thay vì hardcode string để tránh lỗi encoding
        String sql = "SELECT TOP 6 * FROM Entertainment WHERE " +
            "name COLLATE Latin1_General_CI_AI LIKE N'%công viên%' OR " +
            "name COLLATE Latin1_General_CI_AI LIKE N'%vinwonders%' OR " +
            "name COLLATE Latin1_General_CI_AI LIKE N'%sun world%' OR " +
            "name COLLATE Latin1_General_CI_AI LIKE N'%cáp treo%' OR " +
            "name COLLATE Latin1_General_CI_AI LIKE N'%cap treo%' OR " +
            "name COLLATE Latin1_General_CI_AI LIKE N'%vui choi%' OR " +
            "name COLLATE Latin1_General_CI_AI LIKE N'%vui chơi%' OR " +
            "name COLLATE Latin1_General_CI_AI LIKE N'%theme park%' " +
            "ORDER BY bookedCount DESC";
        try (Connection conn = DbUtils.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {
            while (rs.next()) list.add(mapRow(rs));
        } catch (Exception e) { e.printStackTrace(); }
        return list;
    }

    public EntertainmentDTO getEntertainmentByID(int id) {
        try (Connection conn = DbUtils.getConnection();
             PreparedStatement ps = conn.prepareStatement("SELECT * FROM Entertainment WHERE EntertainmentID = ?")) {
            ps.setInt(1, id);
            ResultSet rs = ps.executeQuery();
            if (rs.next()) return mapRow(rs);
        } catch (Exception e) { e.printStackTrace(); }
        return null;
    }

    public void incrementBookedCount(int id) {
        try (Connection conn = DbUtils.getConnection();
             PreparedStatement ps = conn.prepareStatement(
                "UPDATE Entertainment SET bookedCount = bookedCount + 1 WHERE EntertainmentID = ?")) {
            ps.setInt(1, id);
            ps.executeUpdate();
        } catch (Exception e) { e.printStackTrace(); }
    }

    public boolean addReview(int entertainmentId, double newRating) {
        String sql =
            "UPDATE Entertainment " +
            "SET rating = ROUND((rating * reviewCount + ?) / (reviewCount + 1.0), 1), " +
            "    reviewCount = reviewCount + 1 " +
            "WHERE EntertainmentID = ?";
        try (Connection conn = DbUtils.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setDouble(1, newRating);
            ps.setInt(2, entertainmentId);
            return ps.executeUpdate() > 0;
        } catch (Exception e) { e.printStackTrace(); return false; }
    }

    private EntertainmentDTO mapRow(ResultSet rs) throws Exception {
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
        e.setDiscountType(rs.getString("discount_type"));
        e.setDiscountPercent(rs.getInt("discount_percent"));
        e.setComboDescription(rs.getString("combo_description"));
        return e;
    }
}