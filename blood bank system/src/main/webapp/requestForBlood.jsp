<%@page import="project.ConnectionProvider" %>
<%@page import="java.sql.*" %>
<%@include file="header.html"%>
<html>
<head>
<style>
#customers {
  font-family: "Trebuchet MS", Arial, Helvetica, sans-serif;
  border-collapse: collapse;
  width: 95%;
}

#customers td, #customers th {
  border: 1px solid #ddd;
  padding: 8px;
}

#customers tr:nth-child(even){background-color: #f2f2f2;}

#customers tr:hover {background-color: #ddd;}

#customers th {
  padding-top: 12px;
  padding-bottom: 12px;
  text-align: left;
  background-color: #4CAF50;
  color: white;
}
</style>
</head>
<body>
<br>
<center>
<table id="customers">
    <tr>
        <th>Name</th>
        <th>Mobile Number</th>
        <th>Email</th>
        <th>Blood Group</th>
        <th>Done</th>
        <th>Delete</th>
    </tr>

<%
try {
    Connection con = ConnectionProvider.getCon();
    Statement st = con.createStatement();
    ResultSet rs = st.executeQuery("SELECT name, mobilenumber, email, bloodgroup FROM bloodrequest WHERE status='pending'");

    while (rs.next()) {
        String name = rs.getString("name");
        String mobile = rs.getString("mobilenumber");
        String email = rs.getString("email");
        String bg = rs.getString("bloodgroup");

        // defensive: avoid null in link
        if (mobile == null) mobile = "";
        mobile = mobile.trim();
%>
    <tr>
        <td><%= name %></td>
        <td><%= mobile %></td>
        <td><%= email %></td>
        <td><%= bg %></td>

        <!-- correct links: do not put <td> inside href -->
        <td>
            <a href="requestForBloodDone.jsp?mobilenumber=<%= java.net.URLEncoder.encode(mobile, "UTF-8") %>">
                Done
            </a>
        </td>

        <td>
            <a href="requestForBloodDelete.jsp?mobilenumber=<%= java.net.URLEncoder.encode(mobile, "UTF-8") %>"
               onclick="return confirm('Delete this request?');">
                Delete
            </a>
        </td>
    </tr>
<%
    } // end while

    rs.close();
    st.close();
    con.close();
} catch (Exception e) {
    out.println("<tr><td colspan='6'>Error loading requests.</td></tr>");
    // for dev: e.printStackTrace(new java.io.PrintWriter(out));
}
%>
</table>
</center>

<br>
<br>
<br>
<br>

</body>
</html>