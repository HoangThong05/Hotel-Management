package model;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.util.ArrayList;
import java.util.List;
import utils.DbUtils;

public class SupportDAO {

    public boolean createSupportRequest(int userID, Integer bookingID, String category,
            String priority, String subject, String message,
            String fileName, String filePath) throws Exception {

        String sql = "INSERT INTO dbo.SupportRequests(UserID, BookingID, Category, Priority, Subject, Message, Status, FileName, FilePath) "
                + "VALUES(?,?,?,?,?,?,?,?,?)";

        try (Connection con = DbUtils.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {

            ps.setInt(1, userID);

            if (bookingID == null) {
                ps.setNull(2, java.sql.Types.INTEGER);
            } else {
                ps.setInt(2, bookingID);
            }

            ps.setString(3, category);
            ps.setString(4, priority);
            ps.setString(5, subject);
            ps.setString(6, message);
            ps.setString(7, "OPEN");
            ps.setString(8, fileName);
            ps.setString(9, filePath);

            return ps.executeUpdate() > 0;
        }
    }

    public List<SupportRequestDTO> getAllSupportRequests() throws Exception {
        List<SupportRequestDTO> list = new ArrayList<>();

        String sql =
            "SELECT sr.RequestID, sr.UserID, sr.BookingID, sr.Category, sr.Priority, sr.Subject, sr.Message, sr.Status, sr.CreatedAt, sr.FileName, sr.FilePath, " +
            "       u.name AS customerName, u.email AS customerEmail " +
            "FROM dbo.SupportRequests sr " +
            "JOIN dbo.Users u ON sr.UserID = u.UserID " +
            "ORDER BY " +
            "   CASE sr.Priority " +
            "       WHEN 'HIGH' THEN 1 " +
            "       WHEN 'MEDIUM' THEN 2 " +
            "       WHEN 'LOW' THEN 3 " +
            "       ELSE 4 " +
            "   END, sr.CreatedAt DESC";

        try (Connection con = DbUtils.getConnection();
             PreparedStatement ps = con.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {

            while (rs.next()) {
                SupportRequestDTO dto = mapSupportRequest(rs);
                dto.setCustomerName(rs.getString("customerName"));
                dto.setCustomerEmail(rs.getString("customerEmail"));
                list.add(dto);
            }
        }

        return list;
    }

    public List<SupportRequestDTO> getSupportRequestsByUserId(int userID) throws Exception {
        List<SupportRequestDTO> list = new ArrayList<>();

        String sql =
            "SELECT RequestID, UserID, BookingID, Category, Priority, Subject, Message, Status, CreatedAt, FileName, FilePath " +
            "FROM dbo.SupportRequests " +
            "WHERE UserID = ? " +
            "ORDER BY CreatedAt DESC";

        try (Connection con = DbUtils.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {

            ps.setInt(1, userID);

            try (ResultSet rs = ps.executeQuery()) {
                while (rs.next()) {
                    list.add(mapSupportRequest(rs));
                }
            }
        }

        return list;
    }

    public SupportRequestDTO getSupportRequestById(int requestID) throws Exception {
        String sql =
            "SELECT sr.RequestID, sr.UserID, sr.BookingID, sr.Category, sr.Priority, sr.Subject, sr.Message, sr.Status, sr.CreatedAt, sr.FileName, sr.FilePath, " +
            "       u.name AS customerName, u.email AS customerEmail " +
            "FROM dbo.SupportRequests sr " +
            "JOIN dbo.Users u ON sr.UserID = u.UserID " +
            "WHERE sr.RequestID = ?";

        try (Connection con = DbUtils.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {

            ps.setInt(1, requestID);

            try (ResultSet rs = ps.executeQuery()) {
                if (rs.next()) {
                    SupportRequestDTO dto = mapSupportRequest(rs);
                    dto.setCustomerName(rs.getString("customerName"));
                    dto.setCustomerEmail(rs.getString("customerEmail"));
                    return dto;
                }
            }
        }

        return null;
    }

    public SupportRequestDTO getSupportRequestByIdAndUserId(int requestID, int userID) throws Exception {
        String sql =
            "SELECT sr.RequestID, sr.UserID, sr.BookingID, sr.Category, sr.Priority, sr.Subject, sr.Message, sr.Status, sr.CreatedAt, sr.FileName, sr.FilePath, " +
            "       u.name AS customerName, u.email AS customerEmail " +
            "FROM dbo.SupportRequests sr " +
            "JOIN dbo.Users u ON sr.UserID = u.UserID " +
            "WHERE sr.RequestID = ? AND sr.UserID = ?";

        try (Connection con = DbUtils.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {

            ps.setInt(1, requestID);
            ps.setInt(2, userID);

            try (ResultSet rs = ps.executeQuery()) {
                if (rs.next()) {
                    SupportRequestDTO dto = mapSupportRequest(rs);
                    dto.setCustomerName(rs.getString("customerName"));
                    dto.setCustomerEmail(rs.getString("customerEmail"));
                    return dto;
                }
            }
        }

        return null;
    }

    public List<SupportReplyDTO> getRepliesByRequestId(int requestID) throws Exception {
        List<SupportReplyDTO> list = new ArrayList<>();

        String sql =
            "SELECT sr.ReplyID, sr.RequestID, sr.UserID, sr.Message, sr.CreatedAt, " +
            "       u.name AS senderName, u.role AS senderRole " +
            "FROM dbo.SupportReplies sr " +
            "JOIN dbo.Users u ON sr.UserID = u.UserID " +
            "WHERE sr.RequestID = ? " +
            "ORDER BY sr.CreatedAt ASC";

        try (Connection con = DbUtils.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {

            ps.setInt(1, requestID);

            try (ResultSet rs = ps.executeQuery()) {
                while (rs.next()) {
                    SupportReplyDTO dto = new SupportReplyDTO();
                    dto.setReplyID(rs.getInt("ReplyID"));
                    dto.setRequestID(rs.getInt("RequestID"));
                    dto.setUserID(rs.getInt("UserID"));
                    dto.setReplyMessage(rs.getString("Message"));
                    dto.setCreatedAt(rs.getTimestamp("CreatedAt"));
                    dto.setSenderName(rs.getString("senderName"));
                    dto.setSenderRole(rs.getString("senderRole"));
                    list.add(dto);
                }
            }
        }

        return list;
    }

    public boolean addReply(int requestID, int userID, String replyMessage) throws Exception {
        String sql =
            "INSERT INTO dbo.SupportReplies(RequestID, UserID, Message) VALUES(?,?,?)";

        try (Connection con = DbUtils.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {

            ps.setInt(1, requestID);
            ps.setInt(2, userID);
            ps.setString(3, replyMessage);

            return ps.executeUpdate() > 0;
        }
    }

    public boolean updateRequestStatusAndPriority(int requestID, String status, String priority) throws Exception {
        String sql = "UPDATE dbo.SupportRequests SET Status = ?, Priority = ? WHERE RequestID = ?";

        try (Connection con = DbUtils.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {

            ps.setString(1, status);
            ps.setString(2, priority);
            ps.setInt(3, requestID);

            return ps.executeUpdate() > 0;
        }
    }

    public boolean updateRequestStatus(int requestID, String status) throws Exception {
        String sql = "UPDATE dbo.SupportRequests SET Status = ? WHERE RequestID = ?";

        try (Connection con = DbUtils.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {

            ps.setString(1, status);
            ps.setInt(2, requestID);

            return ps.executeUpdate() > 0;
        }
    }

    public boolean deleteRequest(int requestID) throws Exception {
        String sqlReplies = "DELETE FROM dbo.SupportReplies WHERE RequestID = ?";
        try (Connection con = DbUtils.getConnection();
             PreparedStatement ps = con.prepareStatement(sqlReplies)) {
            ps.setInt(1, requestID);
            ps.executeUpdate();
        }

        String sqlReq = "DELETE FROM dbo.SupportRequests WHERE RequestID = ?";
        try (Connection con = DbUtils.getConnection();
             PreparedStatement ps = con.prepareStatement(sqlReq)) {
            ps.setInt(1, requestID);
            return ps.executeUpdate() > 0;
        }
    }

    private SupportRequestDTO mapSupportRequest(ResultSet rs) throws Exception {
        SupportRequestDTO dto = new SupportRequestDTO();
        dto.setRequestID(rs.getInt("RequestID"));
        dto.setUserID(rs.getInt("UserID"));

        int bookingID = rs.getInt("BookingID");
        if (rs.wasNull()) {
            dto.setBookingID(null);
        } else {
            dto.setBookingID(bookingID);
        }

        dto.setCategory(rs.getString("Category"));
        dto.setPriority(rs.getString("Priority"));
        dto.setSubject(rs.getString("Subject"));
        dto.setMessage(rs.getString("Message"));
        dto.setStatus(rs.getString("Status"));
        dto.setCreatedAt(rs.getTimestamp("CreatedAt"));
        dto.setFileName(rs.getString("FileName"));
        dto.setFilePath(rs.getString("FilePath"));
        return dto;
    }
}