
<%@page import="java.sql.PreparedStatement"%>
<%@page import="java.sql.ResultSet"%>
<%@page import="java.sql.Statement"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@include file="Db.jsp" %>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>Edit page</title>
        <%@include file="link.jsp" %>
    </head>
    <%@include file="nav.jsp" %>
    <body>
        <h2 class="text-center mt-5">User List</h2>


        <%    int id = Integer.parseInt(request.getParameter("id"));
            Statement st = con.createStatement();

            ResultSet rs = st.executeQuery("SELECT * FROM users where ID=" + id);

            while (rs.next()) {
        %>

        <form method="post" class="container border mt-3 p-4">

            <div class="row mb-3 ">
                <label for="name" class="col-sm-2 col-form-label">Username</label>
                <div class="col-sm-10">
                    <input type="text" name="name" value="<%= rs.getString("name")%>" class="form-control" id="name">
                </div>
            </div>
            <div class="row mb-3">
                <label for="email" class="col-sm-2 col-form-label">email</label>
                <div class="col-sm-10">
                    <input type="email" name="email"  value="<%= rs.getString("email")%>"  class="form-control" id="email">
                </div>
            </div>

            <div class="row mb-3">
                <label for="country" class="col-sm-2 col-form-label">Country</label>
                <div class="col-sm-10">
                    <input type="text" name="country"  value="<%= rs.getString("country")%> " class="form-control" id="country">
                </div>
            </div>

            <button type="submit" class="btn btn-primary">Update user</button>
        </form>

        <%
            }

            if (request.getMethod().equalsIgnoreCase("post")) {
                String name = request.getParameter("name");
                String email = request.getParameter("email");
                String country = request.getParameter("country");

                PreparedStatement ps = con.prepareStatement(
                        "UPDATE users SET name=?, email=?, country=? WHERE id=?");

                ps.setString(1, name);
                ps.setString(2, email);
                ps.setString(3, country);
                ps.setInt(4, id);

                int rows = ps.executeUpdate();

                out.println("<p> user update successfuly..</p>");
                response.sendRedirect("userlist.jsp");

            }
            rs.close();
            st.close();
        %>

        <a class="btn btn-outline-secondary ms-5 " href="userlist.jsp">viwe all users</a>




    </body>
    <%@include file="footer.jsp" %>
</html>
