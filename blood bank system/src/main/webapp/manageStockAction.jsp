<%@ page import="project.ConnectionProvider" %>
<%@ page import="java.sql.*" %>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>

<%
String bloodgroup = request.getParameter("bloodgroup");
String incdec = request.getParameter("incdec");
String units = request.getParameter("units");

// Validate input
if (bloodgroup == null || incdec == null || units == null || units.trim().equals("")) {
    response.sendRedirect("manageStock.jsp?msg=invalid");
    return;
}

int units1 = 0;
try {
    units1 = Integer.parseInt(units.trim());
} catch (NumberFormatException e) {
    response.sendRedirect("manageStock.jsp?msg=invalid");
    return;
}

// Choose SQL based on inc/dec
String sql = "";
if (incdec.equals("inc")) {
    sql = "UPDATE stock SET units = units + ? WHERE bloodgroup = ?";
} else {
    sql = "UPDATE stock SET units = units - ? WHERE bloodgroup = ?";
}

try (Connection con = ConnectionProvider.getCon();
     PreparedStatement ps = con.prepareStatement(sql)) {

    ps.setInt(1, units1);
    ps.setString(2, bloodgroup);

    int updated = ps.executeUpdate();

    if (updated > 0) {
        response.sendRedirect("manageStock.jsp?msg=valid");
    } else {
        response.sendRedirect("manageStock.jsp?msg=notfound");
    }

} catch (Exception e) {
    e.printStackTrace();
    response.sendRedirect("manageStock.jsp?msg=invalid");
}
%>
