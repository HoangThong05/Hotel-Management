package controller;

import java.io.IOException;
import java.util.List;
import javax.servlet.ServletException;
import javax.servlet.http.*;
import model.DestinationDAO;
import model.DestinationDTO;
import model.HotelDAO;
import model.HotelDTO;
import model.UserDTO;

public class UpdateHotelController extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        try {
            HttpSession session = request.getSession(false);
            UserDTO loginUser = (session != null) ? (UserDTO) session.getAttribute("user") : null;

            if (loginUser == null) {
                response.sendRedirect("login.jsp");
                return;
            }

            if (!"ADMIN".equals(loginUser.getRole())) {
                request.getRequestDispatcher("e403.jsp").forward(request, response);
                return;
            }

            int hotelID = Integer.parseInt(request.getParameter("hotelID"));

            HotelDAO hdao = new HotelDAO();
            HotelDTO hotel = hdao.getHotelById(hotelID);

            DestinationDAO ddao = new DestinationDAO();
            List<DestinationDTO> destinations = ddao.getAllDestinations();

            request.setAttribute("hotel", hotel);
            request.setAttribute("destinations", destinations);

            request.getRequestDispatcher("hotel_form.jsp").forward(request, response);

        } catch (Exception e) {
            e.printStackTrace();
            request.setAttribute("error", "System error!");
            request.getRequestDispatcher("manage_hotels.jsp").forward(request, response);
        }
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        try {
            request.setCharacterEncoding("UTF-8");

            HttpSession session = request.getSession(false);
            UserDTO loginUser = (session != null) ? (UserDTO) session.getAttribute("user") : null;

            if (loginUser == null) {
                response.sendRedirect("login.jsp");
                return;
            }

            if (!"ADMIN".equals(loginUser.getRole())) {
                request.getRequestDispatcher("e403.jsp").forward(request, response);
                return;
            }

            HotelDTO hotel = new HotelDTO();
            hotel.setHotelID(Integer.parseInt(request.getParameter("hotelID")));
            hotel.setDestinationID(Integer.parseInt(request.getParameter("destinationID")));
            hotel.setName(request.getParameter("name"));
            hotel.setAddress(request.getParameter("address"));
            hotel.setCity(request.getParameter("city"));
            hotel.setDescription(request.getParameter("description"));
            hotel.setRating(Double.parseDouble(request.getParameter("rating")));

            HotelDAO dao = new HotelDAO();
            dao.updateHotel(hotel);

            response.sendRedirect("MainController?action=manageHotels");

        } catch (Exception e) {
            e.printStackTrace();
            request.setAttribute("error", "Update hotel failed!");
            doGet(request, response);
        }
    }
}