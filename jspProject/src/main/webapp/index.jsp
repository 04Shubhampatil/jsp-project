<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Home Page</title>

       <%@include file="link.jsp" %>
  
</head>
<%@include file="nav.jsp" %>
<body class="bg-light">

    <div class="container mt-5 " style="height: 69vh;">

        <div class="card shadow-lg p-5 text-center">

            <h1 class="text-primary mb-4">
                Welcome to JSP Web App
            </h1>

            <p class="lead mb-4">
                User Management System using JSP, JDBC, and MySQL
            </p>

            <div class="d-flex justify-content-center gap-3">

                <a href="add.jsp" class="btn btn-success btn-lg">
                    Add New User
                </a>

                <a href="userlist.jsp" class="btn btn-primary btn-lg">
                    View All Users
                </a>

            </div>

        </div>

    </div>

   
</body>
<%@include file="footer.jsp" %>
</html>