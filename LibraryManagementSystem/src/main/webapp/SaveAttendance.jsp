<%@ page import="java.sql.*" %>
<%@ page import="java.util.*" %>


<%
Connection conn = null;
try {
    Class.forName("com.mysql.cj.jdbc.Driver");
    conn = DriverManager.getConnection("jdbc:mysql://localhost:3306/library_db", "root", "root");
} catch (Exception e) {
    e.printStackTrace();
}

String subjectid = request.getParameter("subject_id"); // now guaranteed to exist

java.util.Enumeration en = request.getParameterNames();

while(en.hasMoreElements()){
    String param = (String) en.nextElement();

    if(param.startsWith("att_")){
        String student_id = param.substring(4); // extract student id
        String status = request.getParameter(param);

        PreparedStatement ps = conn.prepareStatement(
            "INSERT INTO attendance(student_id, subject_id, currentdate, status) VALUES(?,?,CURDATE(),?)"
        );

        ps.setString(1, student_id);
        ps.setString(2, subjectid);
        ps.setString(3, status);
        ps.executeUpdate();
    }
}

out.println("<h3>Attendance Saved Successfully!</h3>");
%>