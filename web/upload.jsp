<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Upload File</title>
</head>
<body>
    <h2>Upload file</h2>

    <form action="UploadFileController" method="post" enctype="multipart/form-data">
        <input type="file" name="file" required />
        <button type="submit">Upload</button>
    </form>

    <p style="color:red">${error}</p>
    <p style="color:green">${msg}</p>

    <c:if test="${not empty fileName}">
        <p>
            File đã upload:
            <a href="DownloadFileController?fileName=${fileName}">${fileName}</a>
        </p>
    </c:if>
</body>
</html>