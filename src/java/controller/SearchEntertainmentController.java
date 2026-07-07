package controller;
import java.io.IOException;
import java.util.ArrayList;
import javax.servlet.RequestDispatcher;
import javax.servlet.ServletException;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import model.EntertainmentDAO;
import model.EntertainmentDTO;

public class SearchEntertainmentController extends HttpServlet {

    protected void processRequest(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        response.setContentType("text/html;charset=UTF-8");
        request.setCharacterEncoding("UTF-8");
        response.setCharacterEncoding("UTF-8");

        String keyword = request.getParameter("destination");
        String sortBy = request.getParameter("sortBy");
        EntertainmentDAO edao = new EntertainmentDAO();
        ArrayList<EntertainmentDTO> list;
        String forwardPage;

        if (keyword == null) keyword = "";
        keyword = keyword.trim();

        String submitted = request.getParameter("submitted");
        if (keyword.isEmpty() && (sortBy == null || sortBy.trim().isEmpty()) && !"1".equals(submitted)) {
            // Vào trang search chính (không có gì, không phải từ form submit)
            list = edao.getAllEntertainment();
            forwardPage = "searchentertainment.jsp";
        } else {
            // Có keyword hoặc có sortBy → ra entertainmentresult
            if (keyword.isEmpty()) {
                list = edao.getAllEntertainment();
            } else {
                list = edao.searchEntertainment(keyword);
            }
            if ("booked".equals(sortBy)) {
                list.sort((a, b) -> b.getBookedCount() - a.getBookedCount());
                request.setAttribute("sortLabel", "Phổ biến nhất");
            }
            forwardPage = "entertainmentresult.jsp";
        }

        request.setAttribute("entertainmentList", list);
        request.setAttribute("destination", keyword);
        // Toàn bộ vé để dropdown live search
        request.setAttribute("allEntertainmentList", edao.getAllEntertainment());
        // Sections cho trang search
        if (keyword == null || keyword.trim().isEmpty()) {
            request.setAttribute("hotList", edao.getTop6Hot());
            request.setAttribute("parkList", edao.getTop6Parks());
        }
        RequestDispatcher rd = request.getRequestDispatcher(forwardPage);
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

    @Override
    public String getServletInfo() {
        return "Short description";
    }
}