package controller;

import com.lowagie.text.Document;
import com.lowagie.text.Element;
import com.lowagie.text.Font;
import com.lowagie.text.Image;
import com.lowagie.text.Paragraph;
import com.lowagie.text.Phrase;
import com.lowagie.text.Rectangle;
import com.lowagie.text.pdf.BaseFont;
import com.lowagie.text.pdf.PdfPCell;
import com.lowagie.text.pdf.PdfPTable;
import com.lowagie.text.pdf.PdfWriter;
import java.awt.Color;
import java.io.File;
import java.io.FileOutputStream;
import java.io.IOException;
import java.sql.Date;
import java.util.Map;
import javax.servlet.ServletException;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;
import model.BookingDAO;
import model.UserDTO;
import utils.Email;

public class CreateBookingController extends HttpServlet {

    private static final String HOTEL_TICKET_DIR = "D:/HotelUploads/hotel_bookings";
    private static final String FONT_PATH = "C:/Windows/Fonts/arial.ttf";
    private static final String QR_IMAGE_PATH = "D:/HotelUploads/assets/QR-bank.jpg";

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        request.setCharacterEncoding("UTF-8");

        try {
            HttpSession session = request.getSession(false);
            UserDTO user = (session != null) ? (UserDTO) session.getAttribute("user") : null;

            if (user == null) {
                String back = request.getHeader("Referer");
                if (back == null) {
                    back = "HomeController";
                }
                response.sendRedirect("login.jsp?redirect=" + java.net.URLEncoder.encode(back, "UTF-8"));
                return;
            }

            int roomId = Integer.parseInt(request.getParameter("roomId"));
            Date checkIn = Date.valueOf(request.getParameter("checkIn"));
            Date checkOut = Date.valueOf(request.getParameter("checkOut"));
            String paymentMethod = request.getParameter("paymentMethod");

            String payStatus = request.getParameter("payStatus");
            if (payStatus == null || !payStatus.equals("PAID")) {
                payStatus = "UNPAID";
            }

            int exp = user.getExpPoints();
            double discountRate = 0;
            if (exp >= 25000) {
                discountRate = 0.10;
            } else if (exp >= 15000) {
                discountRate = 0.05;
            }

            BookingDAO dao = new BookingDAO();
            Integer customerId = dao.getCustomerIdByUserId(user.getUserID());

            if (customerId == null) {
                request.setAttribute("error", "Tài khoản chưa có Customer profile.");
                request.getRequestDispatcher("login.jsp").forward(request, response);
                return;
            }

            int bookingId = dao.createBookingWithPaymentAndReturnId(
                    customerId,
                    roomId,
                    checkIn,
                    checkOut,
                    paymentMethod,
                    payStatus,
                    discountRate
            );

            if (bookingId > 0) {
                try {
                    Map<String, Object> bookingInfo = dao.getBookingInfoForPdf(bookingId);

                    String pdfPath = createHotelBookingPdf(user, bookingInfo);
                    String html = buildHotelBookingEmailHtml(user, bookingInfo);

                    Email.sendHtmlEmailWithAttachment(
                            user.getEmail(),
                            "Xác nhận booking khách sạn - Au-Dela Booking",
                            html,
                            pdfPath
                    );
                } catch (Exception mailEx) {
                    mailEx.printStackTrace();
                }

                response.sendRedirect("MainController?action=myBookings");
            } else {
                request.setAttribute("error", "Booking thất bại!");
                request.getRequestDispatcher("hotel_detail.jsp").forward(request, response);
            }

        } catch (Exception e) {
            e.printStackTrace();
            request.setAttribute("error", "System error!");
            request.getRequestDispatcher("hotel_detail.jsp").forward(request, response);
        }
    }

    private String generateHotelBookingCode(int customerId, int bookingId, int hotelId, String roomNumber) {
        return "KH" + customerId + "BK" + bookingId + "HT" + hotelId + roomNumber;
    }

    private String createHotelBookingPdf(UserDTO user, Map<String, Object> bookingInfo) throws Exception {
        File dir = new File(HOTEL_TICKET_DIR);
        if (!dir.exists()) {
            dir.mkdirs();
        }

        int customerId = (Integer) bookingInfo.get("CustomerID");
        int bookingId = (Integer) bookingInfo.get("BookingID");
        int hotelId = (Integer) bookingInfo.get("HotelID");
        String roomNumber = String.valueOf(bookingInfo.get("room_number"));

        String bookingCode = generateHotelBookingCode(customerId, bookingId, hotelId, roomNumber);
        String filePath = HOTEL_TICKET_DIR + File.separator + "hotel_booking_" + bookingCode + ".pdf";

        Document document = new Document(new Rectangle(595, 420), 24, 24, 24, 24);
        PdfWriter.getInstance(document, new FileOutputStream(filePath));
        document.open();

        BaseFont baseFont = BaseFont.createFont(FONT_PATH, BaseFont.IDENTITY_H, BaseFont.EMBEDDED);

        Font titleFont = new Font(baseFont, 22, Font.BOLD, Color.BLACK);
        Font normalFont = new Font(baseFont, 11, Font.NORMAL, Color.BLACK);
        Font boldFont = new Font(baseFont, 11, Font.BOLD, new Color(0, 30, 80));
        Font codeFont = new Font(baseFont, 20, Font.BOLD, Color.BLACK);
        Font smallFont = new Font(baseFont, 10, Font.NORMAL, Color.DARK_GRAY);
        Font brandBlue = new Font(baseFont, 18, Font.BOLD, new Color(70, 90, 220));
        Font brandGold = new Font(baseFont, 18, Font.BOLD, new Color(240, 180, 20));

        PdfPTable outer = new PdfPTable(1);
        outer.setWidthPercentage(100);

        PdfPCell outerCell = new PdfPCell();
        outerCell.setBorderWidth(3f);
        outerCell.setPadding(16f);
        outerCell.setBackgroundColor(Color.WHITE);

        Paragraph brand = new Paragraph();
        brand.setAlignment(Element.ALIGN_CENTER);
        brand.add(new Phrase("Au-", brandBlue));
        brand.add(new Phrase("Delà", brandGold));
        brand.add(new Phrase(" Booking", new Font(baseFont, 18, Font.NORMAL, Color.BLACK)));
        outerCell.addElement(brand);

        Paragraph sub = new Paragraph("VÉ CHECK-IN KHÁCH SẠN", boldFont);
        sub.setAlignment(Element.ALIGN_CENTER);
        sub.setSpacingAfter(10f);
        outerCell.addElement(sub);

        Paragraph code = new Paragraph("Mã KH: " + bookingCode, codeFont);
        code.setAlignment(Element.ALIGN_CENTER);
        code.setSpacingAfter(12f);
        outerCell.addElement(code);

        PdfPTable body = new PdfPTable(2);
        body.setWidthPercentage(100);
        body.setWidths(new float[]{3f, 1f});

        PdfPTable info = new PdfPTable(2);
        info.setWidthPercentage(100);

        addHotelInfoCell(info, "Booking ID", bookingId + "", boldFont, normalFont);
        addHotelInfoCell(info, "Hotel ID", hotelId + "", boldFont, normalFont);
        addHotelInfoCell(info, "Phòng", roomNumber, boldFont, normalFont);
        addHotelInfoCell(info, "Loại phòng", String.valueOf(bookingInfo.get("roomTypeName")), boldFont, normalFont);
        addHotelInfoCell(info, "Check-in", String.valueOf(bookingInfo.get("check_in")), boldFont, normalFont);
        addHotelInfoCell(info, "Check-out", String.valueOf(bookingInfo.get("check_out")), boldFont, normalFont);
        addHotelInfoCell(
                info,
                "Thanh toán",
                String.valueOf(bookingInfo.get("payment_method")) + " / " + String.valueOf(bookingInfo.get("payment_status")),
                boldFont,
                normalFont
        );
        addHotelInfoCell(
                info,
                "Tổng tiền",
                String.format("%,.0f VND", ((Number) bookingInfo.get("amount")).doubleValue()),
                boldFont,
                normalFont
        );

        PdfPCell left = new PdfPCell(info);
        left.setBorder(Rectangle.NO_BORDER);
        left.setPaddingRight(10f);

        PdfPCell right = new PdfPCell(buildQrImageBlock(smallFont));
        right.setBorder(Rectangle.NO_BORDER);
        right.setHorizontalAlignment(Element.ALIGN_CENTER);
        right.setVerticalAlignment(Element.ALIGN_MIDDLE);

        body.addCell(left);
        body.addCell(right);

        outerCell.addElement(body);

        Paragraph footer = new Paragraph(
                "Tới khách sạn, vui lòng xuất trình vé này để hoàn tất thủ tục check-in.",
                smallFont
        );
        footer.setAlignment(Element.ALIGN_CENTER);
        footer.setSpacingBefore(10f);
        outerCell.addElement(footer);

        outer.addCell(outerCell);
        document.add(outer);

        document.close();
        return filePath;
    }

    private PdfPTable buildQrImageBlock(Font smallFont) throws Exception {
        PdfPTable qrBlock = new PdfPTable(1);
        qrBlock.setWidthPercentage(100);

        Image qrImg = Image.getInstance(QR_IMAGE_PATH);
        qrImg.scaleToFit(110, 110);
        qrImg.setAlignment(Element.ALIGN_CENTER);

        PdfPCell imgCell = new PdfPCell(qrImg, true);
        imgCell.setPadding(6f);
        imgCell.setBorderWidth(2f);
        imgCell.setBorderColor(new Color(240, 180, 20));
        imgCell.setHorizontalAlignment(Element.ALIGN_CENTER);
        imgCell.setVerticalAlignment(Element.ALIGN_MIDDLE);
        qrBlock.addCell(imgCell);

        Paragraph note = new Paragraph("Quét để check-in / thanh toán", smallFont);
        note.setAlignment(Element.ALIGN_CENTER);

        PdfPCell noteCell = new PdfPCell(note);
        noteCell.setBorder(Rectangle.NO_BORDER);
        noteCell.setPaddingTop(6f);
        qrBlock.addCell(noteCell);

        return qrBlock;
    }

    private void addHotelInfoCell(PdfPTable table, String label, String value, Font labelFont, Font valueFont) {
        PdfPCell c1 = new PdfPCell(new Phrase(label, labelFont));
        c1.setBackgroundColor(new Color(245, 247, 250));
        c1.setPadding(6f);
        c1.setBorderColor(new Color(220, 220, 220));

        PdfPCell c2 = new PdfPCell(new Phrase(value == null ? "" : value, valueFont));
        c2.setBackgroundColor(Color.WHITE);
        c2.setPadding(6f);
        c2.setBorderColor(new Color(220, 220, 220));

        table.addCell(c1);
        table.addCell(c2);
    }

    private String buildHotelBookingEmailHtml(UserDTO user, Map<String, Object> bookingInfo) {
        String bookingCode = generateHotelBookingCode(
                (Integer) bookingInfo.get("CustomerID"),
                (Integer) bookingInfo.get("BookingID"),
                (Integer) bookingInfo.get("HotelID"),
                String.valueOf(bookingInfo.get("room_number"))
        );

        return "<div style='font-family:Arial,sans-serif;background:#f5f7fb;padding:30px;'>"
                + "<div style='max-width:680px;margin:auto;background:#ffffff;border-radius:18px;overflow:hidden;"
                + "box-shadow:0 8px 30px rgba(0,0,0,0.08);'>"
                + "<div style='background:linear-gradient(135deg,#001e50,#0d3b8c);padding:28px;text-align:center;'>"
                + "<h1 style='margin:0;color:#febb02;font-size:28px;'>Au-Dela Booking</h1>"
                + "<p style='margin:8px 0 0;color:#ffffff;'>Xác nhận booking khách sạn</p>"
                + "</div>"
                + "<div style='padding:28px;color:#1f2937;'>"
                + "<p>Xin chào <b>" + user.getName() + "</b>,</p>"
                + "<p>Booking khách sạn của bạn đã được tạo thành công.</p>"
                + "<div style='margin-top:20px;border:1px solid #e5e7eb;border-radius:14px;overflow:hidden;'>"
                + "<div style='background:#febb02;padding:12px 16px;font-weight:bold;color:#001e50;'>Thông tin booking</div>"
                + "<div style='padding:16px;background:#ffffff;'>"
                + "<p><b>Mã KH:</b> " + bookingCode + "</p>"
                + "<p><b>Khách sạn:</b> " + bookingInfo.get("hotelName") + "</p>"
                + "<p><b>Địa chỉ:</b> " + bookingInfo.get("hotelAddress") + "</p>"
                + "<p><b>Phòng:</b> " + bookingInfo.get("room_number") + "</p>"
                + "<p><b>Loại phòng:</b> " + bookingInfo.get("roomTypeName") + "</p>"
                + "<p><b>Check-in:</b> " + bookingInfo.get("check_in") + "</p>"
                + "<p><b>Check-out:</b> " + bookingInfo.get("check_out") + "</p>"
                + "<p><b>Tổng tiền:</b> " + String.format("%,.0f VND", ((Number) bookingInfo.get("amount")).doubleValue()) + "</p>"
                + "<p><b>Thanh toán:</b> " + bookingInfo.get("payment_method") + " / " + bookingInfo.get("payment_status") + "</p>"
                + "<p><b>Trạng thái:</b> " + bookingInfo.get("status") + "</p>"
                + "</div></div>"
                + "<p style='margin-top:22px;'>File PDF booking được đính kèm trong email này.</p>"
                + "</div></div></div>";
    }
}