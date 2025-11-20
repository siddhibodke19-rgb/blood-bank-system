<%@page import ="project.ConnectionProvider" %>
<%@page import="java.sql.*" %>
<%@include file="header.html"%>
<html>
<head>
<link rel="stylesheet" href="style.css" type="text/css" media="screen">
<style>
input[type="text"], input[type="password"], input[type="submit"],select
<style>
    #customers {
        border-collapse: collapse;
        width: 60%;
        margin-left: auto;
        margin-right: auto;
    }

    #customers th, #customers td {
        border: 1px solid #ddd;
        padding: 8px;
        text-align: center;
    }

    .message {
        text-align: center;
        font-size: 20px;
        margin-top: 15px;
    }
</style>

</style>
</head>
<%@ page import="project.ConnectionProvider" %>
<%@ page import="java.sql.*" %>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>

<body>

<!-- ======== STATUS MESSAGES ======== -->
<%
    String msg = request.getParameter("msg");

    if ("valid".equals(msg)) {
%>
        <div class="message" style="color:green;">Stock Updated Successfully!</div>
<%
    } else if ("invalid".equals(msg)) {
%>
        <div class="message" style="color:red;">Invalid Input! Try Again.</div>
<%
    } else if ("notfound".equals(msg)) {
%>
        <div class="message" style="color:red;">Blood Group Not Found!</div>
<%
    }
%>

<!-- ======== HEADER ======== -->
<center>
    <h2>Manage Blood Stock</h2>

    <!-- ======== UPDATE STOCK FORM ======== -->
    <form action="manageStockAction.jsp" method="post">

        <h3>Select Blood Group</h3>
        <select name="bloodgroup" required>
            <option value="A+">A+</option>
            <option value="A-">A-</option>
            <option value="B+">B+</option>
            <option value="B-">B-</option>
            <option value="O+">O+</option>
            <option value="O-">O-</option>
            <option value="AB+">AB+</option>
            <option value="AB-">AB-</option>
        </select>

        <h3>Action</h3>
        <select name="incdec" required>
            <option value="inc">Increase</option>
            <option value="dec">Decrease</option>
        </select>

        <h3>Units</h3>
        <input type="number" name="units" min="1" required placeholder="Enter Units">

        <br><br>
        <button type="submit">Update Stock</button>

    </form>
</center>

<br><br>

<!-- ======== DISPLAY CURRENT STOCK ======== -->
<center>
    <table id="customers">
        <tr>
            <th>Blood Group</th>
            <th>Units</th>
        </tr>

        <%
            try (Connection con = ConnectionProvider.getCon();
                 Statement st = con.createStatement();
                 ResultSet rs = st.executeQuery("SELECT * FROM stock")) {

                while (rs.next()) {
        %>
                    <tr>
                        <td><%= rs.getString("bloodgroup") %></td>
                        <td><%= rs.getInt("units") %></td>
                    </tr>
        <%
                }

            } catch (Exception e) {
                out.println("<tr><td colspan='2'>Error loading stock.</td></tr>");
            }
        %>

    </table>
</center>

</body>
</html>
