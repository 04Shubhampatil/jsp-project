

<%@page import="java.sql.PreparedStatement"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@include file="Db.jsp" %>
<%@include file="link.jsp" %>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">

        <title>JSP Page</title>
    </head>
    <%@include file="nav.jsp" %>
    <body>

        <div style="height: 73vh;">
             <h2 class="text-center mt-3">Add new user!</h2>
        <form method="post" class="container border mt-3 p-4">

            <div class="row mb-3 ">
                <label for="name" class="col-sm-2 col-form-label">Username</label>
                <div class="col-sm-10">
                    <input type="text" name="name" class="form-control" id="name">
                </div>
            </div>
            <div class="row mb-3">
                <label for="email" class="col-sm-2 col-form-label">email</label>
                <div class="col-sm-10">
                    <input type="email" name="email" class="form-control" id="email">
                </div>
            </div>

            <div class="row mb-3">
                <label for="country" class="col-sm-2 col-form-label">Country</label>
                <div class="col-sm-10">
                    <input type="text" name="country" class="form-control" id="country">
                </div>
            </div>

            <button type="submit" class="btn btn-primary">Add user</button>
        </form>

        <%            if (request.getMethod().equalsIgnoreCase("post")) {
                String name = request.getParameter("name");
                String email = request.getParameter("email");
                String country = request.getParameter("country");

                PreparedStatement ps = con.prepareStatement(
                        "INSERT INTO users(name, email, country) VALUES (?, ?, ?)");

                ps.setString(1, name);
                ps.setString(2, email);
                ps.setString(3, country);

                int rows = ps.executeUpdate();

                out.println("<p> user added successfuly..</p>");

            }
        %>
        <a class="btn btn-outline-secondary ms-5 " href="userlist.jsp">viwe all users</a>
        </div>

    </body>
<%@include file="footer.jsp" %>
</html>
