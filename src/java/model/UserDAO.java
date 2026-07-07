package model;

import utils.DbUtils;
import utils.HashUtil;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.util.ArrayList;
import java.util.List;

public class UserDAO {

    // ================= LOGIN =================
    public UserDTO login(String email, String password) {
        String sql = "SELECT * FROM Users WHERE email = ?";

        try (Connection conn = DbUtils.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {

            System.out.println("DB URL = " + conn.getMetaData().getURL());
            System.out.println("DB USER = " + conn.getMetaData().getUserName());

            ps.setString(1, email);

            try (ResultSet rs = ps.executeQuery()) {
                if (rs.next()) {
                    String dbPassword = rs.getString("password");
                    boolean status = rs.getBoolean("status");
                    String hashed = HashUtil.hashSHA256(password);

                    System.out.println("DB EMAIL = " + rs.getString("email"));
                    System.out.println("DB PASSWORD = " + dbPassword);
                    System.out.println("INPUT HASHED PASSWORD = " + hashed);
                    System.out.println("STATUS = " + status);

                    if (!hashed.equals(dbPassword)) {
                        return null;
                    }

                    if (!status) {
                        return null;
                    }

                    return mapUser(rs);
                } else {
                    System.out.println("KHONG TIM THAY EMAIL TRONG DB");
                }
            }

        } catch (Exception e) {
            e.printStackTrace();
        }
        return null;
    }

    // ================= INSERT USER =================
    public boolean insertUser(String name, String email, String password, String phone, String cccd) {
        String sql = "INSERT INTO Users(name,email,password,phone,cccd,role,status,exp_points) VALUES(?,?,?,?,?,?,?,?)";

        try (Connection conn = DbUtils.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {

            String hashed = HashUtil.hashSHA256(password);

            ps.setString(1, name);
            ps.setString(2, email);
            ps.setString(3, hashed);
            ps.setString(4, phone);
            ps.setString(5, cccd);
            ps.setString(6, "CUSTOMER");
            ps.setInt(7, 1);
            ps.setInt(8, 0);

            return ps.executeUpdate() > 0;

        } catch (Exception e) {
            e.printStackTrace();
        }
        return false;
    }

    // ================= UPDATE INFO =================
    public boolean updateInfo(int userID, String name, String phone, String cccd) {
        String sql = "UPDATE Users SET name = ?, phone = ?, cccd = ? WHERE userID = ?";

        try (Connection conn = DbUtils.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {

            ps.setString(1, name);
            ps.setString(2, phone);
            ps.setString(3, cccd);
            ps.setInt(4, userID);

            return ps.executeUpdate() > 0;

        } catch (Exception e) {
            e.printStackTrace();
        }
        return false;
    }

    // ================= CHECK PASSWORD =================
    public boolean checkCurrentPassword(int userID, String currentPassword) {
        String sql = "SELECT 1 FROM Users WHERE UserID = ? AND password = ?";

        try (Connection conn = DbUtils.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {

            String hashed = HashUtil.hashSHA256(currentPassword);

            ps.setInt(1, userID);
            ps.setString(2, hashed);

            ResultSet rs = ps.executeQuery();
            return rs.next();

        } catch (Exception e) {
            e.printStackTrace();
        }
        return false;
    }

    // ================= UPDATE PASSWORD =================
    public boolean updatePassword(int userID, String newPassword) {
        String sql = "UPDATE Users SET password = ? WHERE UserID = ?";

        try (Connection conn = DbUtils.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {

            String hashed = HashUtil.hashSHA256(newPassword);

            ps.setString(1, hashed);
            ps.setInt(2, userID);

            return ps.executeUpdate() > 0;

        } catch (Exception e) {
            e.printStackTrace();
        }
        return false;
    }

    // ================= RESET PASSWORD =================
    public boolean updatePasswordByEmail(String email, String newPassword) {
        String sql = "UPDATE Users SET password = ? WHERE email = ?";

        try (Connection conn = DbUtils.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {

            String hashed = HashUtil.hashSHA256(newPassword);

            ps.setString(1, hashed);
            ps.setString(2, email);

            return ps.executeUpdate() > 0;

        } catch (Exception e) {
            e.printStackTrace();
        }
        return false;
    }

    // ================= EMAIL EXISTS =================
    public boolean emailExists(String email) {
        String sql = "SELECT 1 FROM Users WHERE email = ?";

        try (Connection conn = DbUtils.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {

            ps.setString(1, email);
            ResultSet rs = ps.executeQuery();
            return rs.next();

        } catch (Exception e) {
            e.printStackTrace();
        }
        return false;
    }

    // ================= DELETE USER =================
   public boolean deleteUser(int userID) {
    Connection con = null;
    try {
        con = DbUtils.getConnection();
        con.setAutoCommit(false);

        // 1. Xóa SupportReplies
        try (PreparedStatement ps = con.prepareStatement(
                "DELETE FROM SupportReplies WHERE UserID = ?")) {
            ps.setInt(1, userID);
            ps.executeUpdate();
        }

        // 2. Xóa SupportRequests
        try (PreparedStatement ps = con.prepareStatement(
                "DELETE FROM SupportRequests WHERE UserID = ?")) {
            ps.setInt(1, userID);
            ps.executeUpdate();
        }

        // 3. Xóa TicketBookings
        try (PreparedStatement ps = con.prepareStatement(
                "DELETE FROM TicketBookings WHERE UserID = ?")) {
            ps.setInt(1, userID);
            ps.executeUpdate();
        }

        // 4. Lấy CustomerID
        int customerID = 0;
        try (PreparedStatement ps = con.prepareStatement(
                "SELECT CustomerID FROM Customers WHERE UserID = ?")) {
            ps.setInt(1, userID);
            ResultSet rs = ps.executeQuery();
            if (rs.next()) {
                customerID = rs.getInt("CustomerID");
            }
        }

        if (customerID > 0) {
            // 5. Xóa Payments liên quan Bookings
            try (PreparedStatement ps = con.prepareStatement(
                    "DELETE FROM Payments WHERE BookingID IN (SELECT BookingID FROM Bookings WHERE CustomerID = ?)")) {
                ps.setInt(1, customerID);
                ps.executeUpdate();
            }

            // 6. Xóa Bookings
            try (PreparedStatement ps = con.prepareStatement(
                    "DELETE FROM Bookings WHERE CustomerID = ?")) {
                ps.setInt(1, customerID);
                ps.executeUpdate();
            }

            // 7. Xóa Customers
            try (PreparedStatement ps = con.prepareStatement(
                    "DELETE FROM Customers WHERE UserID = ?")) {
                ps.setInt(1, userID);
                ps.executeUpdate();
            }
        }

        // 8. Xóa Staff nếu có
        try (PreparedStatement ps = con.prepareStatement(
                "DELETE FROM Staff WHERE UserID = ?")) {
            ps.setInt(1, userID);
            ps.executeUpdate();
        }

        // 9. Xóa User
        try (PreparedStatement ps = con.prepareStatement(
                "DELETE FROM Users WHERE UserID = ?")) {
            ps.setInt(1, userID);
            int rows = ps.executeUpdate();

            con.commit();
            return rows > 0;
        }

    } catch (Exception e) {
        if (con != null) {
            try {
                con.rollback();
            } catch (Exception ignored) {
            }
        }
        e.printStackTrace();
    } finally {
        if (con != null) {
            try {
                con.setAutoCommit(true);
                con.close();
            } catch (Exception ignored) {
            }
        }
    }
    return false;
}

    // ================= GET USER BY EMAIL =================
    public UserDTO getUserByEmail(String email) {
        String sql = "SELECT * FROM Users WHERE email = ?";

        try (Connection conn = DbUtils.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {

            ps.setString(1, email);
            ResultSet rs = ps.executeQuery();

            if (rs.next()) {
                return mapUser(rs);
            }

        } catch (Exception e) {
            e.printStackTrace();
        }
        return null;
    }

    // ================= GET USER BY ID =================
    public UserDTO getUserById(int userID) {
        String sql = "SELECT * FROM Users WHERE userID = ?";

        try (Connection conn = DbUtils.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {

            ps.setInt(1, userID);

            try (ResultSet rs = ps.executeQuery()) {
                if (rs.next()) {
                    return mapUser(rs);
                }
            }

        } catch (Exception e) {
            e.printStackTrace();
        }
        return null;
    }

    // ================= GET ALL USERS =================
    public List<UserDTO> getAllUsers() {
        List<UserDTO> list = new ArrayList<>();
        String sql = "SELECT * FROM Users ORDER BY created_at DESC";

        try (Connection conn = DbUtils.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {

            while (rs.next()) {
                list.add(mapUser(rs));
            }

        } catch (Exception e) {
            e.printStackTrace();
        }
        return list;
    }

    // ================= SEARCH USERS =================
    public List<UserDTO> searchUsers(String keyword) {
        List<UserDTO> list = new ArrayList<>();
        String sql = "SELECT * FROM Users WHERE name LIKE ? OR email LIKE ? OR role LIKE ? ORDER BY created_at DESC";

        try (Connection conn = DbUtils.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {

            String kw = "%" + keyword + "%";
            ps.setString(1, kw);
            ps.setString(2, kw);
            ps.setString(3, kw);

            try (ResultSet rs = ps.executeQuery()) {
                while (rs.next()) {
                    list.add(mapUser(rs));
                }
            }

        } catch (Exception e) {
            e.printStackTrace();
        }
        return list;
    }

    // ================= UPDATE USER STATUS =================
    public boolean updateUserStatus(int userID, boolean status) {
        String sql = "UPDATE Users SET status = ? WHERE userID = ?";

        try (Connection conn = DbUtils.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {

            ps.setBoolean(1, status);
            ps.setInt(2, userID);

            return ps.executeUpdate() > 0;

        } catch (Exception e) {
            e.printStackTrace();
        }
        return false;
    }

    // ================= EXP =================
    public boolean addExpPoints(int userID, int points) {
        if (points <= 0) {
            return false;
        }

        String sql = "UPDATE Users SET exp_points = exp_points + ? WHERE userID = ?";

        try (Connection conn = DbUtils.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {

            ps.setInt(1, points);
            ps.setInt(2, userID);

            return ps.executeUpdate() > 0;

        } catch (Exception e) {
            e.printStackTrace();
        }
        return false;
    }

    public int getExpPoints(int userID) {
        String sql = "SELECT exp_points FROM Users WHERE userID = ?";

        try (Connection conn = DbUtils.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {

            ps.setInt(1, userID);
            ResultSet rs = ps.executeQuery();

            if (rs.next()) {
                return rs.getInt("exp_points");
            }

        } catch (Exception e) {
            e.printStackTrace();
        }
        return 0;
    }

    // ================= MAP USER =================
    private UserDTO mapUser(ResultSet rs) throws Exception {
        return new UserDTO(
                rs.getInt("UserID"),
                rs.getString("name"),
                rs.getString("email"),
                rs.getString("password"),
                rs.getString("phone"),
                rs.getString("cccd"),
                rs.getString("role"),
                rs.getBoolean("status"),
                rs.getInt("exp_points"),
                rs.getTimestamp("created_at")
        );
    }
}