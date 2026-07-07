package controller;

import java.io.IOException;
import java.sql.Date;
import java.util.List;
import java.util.Map;
import javax.servlet.ServletException;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import model.BookingDAO;

public class SearchAvailableRoomsStaffController extends HttpServlet {

    protected void processRequest(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String url = "staff_available_rooms.jsp";

        try {
            String checkInStr = request.getParameter("checkIn");
            String checkOutStr = request.getParameter("checkOut");
            String city = request.getParameter("city");

            request.setAttribute("checkIn", checkInStr);
            request.setAttribute("checkOut", checkOutStr);
            request.setAttribute("city", city);

            if (checkInStr != null && !checkInStr.trim().isEmpty()
                    && checkOutStr != null && !checkOutStr.trim().isEmpty()) {

                Date checkIn = Date.valueOf(checkInStr);
                Date checkOut = Date.valueOf(checkOutStr);

                if (!checkOut.after(checkIn)) {
                    request.setAttribute("error", "Check-out phải sau Check-in.");
                } else {
                    BookingDAO dao = new BookingDAO();
                    List<Map<String, Object>> rooms = dao.searchAvailableRoomsForStaff(checkIn, checkOut, city);
                    request.setAttribute("rooms", rooms);
                }
            }

        } catch (IllegalArgumentException e) {
            request.setAttribute("error", "Ngày không hợp lệ. Vui lòng nhập đúng định dạng.");
        } catch (Exception e) {
            log("Error at SearchAvailableRoomsStaffController: " + e.getMessage());
            request.setAttribute("error", "Lỗi hệ thống khi tìm phòng trống.");
        }

        request.getRequestDispatcher(url).forward(request, response);
    }

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        processRequest(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        processRequest(request, response);
    }
}