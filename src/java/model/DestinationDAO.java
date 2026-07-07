package model;

import java.sql.*;
import java.util.*;
import utils.DbUtils;

public class DestinationDAO {
    public List<DestinationDTO> getAllDestinations() throws Exception {
        List<DestinationDTO> list = new ArrayList<>();
        String sql = "SELECT d.DestinationID, d.name, d.city, d.country, d.description, d.image_url, " +
                     "COUNT(h.HotelID) AS hotelCount " +
                     "FROM Destinations d " +
                     "LEFT JOIN Hotels h ON h.DestinationID = d.DestinationID " +
                     "GROUP BY d.DestinationID, d.name, d.city, d.country, d.description, d.image_url";
        try (Connection con = DbUtils.getConnection();
             PreparedStatement ps = con.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {
            while (rs.next()) {
                DestinationDTO d = new DestinationDTO();
                d.setDestinationID(rs.getInt("DestinationID"));
                d.setName(rs.getString("name"));
                d.setCity(rs.getString("city"));
                d.setCountry(rs.getString("country"));
                d.setDescription(rs.getString("description"));
                d.setImageUrl(rs.getString("image_url"));
                d.setHotelCount(rs.getInt("hotelCount"));
                list.add(d);
            }
        }
        return list;
    }
}