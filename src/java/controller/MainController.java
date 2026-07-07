package controller;

import java.io.IOException;
import java.util.List;
import javax.servlet.RequestDispatcher;
import javax.servlet.ServletException;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import model.DestinationDAO;
import model.DestinationDTO;
import model.HotelDAO;

public class MainController extends HttpServlet {

    protected void processRequest(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        request.setCharacterEncoding("UTF-8");
        response.setCharacterEncoding("UTF-8");

        String action = request.getParameter("action");
        if (action == null) {
            action = "home";
        }

        String url = "HomeController";

        try {
            switch (action) {

                // ===== AUTH =====
                case "login":
                    url = "LoginController";
                    break;
                case "logout":
                    url = "LogoutController";
                    break;
                case "signup":
                    url = "SignupController";
                    break;
                case "forgotPassword":
                    url = "ForgotPasswordController";
                    break;
                case "verifyOTP":
                    url = "VerifyOTPController";
                    break;
                case "resetPassword":
                    url = "ResetPasswordController";
                    break;

                // ===== HOME =====
                case "home":
                    url = "HomeController";
                    break;

                // ===== HOTEL =====
                case "searchHotel":
                    url = "SearchHotelController";
                    break;
                case "hotelDetail":
                    url = "HotelDetailController";
                    break;
                case "reviewHotel":
                    url = "ReviewHotelController";
                    break;

                // ===== BOOKING CUSTOMER =====
                case "createBooking":
                    url = "CreateBookingController";
                    break;
                case "myBookings":
                    url = "MyBookingController";
                    break;
                case "cancelBooking":
                    url = "CancelBookingController";
                    break;
                case "payBooking":
                    url = "PayBookingController";
                    break;

                // ===== BOOKING MANAGER / ADMIN =====
                case "manageBookings":
                    url = "ManageBookingsController";
                    break;
                case "manageTickets":
                    url = "ManageTicketBookingsController";
                    break;
                case "manageEntertainment":
                    url = "ManageEntertainmentController";
                    break;
                case "manageAdminTickets":
                    url = "ManageAdminTicketsController";
                    break;
                case "updateBooking":
                    url = "UpdateBookingStatusController";
                    break;

                // ===== ENTERTAINMENT CUSTOMER =====
                case "entertainment":
                    url = "SearchEntertainmentController";
                    break;
                case "entertainmentDetail":
                    url = "EntertainmentDetailController";
                    break;
                case "reviewEntertainment":
                    url = "ReviewEntertainmentController";
                    break;

                // ===== ENTERTAINMENT ADMIN =====
                case "adminCreateEntertainment":
                    url = "ManageEntertainmentController";
                    break;
                case "adminUpdateEntertainment":
                    url = "ManageEntertainmentController";
                    break;
                case "deleteEntertainment":
                    url = "ManageEntertainmentController";
                    break;

                // ===== TICKETS =====
                case "myTickets":
                    url = "MyTicketsController";
                    break;
                case "updateTicketBooking":
                    url = "UpdateTicketBookingController";
                    break;

                // ===== SETTINGS =====
                case "settings":
                    url = "UserSettingController";
                    break;
                case "changePassword":
                    url = "ChangePasswordController";
                    break;
                case "updateInfo":
                    url = "UpdateInfoController";
                    break;

                // ===== ADMIN =====
                case "adminDashboard":
                    url = "AdminDashboardController";
                    break;
                case "manageUsers":
                    url = "ManageUsersController";
                    break;
                case "searchUsers":
                    url = "SearchUsersController";
                    break;
                case "updateUserStatus":
                    url = "UpdateUserStatusController";
                    break;
                case "deleteUser":
                    url = "DeleteUserController";
                    break;
                case "lockUser":
                    url = "UpdateUserStatusController";
                    break;
                case "unlockUser":
                    url = "UpdateUserStatusController";
                    break;
                case "toggleUserStatus":
                    url = "UpdateUserStatusController";
                    break;

                case "addHotel":
                    url = "CreateHotelController";
                    break;
                case "adminCreateHotel":
                    url = "ManageHotelsController";
                    break;
                case "adminUpdateHotel":
                    url = "ManageHotelsController";
                    break;
                case "manageHotels":
                    url = "ManageHotelsController";
                    break;
                case "createHotel":
                    url = "CreateHotelController";
                    break;
                case "updateHotel":
                    url = "UpdateHotelController";
                    break;
                case "deleteHotel":
                    url = "ManageHotelsController";
                    break;

                // ===== STAFF =====
                case "viewBookingsStaff":
                    url = "ViewBookingsStaffController";
                    break;
                case "viewTicketsStaff":
                    url = "ViewTicketBookingsStaffController";
                    break;
                case "searchRoomsStaff":
                    url = "SearchAvailableRoomsStaffController";
                    break;
                case "searchAvailableRoomsStaff":
                    url = "SearchAvailableRoomsStaffController";
                    break;

                // ===== SUPPORT =====
                case "createSupportRequest":
                    url = "CreateSupportRequestController";
                    break;
                case "mySupportRequests":
                    url = "MySupportRequestsController";
                    break;
                case "customerReplySupport":
                    url = "CustomerReplySupportRequestController";
                    break;
                case "viewSupportRequests":
                    url = "ViewSupportRequestsController";
                    break;
                case "supportRequestDetail":
                    url = "SupportRequestDetailController";
                    break;
                case "replySupport":
                    url = "ReplySupportRequestController";
                    break;
                case "deleteSupportRequest":
                    url = "DeleteSupportRequestController";
                    break;
                case "downloadSupportConversation":
                    url = "DownloadSupportConversationController";
                    break;
                case "downloadSupportFile":
                    url = "DownloadSupportFileController";
                    break;

                // ===== DESTINATIONS =====
                case "destinations":
                    DestinationDAO dao = new DestinationDAO();
                    List<DestinationDTO> list = dao.getAllDestinations();
                    request.setAttribute("DESTINATION_LIST", list);
                    url = "destinations.jsp";
                    break;

                case "hotelByDestination":
                    int id = Integer.parseInt(request.getParameter("id"));
                    HotelDAO hotelDao = new HotelDAO();
                    request.setAttribute("HOTEL_LIST", hotelDao.getHotelsByDestination(id));
                    url = "hotelByDestination.jsp";
                    break;

                default:
                    url = "HomeController";
                    break;
            }

        } catch (Exception e) {
            log("Error at MainController: " + e.toString());
        }

        RequestDispatcher rd = request.getRequestDispatcher(url);
        rd.forward(request, response);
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