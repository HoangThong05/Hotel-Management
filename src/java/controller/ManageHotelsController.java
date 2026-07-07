package controller;

import java.io.IOException;
import java.sql.*;
import java.util.List;
import java.util.Map;
import javax.servlet.ServletException;
import javax.servlet.http.*;
import model.DestinationDAO;
import model.HotelDAO;
import model.UserDTO;
import utils.DbUtils;

public class ManageHotelsController extends HttpServlet {

    private boolean isAdmin(HttpServletRequest request, HttpServletResponse response)
            throws IOException, ServletException {
        HttpSession session = request.getSession(false);
        UserDTO user = (session != null) ? (UserDTO) session.getAttribute("user") : null;
        if (user == null) { response.sendRedirect("login.jsp"); return false; }
        if (!"ADMIN".equals(user.getRole())) {
            request.getRequestDispatcher("e403.jsp").forward(request, response); return false;
        }
        return true;
    }

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        if (!isAdmin(request, response)) return;
        try {
            HotelDAO dao = new HotelDAO();
            DestinationDAO ddao = new DestinationDAO();
            request.setAttribute("hotels", dao.getAllHotelsWithRoomCount());
            request.setAttribute("destinations", ddao.getAllDestinations());
            request.getRequestDispatcher("manage_hotels.jsp").forward(request, response);
        } catch (Exception e) {
            e.printStackTrace();
            request.setAttribute("error", "Lỗi: " + e.getMessage());
            request.getRequestDispatcher("manage_hotels.jsp").forward(request, response);
        }
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        if (!isAdmin(request, response)) return;
        request.setCharacterEncoding("UTF-8");
        String action = request.getParameter("action");
        try {
            if ("adminCreateHotel".equals(action)) {
                createHotel(request, response);
            } else if ("adminUpdateHotel".equals(action)) {
                updateHotel(request, response);
            } else if ("deleteHotel".equals(action)) {
                deleteHotel(request, response);
            } else {
                doGet(request, response);
            }
        } catch (Exception e) {
            e.printStackTrace();
            request.getSession().setAttribute("error", "Lỗi: " + e.getMessage());
            response.sendRedirect("MainController?action=manageHotels");
        }
    }

    private void createHotel(HttpServletRequest request, HttpServletResponse response)
            throws Exception, IOException {
        int destID       = Integer.parseInt(request.getParameter("destinationID"));
        String name      = request.getParameter("name");
        String address   = request.getParameter("address");
        String city      = request.getParameter("city");
        String desc      = request.getParameter("description");
        int stars        = Integer.parseInt(request.getParameter("stars"));
        double rating    = Double.parseDouble(request.getParameter("rating"));
        long price       = Long.parseLong(request.getParameter("pricePerNight"));
        String amenities = request.getParameter("amenities");
        String imageUrl  = request.getParameter("imageUrl");
        if (imageUrl == null || imageUrl.trim().isEmpty()) imageUrl = "hotel.jpg";

        String sql = "INSERT INTO Hotels(DestinationID,name,address,city,description,rating,imageUrl,stars,pricePerNight,reviewCount,amenities) " +
                     "VALUES(?,?,?,?,?,?,?,?,?,0,?)";
        try (Connection con = DbUtils.getConnection();
             PreparedStatement ps = con.prepareStatement(sql, Statement.RETURN_GENERATED_KEYS)) {
            ps.setInt(1, destID);    ps.setString(2, name);
            ps.setString(3, address); ps.setString(4, city);
            ps.setString(5, desc);   ps.setDouble(6, rating);
            ps.setString(7, imageUrl); ps.setInt(8, stars);
            ps.setLong(9, price);    ps.setString(10, amenities);
            ps.executeUpdate();
            ResultSet rs = ps.getGeneratedKeys();
            if (rs.next()) new HotelDAO().createDefaultRoomsForHotel(rs.getInt(1));
        }
        request.getSession().setAttribute("message", "✅ Thêm hotel thành công!");
        response.sendRedirect("MainController?action=manageHotels");
    }

    private void updateHotel(HttpServletRequest request, HttpServletResponse response)
            throws Exception, IOException {
        int hotelID      = Integer.parseInt(request.getParameter("hotelID"));
        int destID       = Integer.parseInt(request.getParameter("destinationID"));
        String name      = request.getParameter("name");
        String address   = request.getParameter("address");
        String city      = request.getParameter("city");
        String desc      = request.getParameter("description");
        int stars        = Integer.parseInt(request.getParameter("stars"));
        double rating    = Double.parseDouble(request.getParameter("rating"));
        long price       = Long.parseLong(request.getParameter("pricePerNight"));
        String amenities = request.getParameter("amenities");

        String sql = "UPDATE Hotels SET DestinationID=?,name=?,address=?,city=?,description=?,rating=?,stars=?,pricePerNight=?,amenities=? WHERE HotelID=?";
        try (Connection con = DbUtils.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {
            ps.setInt(1, destID);    ps.setString(2, name);
            ps.setString(3, address); ps.setString(4, city);
            ps.setString(5, desc);   ps.setDouble(6, rating);
            ps.setInt(7, stars);     ps.setLong(8, price);
            ps.setString(9, amenities); ps.setInt(10, hotelID);
            ps.executeUpdate();
        }
        request.getSession().setAttribute("message", "✅ Cập nhật hotel #" + hotelID + " thành công!");
        response.sendRedirect("MainController?action=manageHotels");
    }

    private void deleteHotel(HttpServletRequest request, HttpServletResponse response)
            throws Exception, IOException {
        int hotelID = Integer.parseInt(request.getParameter("hotelID"));
        boolean ok = new HotelDAO().deleteHotel(hotelID);
        if (ok) request.getSession().setAttribute("message", "✅ Đã xóa hotel #" + hotelID);
        else    request.getSession().setAttribute("error", "❌ Không thể xóa — hotel đã có booking!");
        response.sendRedirect("MainController?action=manageHotels");
    }
}