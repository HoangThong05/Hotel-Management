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
import java.util.ArrayList;
import javax.servlet.ServletException;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;
import model.EntertainmentDTO;
import model.TicketBookingDAO;
import model.TicketBookingDTO;
import model.UserDTO;
import utils.Email;

public class MyTicketsController extends HttpServlet {

    private static final String TICKET_DIR = "D:/HotelUploads/tickets";
    private static final String FONT_PATH = "C:/Windows/Fonts/arial.ttf";
    private static final String QR_IMAGE_PATH = "D:/HotelUploads/assets/QR-bank.jpg";

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        request.setCharacterEncoding("UTF-8");
        response.setCharacterEncoding("UTF-8");

        HttpSession session = request.getSession(false);
        if (session == null || session.getAttribute("user") == null) {
            response.sendRedirect("login.jsp");
            return;
        }

        UserDTO currentUser = (UserDTO) session.getAttribute("user");
        TicketBookingDAO dao = new TicketBookingDAO();

        String cancelID = request.getParameter("cancelID");
        if (cancelID != null) {
            try {
                int ticketId = Integer.parseInt(cancelID);

                TicketBookingDTO ticketInfo = findTicketById(dao.getTicketsByUser(currentUser.getUserID()), ticketId);
                boolean cancelled = dao.cancelTicket(ticketId, currentUser.getUserID());

                if (cancelled && ticketInfo != null) {
                    try {
                        String subject = "Vé vui chơi của bạn đã được hủy ❌";

                        String html =
                            "<div style='font-family:Arial,sans-serif;background:#f5f7fb;padding:30px;'>"
                            + "<div style='max-width:640px;margin:auto;background:#ffffff;border-radius:18px;overflow:hidden;"
                            + "box-shadow:0 8px 30px rgba(0,0,0,0.08);'>"
                            + "<div style='background:linear-gradient(135deg,#7f1d1d,#b91c1c);padding:28px;text-align:center;'>"
                            + "<h1 style='margin:0;color:#ffffff;font-size:28px;'>Au-Dela Booking</h1>"
                            + "<p style='margin:8px 0 0;color:#fecaca;'>Thông báo hủy vé vui chơi</p>"
                            + "</div>"
                            + "<div style='padding:28px;color:#1f2937;'>"
                            + "<p>Xin chào <b>" + currentUser.getName() + "</b>,</p>"
                            + "<p>Vé vui chơi của bạn đã được <b>hủy thành công</b>.</p>"
                            + "<div style='margin-top:20px;border:1px solid #e5e7eb;border-radius:14px;overflow:hidden;'>"
                            + "<div style='background:#fee2e2;padding:12px 16px;font-weight:bold;color:#991b1b;'>Thông tin vé đã hủy</div>"
                            + "<div style='padding:16px;background:#ffffff;'>"
                            + "<p><b>Khu vui chơi:</b> " + safe(ticketInfo.getEntertainmentName()) + "</p>"
                            + "<p><b>Địa chỉ:</b> " + safe(ticketInfo.getEntertainmentAddress()) + "</p>"
                            + "<p><b>Ngày đi:</b> " + safe(String.valueOf(ticketInfo.getVisitDate())) + "</p>"
                            + "<p><b>Số lượng vé:</b> " + ticketInfo.getQuantity() + "</p>"
                            + "<p><b>Tổng tiền:</b> " + String.format("%,.0f VND", ticketInfo.getTotalPrice()) + "</p>"
                            + "<p><b>Thanh toán:</b> " + safe(ticketInfo.getPaymentMethod()) + "</p>"
                            + "<p><b>Trạng thái:</b> CANCELLED</p>"
                            + "</div></div>"
                            + "<p style='margin-top:22px;'>Nếu bạn muốn, hãy đặt lại vé mới trên hệ thống Au-Dela Booking.</p>"
                            + "</div></div></div>";

                        Email.sendHtmlEmail(currentUser.getEmail(), subject, html);
                        request.setAttribute("successMsg", "Hủy vé thành công! Email thông báo đã được gửi.");
                    } catch (Exception mailEx) {
                        mailEx.printStackTrace();
                        request.setAttribute("successMsg", "Hủy vé thành công!");
                    }
                }
            } catch (NumberFormatException ignored) {
            }
        }

