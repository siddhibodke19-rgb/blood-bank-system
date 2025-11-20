<%@ page import="project.ConnectionProvider" %>
<%@ page import="java.sql.*" %>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>

<%
    String idParam = request.getParameter("id");
    String mobileParam = request.getParameter("mobilenumber");

    boolean ok = false;

    try (Connection con = ConnectionProvider.getCon()) {
        if (idParam != null && !idParam.trim().isEmpty()) {
            try (PreparedStatement ps = con.prepareStatement(
                    "DELETE FROM bloodrequest WHERE id = ?")) {
                ps.setInt(1, Integer.parseInt(idParam.trim()));
                int r = ps.executeUpdate();
                ok = (r > 0);
            }
        } else if (mobileParam != null && !mobileParam.trim().isEmpty()) {
            try (PreparedStatement ps = con.prepareStatement(
                    "DELETE FROM bloodrequest WHERE mobilenumber = ?")) {
                ps.setString(1, mobileParam.trim());
                int r = ps.executeUpdate();
                ok = (r > 0);
            }
        } else {
            ok = false;
        }
    } catch (NumberFormatException nfe) {
        ok = false;
    } catch (Exception e) {
        e.printStackTrace();
        ok = false;
    }

    if (ok) {
        response.sendRedirect("requestForBlood.jsp?msg=deleted");
    } else {
        response.sendRedirect("requestForBlood.jsp?msg=error");
    }
%>
