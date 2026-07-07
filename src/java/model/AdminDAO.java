package model;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import utils.DbUtils;

public class AdminDAO {

    public int countUsers() throws Exception {
        String sql = "SELECT COUNT(*) FROM Users";
        try (Connection con = DbUtils.getConnection();
             PreparedStatement ps = con.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {
            if (rs.next()) {
                return rs.getInt(1);
            }
        }
        return 0;
    }

    public int countBookings() throws Exception {
        String sql = "SELECT COUNT(*) FROM Bookings";
        try (Connection con = DbUtils.getConnection();
             PreparedStatement ps = con.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {
            if (rs.next()) {
                return rs.getInt(1);
            }
        }
        return 0;
    }

    public int countCustomers() throws Exception {
        String sql = "SELECT COUNT(*) FROM Users WHERE role = 'CUSTOMER'";
        try (Connection con = DbUtils.getConnection();
             PreparedStatement ps = con.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {
            if (rs.next()) {
                return rs.getInt(1);
            }
        }
        return 0;
    }

    public int countManagers() throws Exception {
        String sql = "SELECT COUNT(*) FROM Users WHERE role = 'MANAGER'";
        try (Connection con = DbUtils.getConnection();
             PreparedStatement ps = con.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {
            if (rs.next()) {
                return rs.getInt(1);
            }
        }
        return 0;
    }

    public int countStaff() throws Exception {
        String sql = "SELECT COUNT(*) FROM Users WHERE role = 'STAFF'";
        try (Connection con = DbUtils.getConnection();
             PreparedStatement ps = con.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {
            if (rs.next()) {
                return rs.getInt(1);
            }
        }
        return 0;
    }
}