        ArrayList<TicketBookingDTO> tickets = dao.getTicketsByUser(currentUser.getUserID());
        request.setAttribute("tickets", tickets);

        if ("1".equals(request.getParameter("success"))) {
            request.setAttribute("successMsg", "Đặt vé thành công! Vé PDF đã được gửi về email của bạn 🎉");
        }

        request.getRequestDispatcher("Mytickets.jsp").forward(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        request.setCharacterEncoding("UTF-8");
        response.setCharacterEncoding("UTF-8");

        HttpSession session = request.getSession(false);
        if (session == null || session.getAttribute("user") == null) {
            response.sendRedirect("login.jsp");
            return;
        }

        UserDTO currentUser = (UserDTO) session.getAttribute("user");

        String idStr = request.getParameter("entertainmentID");
        String visitDate = request.getParameter("visitDate");
        String quantityStr = request.getParameter("quantity");
        String paymentMethod = request.getParameter("paymentMethod");

        if (idStr == null || visitDate == null || visitDate.trim().isEmpty() || quantityStr == null) {
            response.sendRedirect("MainController?action=entertainment");
            return;
        }

        try {
            int entertainmentID = Integer.parseInt(idStr);
            int quantity = Integer.parseInt(quantityStr);
            if (quantity < 1) {
                quantity = 1;
            }

            TicketBookingDAO dao = new TicketBookingDAO();
            EntertainmentDTO e = dao.getEntertainmentByID(entertainmentID);
            if (e == null) {
                response.sendRedirect("MainController?action=entertainment");
                return;
            }

            int exp = currentUser.getExpPoints();
            double discountRate = 0;
            if (exp >= 25000) {
                discountRate = 0.10;
            } else if (exp >= 15000) {
                discountRate = 0.05;
            }

            double originalPrice = e.getPrice() * quantity;
            double totalPrice = originalPrice * (1 - discountRate);

            String finalPaymentMethod = (paymentMethod != null && !paymentMethod.trim().isEmpty())
                    ? paymentMethod
                    : "CASH";

            int ticketBookingId = dao.bookTicketAndReturnId(
                    currentUser.getUserID(),
                    entertainmentID,
                    visitDate,
                    quantity,
                    totalPrice,
                    finalPaymentMethod
            );

            if (ticketBookingId > 0) {
                dao.incrementBookedCount(entertainmentID);

                try {
                    String ticketCode = generateEntertainmentTicketCode(
                            currentUser.getUserID(),
                            e.getEntertainmentID(),
                            ticketBookingId
                    );

                    String pdfPath = createTicketPdf(
                            currentUser,
                            e,
                            ticketBookingId,
                            visitDate,
                            quantity,
                            totalPrice,
                            discountRate,
                            finalPaymentMethod
                    );

                    String subject = "Xác nhận vé vui chơi - Au-Dela Booking 🎟️";

                    String html = buildTicketEmailHtml(
                            currentUser.getName(),
                            e.getName(),
                            e.getAddress(),
                            visitDate,
                            quantity,
                            totalPrice,
                            discountRate,
                            finalPaymentMethod,
                            ticketCode
                    );

                    Email.sendHtmlEmailWithAttachment(
                            currentUser.getEmail(),
                            subject,
                            html,
                            pdfPath
                    );

                } catch (Exception mailEx) {
                    mailEx.printStackTrace();
                }

                response.sendRedirect("MyTicketsController?success=1");
            } else {
                response.sendRedirect("EntertainmentDetailController?id=" + entertainmentID + "&error=1");
            }

        } catch (Exception e) {
            e.printStackTrace();
            response.sendRedirect("MainController?action=entertainment");
        }
    }

    private TicketBookingDTO findTicketById(ArrayList<TicketBookingDTO> list, int ticketId) {
        if (list == null) {
            return null;
        }
        for (TicketBookingDTO t : list) {
            if (t.getTicketBookingID() == ticketId) {
                return t;
            }
        }
        return null;
    }

    private String safe(String value) {
        return value == null ? "" : value;
    }

