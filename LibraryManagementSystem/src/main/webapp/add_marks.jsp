<%@ page import="java.sql.*" %>

<html>
<head>
    <title>Add Student Marks</title>
</head>
<link rel="stylesheet" type="text/css" href="Style.css">
<div class="container">
<body>

<%
Connection conn = null;
try {
    Class.forName("com.mysql.cj.jdbc.Driver");
    conn = DriverManager.getConnection("jdbc:mysql://localhost:3306/library_db", "root", "root");
} catch (Exception e) {
    e.printStackTrace();
}
%>

<h2>Enter Student Marks</h2>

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
            String subId = rs3.getString("subject_id");
            String subName = rs3.getString("subject_name");
    %>
    <option value="<%=subId%>" <%= subId.equals(selectedSubject) ? "selected" : "" %>>
        <%= subName %>
    </option>
    <% } } %>
</select>
<br><br>

</form>

<%
String selectedSubject = request.getParameter("subject_name");

if(selectedCourse != null && selectedYear != null && selectedSubject != null){
%>

<!-- Student Marks Form -->
<form method="post" action="Savemarks.jsp">

<input type="hidden" name="course" value="<%=selectedCourse%>">
<input type="hidden" name="year" value="<%=selectedYear%>">
<input type="hidden" name="subject" value="<%=selectedSubject%>">

<table border="1" cellpadding="5">
<tr>
    <th>Roll No</th>
    <th>Student Name</th>
    <th>Marks</th>
</tr>

<%
PreparedStatement ps2 = conn.prepareStatement("SELECT * FROM Student WHERE Course_id=? AND AC_id=?");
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
        <input type="number" name="marks_<%=studentId%>" >
    </td>
</tr>

<%
}
%>
</table>

<br>
<input type="submit" value="Save Marks">

</form>

<%
}
%>

</body>
</div>
</html>