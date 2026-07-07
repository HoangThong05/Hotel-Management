package controller;

import java.io.File;
import java.io.IOException;
import java.nio.file.Paths;
import javax.servlet.ServletException;
import javax.servlet.annotation.MultipartConfig;
import javax.servlet.http.*;

@MultipartConfig(
    fileSizeThreshold = 1024 * 1024 * 1,
    maxFileSize = 1024 * 1024 * 10,
    maxRequestSize = 1024 * 1024 * 50
)
public class UploadFileController extends HttpServlet {

    private static final String UPLOAD_DIR = "D:/HotelUploads";

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        request.setCharacterEncoding("UTF-8");

        try {
            Part filePart = request.getPart("file");
            if (filePart == null || filePart.getSize() == 0) {
                request.setAttribute("error", "Vui lòng chọn file.");
                request.getRequestDispatcher("upload.jsp").forward(request, response);
                return;
            }

            String originalFileName = Paths.get(filePart.getSubmittedFileName())
                    .getFileName().toString();

            String safeFileName = System.currentTimeMillis() + "_" + originalFileName;

            File uploadDir = new File(UPLOAD_DIR);
            if (!uploadDir.exists()) {
                uploadDir.mkdirs();
            }

            String filePath = UPLOAD_DIR + File.separator + safeFileName;
            filePart.write(filePath);

            request.setAttribute("msg", "Upload thành công!");
            request.setAttribute("fileName", safeFileName);
            request.getRequestDispatcher("upload.jsp").forward(request, response);

        } catch (Exception e) {
            e.printStackTrace();
            request.setAttribute("error", "Upload thất bại!");
            request.getRequestDispatcher("upload.jsp").forward(request, response);
        }
    }
}