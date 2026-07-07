package controller;

import java.io.*;
import javax.servlet.ServletException;
import javax.servlet.http.*;

public class DownloadFileController extends HttpServlet {

    private static final String UPLOAD_DIR = "D:/HotelUploads";

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String fileName = request.getParameter("fileName");

        if (fileName == null || fileName.trim().isEmpty()) {
            response.getWriter().write("Thiếu tên file.");
            return;
        }

        File file = new File(UPLOAD_DIR, fileName);

        if (!file.exists()) {
            response.getWriter().write("File không tồn tại.");
            return;
        }

        response.setContentType("application/octet-stream");
        response.setHeader("Content-Disposition", "attachment; filename=\"" + file.getName() + "\"");
        response.setContentLengthLong(file.length());

        try (FileInputStream fis = new FileInputStream(file);
             OutputStream os = response.getOutputStream()) {

            byte[] buffer = new byte[4096];
            int bytesRead;

            while ((bytesRead = fis.read(buffer)) != -1) {
                os.write(buffer, 0, bytesRead);
            }
        }
    }
}