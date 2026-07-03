

<%@page import="java.sql.ResultSet"%>
<%@page import="java.sql.Statement"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@include file="Db.jsp" %>

<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>list of Useres</title>
        <%@include file="link.jsp" %>
    </head>
    <%@include file="nav.jsp" %>
    <body>
        
        
        <div style="height: 69vh;">
            <h2 class="text-center mt-5">User List</h2>
            
            <table class="table table-striped container  border mt-5">
  <thead>
    <tr>
      <th scope="col">id</th>
      <th scope="col">Name</th>
      <th scope="col">Email</th>
      <th scope="col">Country</th>
        <th scope="col">Action</th>
      
    </tr>
  </thead>
  <tbody>
<%
    Statement st = con.createStatement();
    ResultSet rs = st.executeQuery("SELECT * FROM users");

    while (rs.next()) {
%>

<tr>
    <td><%= rs.getInt("id") %></td>
    <td><%= rs.getString("name") %></td>
    <td><%= rs.getString("email") %></td>
    <td><%= rs.getString("country") %></td>
    <td>
        <a href="edit.jsp?id=<%= rs.getInt("id") %>" class="btn btn-warning btn-sm">Edit</a>
        <a href="delete.jsp?id=<%= rs.getInt("id") %>" class="btn btn-danger btn-sm">Delete</a>
    </td>
</tr>

<%
    }

    rs.close();
    st.close();
%>
</tbody>
</table>

<div class="container mt-4">
    <div class="d-flex gap-2 justify-content-center">

        <a href="index.jsp" class="btn btn-primary">
            Home
        </a>

        <a href="add.jsp" class="btn btn-success">
            Add New User
        </a>

        <a href="userlist.jsp" class="btn btn-info text-white">
            View All Users
        </a>

    </div>
</div>
        </div>



        
    </body>
    <%@include file="footer.jsp" %>
</html>