    private String generateEntertainmentTicketCode(int userId, int entertainmentId, int ticketBookingId) {
        return "KH" + userId + "E" + entertainmentId + "T" + ticketBookingId;
    }

private String createTicketPdf(UserDTO user, EntertainmentDTO entertainment,
                               int ticketBookingId,
                               String visitDate, int quantity, double totalPrice,
                               double discountRate, String paymentMethod) throws Exception {

    File dir = new File(TICKET_DIR);
    if (!dir.exists()) {
        dir.mkdirs();
    }

    String ticketCode = generateEntertainmentTicketCode(
            user.getUserID(),
            entertainment.getEntertainmentID(),
            ticketBookingId
    );

    String filePath = TICKET_DIR + File.separator + "ticket_" + ticketCode + ".pdf";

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

    Paragraph sub = new Paragraph("VÉ CHECK-IN VUI CHƠI", boldFont);
    sub.setAlignment(Element.ALIGN_CENTER);
    sub.setSpacingAfter(10f);
    outerCell.addElement(sub);

    Paragraph code = new Paragraph("Mã KH: " + ticketCode, codeFont);
    code.setAlignment(Element.ALIGN_CENTER);
    code.setSpacingAfter(12f);
    outerCell.addElement(code);

    PdfPTable body = new PdfPTable(2);
    body.setWidthPercentage(100);
    body.setWidths(new float[]{3f, 1f});

    PdfPTable info = new PdfPTable(2);
    info.setWidthPercentage(100);

    addInfoCell(info, "Tên khách hàng", user.getName(), boldFont, normalFont);
    addInfoCell(info, "Khu vui chơi", entertainment.getName(), boldFont, normalFont);
    addInfoCell(info, "Địa chỉ", entertainment.getAddress(), boldFont, normalFont);
    addInfoCell(info, "Ngày đi", visitDate, boldFont, normalFont);
    addInfoCell(info, "Số lượng", String.valueOf(quantity), boldFont, normalFont);
    addInfoCell(info, "Đơn giá", String.format("%,.0f VND", entertainment.getPrice()), boldFont, normalFont);
    addInfoCell(info, "Giảm giá", (int) (discountRate * 100) + "%", boldFont, normalFont);
    addInfoCell(info, "Tổng tiền", String.format("%,.0f VND", totalPrice), boldFont, normalFont);
    addInfoCell(info, "Thanh toán", paymentMethod + " / PAID", boldFont, normalFont);
    addInfoCell(info, "Trạng thái", "PENDING", boldFont, normalFont);

    PdfPCell left = new PdfPCell(info);
    left.setBorder(Rectangle.NO_BORDER);
    left.setPaddingRight(10f);

    PdfPCell right = new PdfPCell(buildTicketQrImageBlockCompact(smallFont));
    right.setBorder(Rectangle.NO_BORDER);
    right.setHorizontalAlignment(Element.ALIGN_CENTER);
    right.setVerticalAlignment(Element.ALIGN_MIDDLE);

    body.addCell(left);
    body.addCell(right);

    outerCell.addElement(body);

    Paragraph footer = new Paragraph(
            "Quý khách vui lòng xuất trình vé này tại cổng để hoàn tất thủ tục check-in.",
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

    private PdfPTable buildTicketQrImageBlock(Font smallFont) throws Exception {
        PdfPTable qrBlock = new PdfPTable(1);
        qrBlock.setWidthPercentage(100);

        Image qrImg = Image.getInstance(QR_IMAGE_PATH);
        qrImg.scaleToFit(150, 150);
        qrImg.setAlignment(Element.ALIGN_CENTER);

        PdfPCell imgCell = new PdfPCell(qrImg, true);
        imgCell.setPadding(6f);
        imgCell.setBorderWidth(3f);
        imgCell.setBorderColor(new Color(240, 180, 20));
        imgCell.setHorizontalAlignment(Element.ALIGN_CENTER);
        imgCell.setVerticalAlignment(Element.ALIGN_MIDDLE);
        qrBlock.addCell(imgCell);

        Paragraph note = new Paragraph("Quét mã tại cổng / thanh toán", smallFont);
        note.setAlignment(Element.ALIGN_CENTER);

        PdfPCell noteCell = new PdfPCell(note);
        noteCell.setBorder(Rectangle.NO_BORDER);
        noteCell.setPaddingTop(6f);
        qrBlock.addCell(noteCell);

        return qrBlock;
    }

    private void addInfoCell(PdfPTable table, String label, String value,
                             Font labelFont, Font valueFont) {
        PdfPCell c1 = new PdfPCell(new Phrase(label, labelFont));
        c1.setBackgroundColor(new Color(245, 247, 250));
        c1.setPadding(8f);
        c1.setBorderColor(new Color(220, 220, 220));

        PdfPCell c2 = new PdfPCell(new Phrase(value == null ? "" : value, valueFont));
        c2.setBackgroundColor(Color.WHITE);
        c2.setPadding(8f);
        c2.setBorderColor(new Color(220, 220, 220));

        table.addCell(c1);
        table.addCell(c2);
    }

    private String buildTicketEmailHtml(String customerName, String entertainmentName, String address,
                                        String visitDate, int quantity, double totalPrice,
                                        double discountRate, String paymentMethod, String ticketCode) {

        return "<div style='font-family:Arial,sans-serif;background:#f5f7fb;padding:30px;'>"
                + "<div style='max-width:640px;margin:auto;background:#ffffff;border-radius:18px;overflow:hidden;"
                + "box-shadow:0 8px 30px rgba(0,0,0,0.08);'>"
                + "<div style='background:linear-gradient(135deg,#001e50,#0d3b8c);padding:28px;text-align:center;'>"
                + "<h1 style='margin:0;color:#febb02;font-size:28px;'>Au-Dela Booking</h1>"
                + "<p style='margin:8px 0 0;color:#ffffff;'>Xác nhận vé vui chơi</p>"
                + "</div>"
                + "<div style='padding:28px;color:#1f2937;'>"
                + "<p>Xin chào <b>" + customerName + "</b>,</p>"
                + "<p>Bạn đã đặt vé vui chơi thành công. Vé PDF được đính kèm trong email này.</p>"
                + "<div style='margin-top:20px;border:1px solid #e5e7eb;border-radius:14px;overflow:hidden;'>"
                + "<div style='background:#febb02;padding:12px 16px;font-weight:bold;color:#001e50;'>Thông tin vé</div>"
                + "<div style='padding:16px;background:#ffffff;'>"
                + "<p><b>Mã KH:</b> " + ticketCode + "</p>"
                + "<p><b>Khu vui chơi:</b> " + entertainmentName + "</p>"
                + "<p><b>Địa chỉ:</b> " + address + "</p>"
                + "<p><b>Ngày đi:</b> " + visitDate + "</p>"
                + "<p><b>Số lượng vé:</b> " + quantity + "</p>"
                + "<p><b>Giảm giá:</b> " + (int) (discountRate * 100) + "%</p>"
                + "<p><b>Tổng tiền:</b> " + String.format("%,.0f VND", totalPrice) + "</p>"
                + "<p><b>Thanh toán:</b> " + paymentMethod + " / PAID</p>"
                + "<p><b>Trạng thái:</b> PENDING</p>"
                + "</div></div>"
                + "<p style='margin-top:22px;'>Cảm ơn bạn đã sử dụng <b>Au-Dela Booking</b> ❤️</p>"
                + "</div></div></div>";
    }
    private PdfPTable buildTicketQrImageBlockCompact(Font smallFont) throws Exception {
    PdfPTable qrBlock = new PdfPTable(1);
    qrBlock.setWidthPercentage(100);

    Image qrImg = Image.getInstance(QR_IMAGE_PATH);
    qrImg.scaleToFit(95, 95);
    qrImg.setAlignment(Element.ALIGN_CENTER);

    PdfPCell imgCell = new PdfPCell(qrImg, true);
    imgCell.setPadding(6f);
    imgCell.setBorderWidth(2f);
    imgCell.setBorderColor(new Color(240, 180, 20));
    imgCell.setHorizontalAlignment(Element.ALIGN_CENTER);
    imgCell.setVerticalAlignment(Element.ALIGN_MIDDLE);
    qrBlock.addCell(imgCell);

    Paragraph note = new Paragraph("Quét tại cổng", smallFont);
    note.setAlignment(Element.ALIGN_CENTER);

    PdfPCell noteCell = new PdfPCell(note);
    noteCell.setBorder(Rectangle.NO_BORDER);
    noteCell.setPaddingTop(4f);
    qrBlock.addCell(noteCell);

    return qrBlock;
}
}