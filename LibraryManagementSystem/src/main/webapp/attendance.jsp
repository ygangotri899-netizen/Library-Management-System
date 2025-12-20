<%@ page import="java.sql.Connection, java.sql.DriverManager, java.sql.PreparedStatement, java.sql.ResultSet, java.sql.Statement" %>
<%@ page import="com.DBconnection" %>

<html>
<head>
    <title>Attendance Entry</title>
</head>
<link rel="stylesheet" type="text/css" href="Style.css">
<div class="container">
<body>
<%
Connection conn = null;
try {
    Class.forName("com.mysql.cj.jdbc.Driver"); // MySQL driver
    conn = DriverManager.getConnection("jdbc:mysql://localhost:3306/library_db", "root", "root");
} catch (Exception e) {
    e.printStackTrace();
}
%>

<h2>Enter Student Attendance</h2>

<form method="post">

<!-- Select Course -->
Course:
<select name="course_name" onchange="this.form.submit()">
    <option value="">-- Select Course --</option>
    <%
        Statement st1 = conn.createStatement();
        ResultSet rs1 = st1.executeQuery("SELECT * FROM course");
        String selectedCourse = request.getParameter("course_name");
        while(rs1.next()) {
            String courseId = rs1.getString("course_id");
            String courseName = rs1.getString("course_name");
    %>
        <option value="<%=courseId%>" <%= courseId.equals(selectedCourse) ? "selected" : "" %>>
            <%= courseName %>
        </option>
    <% } %>
</select>
<br><br>

<!-- Select Academic Year -->
Academic Year:
<select name="AC_year" onchange="this.form.submit()">
    <option value="">-- Select Year --</option>
    <%
        Statement st2 = conn.createStatement();
        ResultSet rs2 = st2.executeQuery("SELECT * FROM AcademicYear");
        String selectedYear = request.getParameter("AC_year");
        while(rs2.next()) {
            String acId = rs2.getString("AC_id");
            String acYear = rs2.getString("AC_year");
    %>
        <option value="<%=acId%>" <%= acId.equals(selectedYear) ? "selected" : "" %>>
            <%= acYear %>
        </option>
    <% } %>
</select>
<br><br>

<!-- Select Subject -->
Subject:
<select name="subject_name" onchange="this.form.submit()">
    <option value="">-- Select Subject --</option>
    <%
        if(selectedCourse != null && selectedYear != null){
            PreparedStatement ps = conn.prepareStatement("SELECT * FROM Subject WHERE course_id=? AND AC_id=?");
            ps.setString(1, selectedCourse);
            ps.setString(2, selectedYear);
            ResultSet rs3 = ps.executeQuery();
            String selectedSubject = request.getParameter("subject_name");

            while(rs3.next()){
                String deptId = rs3.getString("department_id");
                String subjectName = rs3.getString("subject_name");
    %>
        <option value="<%=deptId%>" <%= deptId.equals(selectedSubject) ? "selected" : "" %>>
            <%= subjectName %>
        </option>
    <%      }
        }
    %>
</select>
<br><br>

</form>

<%
String selectedSubject = request.getParameter("subject_name");

if(selectedCourse != null && selectedYear != null && selectedSubject != null){
%>

<!-- Display Student List & Attendance Form -->
<form method="post" action="SaveAttendance.jsp">
<input type="hidden" name="subject" value="<%=selectedSubject%>">

<table border="1" cellpadding="5">
<tr>
    <th>Roll No</th>
    <th>Student Name</th>
    <th>Status</th>
</tr>

<%
PreparedStatement ps2 = conn.prepareStatement("SELECT * FROM Student WHERE course_id=? AND AC_id=?");
ps2.setString(1, selectedCourse);
ps2.setString(2, selectedYear);

ResultSet rs4 = ps2.executeQuery();

while(rs4.next()){
    int studentId = rs4.getInt("student_id");
    String studentName = rs4.getString("student_name");
%>
<tr>
    <td><%=studentId%></td>
    <td><%=studentName%></td>
    <td>
        <input type="radio" name="att_<%=studentId%>" value="P" style="accent-color: green;"checked> Present
        <input type="radio" name="att_<%=studentId%>" value="A" style="accent-color: red;"> Absent
       
    </td>
</tr>
<%
}
%>
</table>

<br>
<input type="submit" value="Save Attendance">
<button onclick="window.print()">print report</button>

</form>

<%
}
%>

</body>
</div>
</html>