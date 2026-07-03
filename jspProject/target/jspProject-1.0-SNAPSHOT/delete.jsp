

<%@page import="java.sql.PreparedStatement"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>

<%@include file="Db.jsp" %>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>Delete page</title>
    </head>
    <body>
        <%int id = Integer.parseInt(request.getParameter("id"));
         PreparedStatement ps = con.prepareStatement("delete from users where id = ?");
          ps.setInt(1, id);
          ps.executeUpdate();
          response.sendRedirect("userlist.jsp");
        %>
    </body>
</html>
