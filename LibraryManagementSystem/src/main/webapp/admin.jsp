<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8">
  <meta name="viewport" content="width=device-width, initial-scale=1.0">
  <title>Admin Menu</title>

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

<body>

  <nav>
    <ul>
      <li>
        <a href="#">Facility</a>
        <ul>
          <li>
            <a href="#">Books</a>
            <ul class="books-submenu">
              <li><a href="add_book.jsp">Add Book</a></li>
              <li><a href="update_book.jsp">Update Book</a></li>
              <li><a href="delete_book.jsp">Delete Book</a></li>
            </ul>
          </li>
 <li>
            <a href="#">Transport</a>
            <ul class="transport-submenu">
              <li><a href="add_transport.jsp">Add Transport</a></li>
              <li><a href="update_transport.jsp">Update Transport</a></li>
              <li><a href="delete_transport.jsp">Delete Transport</a></li>
            </ul>
         
          </li>
           <li>
           <a href="#">Stationery</a>
            <ul class="stationery-submenu">
              <li><a href="add_stationery.jsp">Add Stationery</a></li>
              <li><a href="update_stationery.jsp">Update Stationery</a></li>
              <li><a href="delete_stationery.jsp">Delete Stationery</a></li>
            </ul>
          
        </ul>
      </li>

      <li>
        <a href="#">Principal</a>
        <ul>
          <li><a href="add_principal.jsp">Add Principal</a></li>
          <li><a href="update_principal.jsp">Update Principal</a></li>
          <li><a href="delete_principal.jsp">Delete Principal</a></li>
        </ul>
      </li>

      <li>
        <a href="#">Faculty</a>
        <ul>
          <li><a href="add_faculty.jsp">Add Faculty</a></li>
          <li><a href="update_faculty.jsp">Update Faculty</a></li>
           <li><a href="delete_faculty.jsp">Delete Faculty</a></li>
          
        </ul>
      </li>

      <li>
        <a href="#">Student</a>
        <ul>
          <li><a href="add_student.jsp">Add Student</a></li>
          <li><a href="update_student.jsp">Update Student</a></li>
          <li><a href="delete_student.jsp">Delete Student</a></li>
          
        </ul>
      </li>
    </ul>
  </nav>

</body>
<p> You have been logged out</p>
<a href="logout.jsp">Logout</a>
</html>