<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8">
  <meta name="viewport" content="width=device-width, initial-scale=1.0">
  <title>Faculty Menu</title>

  <style>
    * {
      margin: 0;
      padding: 0;
      box-sizing: border-box;
    }

    nav {
      background: #F9ACFA;
    }

    nav ul {
      list-style: none;
      display: flex; /* horizontal main menu */
    }

    nav ul li {
      position: relative; /* needed for dropdown positioning */
    }

    nav ul li a {
      display: block;
      padding: 14px 20px;
      color: black;
      text-decoration: none;
      font-size: 18px;
    }

    nav ul li a:hover {
      background: lightblue;
    }

    /* First-level dropdown menu */
    nav ul li ul {
      position: absolute;
      top: 100%;
      left: 0;
      background: lightblue;
      display: none;
      flex-direction: column;
      min-width: 180px;
      z-index: 10;
    }

    nav ul li:hover > ul {
      display: flex;
    }

    nav ul li ul li a {
      color: black;
      padding: 10px;
    }

    nav ul li ul li a:hover {
      background: #555;
    }

    /* Nested submenu for Books (flyout to the right) */
    nav ul li ul li {
      position: relative; /* parent li for nested submenu */
    }

    .books-submenu {
      display: none;
      position: absolute;
      top: 0;       /* align top with Books li */
      left: 100%;   /* fly out to the right */
      background: lightblue;
      min-width: 150px;
      flex-direction: column;
      z-index: 1000;
    }

    nav ul li ul li:hover > .books-submenu {
      display: flex;
    }

    .books-submenu li a {
      color: black;
      padding: 10px;
      text-decoration: none;
    }

    .books-submenu li a:hover {
      background: #555;
    }
    .transport-submenu {
    display: none;
    position: absolute;
    top: 0;
    left: 100%;
    background: lightblue;
    min-width: 150px;
    flex-direction: column;
    z-index: 1000;
}

nav ul li ul li:hover > .transport-submenu {
    display: flex;
}
.stationery-submenu {
    display: none;
    position: absolute;
    top: 0;
    left: 100%;
    background: lightblue;
    min-width: 150px;
    flex-direction: column;
    z-index: 1000;
}

nav ul li ul li:hover > .stationary-submenu {
    display: flex;
}
    
  </style>
</head>
<style>
body {
      background: url("images/student.jpg") no-repeat center center fixed;
      background-size: cover;
      font-family: Arial, sans-serif;
      color: black;
     
}</style>

<body>

  <nav>
    <ul>
    

      <li>
        <a href="Search_Student.jsp">search student</a>
        
      </li>
      <li>
      <a href="view_my_marks.jsp">view my marks</a>

		<li>
        <a href="view_my_attendance.jsp">view my Attendance</a>
        
      </li>


      
       <li>
      <a href="logout.jsp">Logout</a>
   
   </nav>

</body>
</html>