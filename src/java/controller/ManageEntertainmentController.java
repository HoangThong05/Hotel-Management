package controller;

import java.io.IOException;
import java.sql.*;
import java.util.*;
import javax.servlet.ServletException;
import javax.servlet.http.*;
import model.DestinationDAO;
import model.UserDTO;
import utils.DbUtils;

public class ManageEntertainmentController extends HttpServlet {

    private boolean isAdmin(HttpServletRequest req, HttpServletResponse res)
            throws IOException, ServletException {
        HttpSession s = req.getSession(false);
        UserDTO u = (s != null) ? (UserDTO) s.getAttribute("user") : null;
        if (u == null) { res.sendRedirect("login.jsp"); return false; }
        if (!"ADMIN".equals(u.getRole())) {
            req.getRequestDispatcher("e403.jsp").forward(req, res); return false;
        }
        return true;
    }

    private void loadAndForward(HttpServletRequest req, HttpServletResponse res)
            throws Exception {
        List<Map<String,Object>> list = new ArrayList<>();
        String sql = "SELECT EntertainmentID, DestinationID, name, address, description, " +
                     "price, rating, reviewCount, bookedCount, image_url, discount_type, discount_percent " +
                     "FROM Entertainment ORDER BY EntertainmentID ASC";
        try (Connection con = DbUtils.getConnection();
             PreparedStatement ps = con.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {
            while (rs.next()) {
                Map<String,Object> row = new HashMap<>();
                row.put("entertainmentID", rs.getInt("EntertainmentID"));
                row.put("destinationID",   rs.getInt("DestinationID"));
                row.put("name",            rs.getString("name"));
                row.put("address",         rs.getString("address"));
                row.put("description",     rs.getString("description"));
                row.put("price",           rs.getDouble("price"));
                row.put("rating",          rs.getDouble("rating"));
                row.put("reviewCount",     rs.getInt("reviewCount"));
                row.put("bookedCount",     rs.getInt("bookedCount"));
                row.put("imageUrl",        rs.getString("image_url"));
                row.put("discountType",    rs.getString("discount_type"));
                row.put("discountPercent", rs.getObject("discount_percent"));
                list.add(row);
            }
        }
        req.setAttribute("entertainments", list);
        req.setAttribute("destinations", new DestinationDAO().getAllDestinations());
        req.getRequestDispatcher("manage_entertainment.jsp").forward(req, res);
    }

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse res)
            throws ServletException, IOException {
        if (!isAdmin(req, res)) return;
        try { loadAndForward(req, res); }
        catch (Exception e) {
            e.printStackTrace();
            req.setAttribute("error", "Lỗi: " + e.getMessage());
            req.setAttribute("entertainments", new java.util.ArrayList<>());
            req.setAttribute("destinations", new java.util.ArrayList<>());
            req.getRequestDispatcher("manage_entertainment.jsp").forward(req, res);
        }
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse res)
            throws ServletException, IOException {
        if (!isAdmin(req, res)) return;
        req.setCharacterEncoding("UTF-8");
        String action = req.getParameter("action");
        try {
            if ("adminCreateEntertainment".equals(action)) {
                insertEnt(req); req.getSession().setAttribute("message", "✅ Thêm thành công!");
            } else if ("adminUpdateEntertainment".equals(action)) {
                updateEnt(req); req.getSession().setAttribute("message", "✅ Cập nhật thành công!");
            } else if ("deleteEntertainment".equals(action)) {
                deleteEnt(req); req.getSession().setAttribute("message", "✅ Đã xóa!");
            }
        } catch (Exception e) {
            e.printStackTrace(); req.getSession().setAttribute("error", "Lỗi: " + e.getMessage());
        }
        res.sendRedirect("MainController?action=manageEntertainment");
    }

    private void insertEnt(HttpServletRequest req) throws Exception {
        String discType = req.getParameter("discountType");
        String discPctStr = req.getParameter("discountPercent");
        Integer discPct = (discPctStr != null && !discPctStr.trim().isEmpty()) ? Integer.parseInt(discPctStr) : null;
        String imageUrl = req.getParameter("imageUrl");
        if (imageUrl == null || imageUrl.trim().isEmpty()) imageUrl = "default.jpg";
        String sql = "INSERT INTO Entertainment(DestinationID,name,address,description,price,rating,reviewCount,bookedCount,image_url,discount_type,discount_percent) VALUES(?,?,?,?,?,8.0,0,0,?,?,?)";
        try (Connection con = DbUtils.getConnection(); PreparedStatement ps = con.prepareStatement(sql)) {
            ps.setInt(1, Integer.parseInt(req.getParameter("destinationID")));
            ps.setString(2, req.getParameter("name"));
            ps.setString(3, req.getParameter("address"));
            ps.setString(4, req.getParameter("description"));
            ps.setDouble(5, Double.parseDouble(req.getParameter("price")));
            ps.setString(6, imageUrl);
            ps.setString(7, (discType != null && !discType.isEmpty()) ? discType : null);
            if (discPct != null) ps.setInt(8, discPct); else ps.setNull(8, java.sql.Types.INTEGER);
            ps.executeUpdate();
        }
    }

    private void updateEnt(HttpServletRequest req) throws Exception {
        String discType = req.getParameter("discountType");
        String discPctStr = req.getParameter("discountPercent");
        Integer discPct = (discPctStr != null && !discPctStr.trim().isEmpty()) ? Integer.parseInt(discPctStr) : null;
        String sql = "UPDATE Entertainment SET DestinationID=?,name=?,address=?,description=?,price=?,discount_type=?,discount_percent=? WHERE EntertainmentID=?";
        try (Connection con = DbUtils.getConnection(); PreparedStatement ps = con.prepareStatement(sql)) {
            ps.setInt(1, Integer.parseInt(req.getParameter("destinationID")));
            ps.setString(2, req.getParameter("name"));
            ps.setString(3, req.getParameter("address"));
            ps.setString(4, req.getParameter("description"));
            ps.setDouble(5, Double.parseDouble(req.getParameter("price")));
            ps.setString(6, (discType != null && !discType.isEmpty()) ? discType : null);
            if (discPct != null) ps.setInt(7, discPct); else ps.setNull(7, java.sql.Types.INTEGER);
            ps.setInt(8, Integer.parseInt(req.getParameter("entertainmentID")));
            ps.executeUpdate();
        }
    }

    private void deleteEnt(HttpServletRequest req) throws Exception {
        int id = Integer.parseInt(req.getParameter("entertainmentID"));
        try (Connection con = DbUtils.getConnection();
             PreparedStatement ps = con.prepareStatement("DELETE FROM Entertainment WHERE EntertainmentID=?")) {
            ps.setInt(1, id); ps.executeUpdate();
        }
    }
}