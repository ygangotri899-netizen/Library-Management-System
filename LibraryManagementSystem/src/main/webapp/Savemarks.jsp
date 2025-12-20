<%@ page import="java.sql.*" %>
<%@ page import="java.util.*" %>


<%
Connection conn = null;
try {
    Class.forName("com.mysql.cj.jdbc.Driver");
    conn = DriverManager.getConnection("jdbc:mysql://localhost:3306/library_db", "root", "root");

    String course = request.getParameter("course");
    String year = request.getParameter("year");
    String subject = request.getParameter("subject");

    // Get all student fields
    Enumeration<String> params = request.getParameterNames();
    while(params.hasMoreElements()){
        String param = params.nextElement();

        if(param.startsWith("marks_")){
            int studentId = Integer.parseInt(param.substring(6));
            String marksValue = request.getParameter(param);

            PreparedStatement ps = conn.prepareStatement("INSERT INTO marks(student_id, subject_id, marks, course_id, AC_id) VALUES(?,?,?,?,?)"
            );

            ps.setInt(1, studentId);
            ps.setString(2, subject);
            ps.setInt(3, Integer.parseInt(marksValue));
            ps.setString(4, course);
            ps.setString(5, year);

            ps.executeUpdate();
        }
    }

    out.println("<h2>Marks Saved Successfully!</h2>");
} catch(Exception e){
    out.println("Error: " + e.getMessage());
}
%>