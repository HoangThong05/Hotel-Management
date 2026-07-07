package controller;
import java.io.IOException;
import java.util.List;
import java.util.stream.Collectors;
import javax.servlet.*;
import javax.servlet.http.*;
import model.HotelDAO;
import model.HotelDTO;
import model.RoomDAO;
import model.RoomDTO;

public class HotelDetailController extends HttpServlet {
    protected void processRequest(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        request.setCharacterEncoding("UTF-8");
        response.setCharacterEncoding("UTF-8");
        String idStr = request.getParameter("id");
        if (idStr == null) {
            response.sendRedirect("MainController?action=searchHotel");
            return;
        }
        try {
            int hotelId = Integer.parseInt(idStr);
            HotelDAO hotelDao = new HotelDAO();
            HotelDTO hotel = hotelDao.findById(hotelId);
            if (hotel == null) {
                response.sendRedirect("MainController?action=searchHotel");
                return;
            }

            String checkIn     = request.getParameter("checkIn");
            String checkOut    = request.getParameter("checkOut");
            String capacityStr = request.getParameter("capacity");
            String roomsStr    = request.getParameter("rooms");

            int capacity = 1;
            if (capacityStr != null && !capacityStr.isEmpty()) {
                try { capacity = Integer.parseInt(capacityStr); } catch (Exception ignored) {}
            }

            RoomDAO roomDao = new RoomDAO();
            List<RoomDTO> allRooms;

            // Lọc phòng theo ngày nếu có checkIn/checkOut
            if (checkIn != null && !checkIn.isEmpty() && checkOut != null && !checkOut.isEmpty()) {
                try {
                    java.sql.Date sqlCheckIn  = java.sql.Date.valueOf(checkIn);
                    java.sql.Date sqlCheckOut = java.sql.Date.valueOf(checkOut);
                    allRooms = roomDao.getAvailableRoomsByHotel(hotelId, sqlCheckIn, sqlCheckOut);
                } catch (Exception ex) {
                    allRooms = roomDao.getAvailableRoomsByHotel(hotelId);
                }
            } else {
                allRooms = roomDao.getAvailableRoomsByHotel(hotelId);
            }

            // Chỉ hiện phòng có capacity >= số người yêu cầu
            final int minCap = capacity;
            List<RoomDTO> rooms = allRooms.stream()
                .filter(r -> r.getCapacity() >= minCap)
                .collect(Collectors.toList());

            request.setAttribute("hotel",       hotel);
            request.setAttribute("rooms",       rooms);
            request.setAttribute("checkIn",     checkIn);
            request.setAttribute("checkOut",    checkOut);
            request.setAttribute("capacity",    capacity);
            request.setAttribute("roomsCount",  roomsStr != null ? roomsStr : "1");

            String referer = request.getHeader("Referer");
            if (referer == null || referer.isEmpty()) {
                referer = "MainController?action=searchHotel";
            }
            request.setAttribute("referer", referer);

            request.getRequestDispatcher("hotel_detail.jsp").forward(request, response);
        } catch (Exception e) {
            e.printStackTrace();
            response.sendRedirect("MainController?action=searchHotel");
        }
    }

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse res)
            throws ServletException, IOException { processRequest(req, res); }
    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse res)
            throws ServletException, IOException { processRequest(req, res); }
}