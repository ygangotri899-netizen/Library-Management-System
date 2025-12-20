<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8">
  <meta name="viewport" content="width=device-width, initial-scale=1.0">
  <title>Principal Menu</title>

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
    body
    {
    background:url("images/principal.jpg");
    background-size:cover;
    font-family:Arial,sans-serif;}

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

<body>

  <nav>
    <ul>

      <li>
        <a href="#">Department</a>
        <ul>
          <li><a href="add_department.jsp">Add Department</a></li>
          <li><a href="update_department.jsp">Update Department</a></li>
          <li><a href="delete_department.jsp">Delete Department</a></li>
        </ul>
      </li>

		<li>
        <a href="#">Course</a>
        <ul>
          <li><a href="add_course.jsp">Add Course</a></li>
          <li><a href="update_course.jsp">Update Course</a></li>
           <li><a href="delete_course.jsp">Delete Course</a></li>
          
        </ul>
      </li>


      <li>
        <a href="#">Subject</a>
        <ul>
          <li><a href="add_subject.jsp">Add Subject</a></li>
          <li><a href="update_subject.jsp">Update Subject</a></li>
           <li><a href="delete_subject.jsp">Delete Subject</a></li>
          
        </ul>
      </li>

      <li>
        <a href="#">Academic year</a>
        <ul>
          <li><a href="add_acyear.jsp">Add Academic year</a></li>
          <li><a href="update_acyear.jsp">Update Academic year</a></li>
          <li><a href="delete_acyear.jsp">Delete Academic year</a></li>   
       </ul>
      </li>
    
    
		<li>
        <a href="#">Session</a>
        <ul>
          <li><a href="add_session.jsp">Add Session</a></li>
          <li><a href="update_session.jsp">Update Session</a></li>
          <li><a href="delete_session.jsp">Delete Session</a></li>
             
       </ul>
      </li>
      <li>
      <a href="logout.jsp">Logout</a>
   
   </nav>

</body>
</html>