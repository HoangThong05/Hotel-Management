package controller;
import java.io.IOException;
import java.sql.Date;
import java.time.LocalDate;
import java.util.List;
import javax.servlet.*;
import javax.servlet.http.*;
import model.HotelDAO;
import model.HotelDTO;
public class SearchHotelController extends HttpServlet {
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        try {
            String destinationIdParam = request.getParameter("destinationId");
            String destinationName    = request.getParameter("destination");
            String checkInStr  = request.getParameter("checkIn");
            String checkOutStr = request.getParameter("checkOut");
            String capacityStr = request.getParameter("capacity");
            String roomsStr    = request.getParameter("rooms");

            Date checkIn  = (checkInStr  != null && !checkInStr.isEmpty())  ? Date.valueOf(checkInStr)  : Date.valueOf(LocalDate.now());
            Date checkOut = (checkOutStr != null && !checkOutStr.isEmpty()) ? Date.valueOf(checkOutStr) : Date.valueOf(LocalDate.now().plusDays(1));
            int capacity  = (capacityStr != null && !capacityStr.isEmpty()) ? Integer.parseInt(capacityStr) : 1;
            int rooms     = (roomsStr    != null && !roomsStr.isEmpty())    ? Integer.parseInt(roomsStr)    : 1;

            HotelDAO dao = new HotelDAO();
            List<HotelDTO> hotels;

            if (destinationIdParam != null && !destinationIdParam.isEmpty()) {
                int destinationId = Integer.parseInt(destinationIdParam);
                hotels = dao.getHotelsByDestination(destinationId);
            } else if (destinationName != null && !destinationName.isEmpty()) {
                hotels = dao.searchHotelsAvailable(destinationName, checkIn, checkOut, capacity);
            } else {
                // destination rỗng → hiện tất cả khách sạn
                hotels = dao.getAllHotels();
            }

            List<HotelDTO> allHotelsForSearch = dao.getAllHotels();
            request.setAttribute("hotels",             hotels);
            request.setAttribute("allHotelsForSearch", allHotelsForSearch);
            request.setAttribute("destination", destinationName != null ? destinationName : "");
            request.setAttribute("checkIn",     checkIn);
            request.setAttribute("checkOut",    checkOut);
            request.setAttribute("capacity",    capacity);
            request.setAttribute("rooms",       rooms);
            request.getRequestDispatcher("hotelresult.jsp").forward(request, response);
        } catch (Exception e) {
            e.printStackTrace();
            request.getRequestDispatcher("index.jsp").forward(request, response);
        }
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        try {
            String destination = request.getParameter("destination");
            String checkInStr  = request.getParameter("checkIn");
            String checkOutStr = request.getParameter("checkOut");
            String capacityStr = request.getParameter("capacity");
            String roomsStr    = request.getParameter("rooms");

            Date checkIn  = (checkInStr  != null && !checkInStr.isEmpty())  ? Date.valueOf(checkInStr)  : Date.valueOf(LocalDate.now());
            Date checkOut = (checkOutStr != null && !checkOutStr.isEmpty()) ? Date.valueOf(checkOutStr) : Date.valueOf(LocalDate.now().plusDays(1));
            int capacity  = (capacityStr != null && !capacityStr.isEmpty()) ? Integer.parseInt(capacityStr) : 1;
            int rooms     = (roomsStr    != null && !roomsStr.isEmpty())    ? Integer.parseInt(roomsStr)    : 1;

            HotelDAO dao = new HotelDAO();
            List<HotelDTO> hotels;

            if (destination != null && !destination.isEmpty()) {
                hotels = dao.searchHotelsAvailable(destination, checkIn, checkOut, capacity);
            } else {
                // destination rỗng → hiện tất cả khách sạn
                hotels = dao.getAllHotels();
            }

            List<HotelDTO> allHotelsForSearch2 = dao.getAllHotels();
            request.setAttribute("hotels",             hotels);
            request.setAttribute("allHotelsForSearch", allHotelsForSearch2);
            request.setAttribute("destination", destination != null ? destination : "");
            request.setAttribute("checkIn",     checkIn);
            request.setAttribute("checkOut",    checkOut);
            request.setAttribute("capacity",    capacity);
            request.setAttribute("rooms",       rooms);
            request.getRequestDispatcher("hotelresult.jsp").forward(request, response);
        } catch (Exception e) {
            e.printStackTrace();
            request.setAttribute("error", "System error!");
            request.getRequestDispatcher("index.jsp").forward(request, response);
        }
    }
}