

<%@ page language="java" contentType="text/html; charset=UTF-8" %>
<html>
<head>
    <title>File Upload</title>
</head>
<body>

<h2>Upload File</h2>

<form action="UploadServlet" method="post" enctype="multipart/form-data">
    Select File:
    <input type="file" name="file" required />
    <br><br>
    <input type="submit" value="Upload">
</form>

</body>
</html>
