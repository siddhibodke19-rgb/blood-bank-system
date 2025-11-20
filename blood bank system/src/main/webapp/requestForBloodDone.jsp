<%@ page import="project.ConnectionProvider" %>
<%@ page import="java.sql.*" %>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>

<%
    // Prefer id (more reliable). If id not provided, fall back to mobilenumber.
    String idParam = request.getParameter("id");
    String mobileParam = request.getParameter("mobilenumber");

    boolean ok = false;

    try (Connection con = ConnectionProvider.getCon()) {

        if (idParam != null && !idParam.trim().isEmpty()) {
            // update by id
            try (PreparedStatement ps = con.prepareStatement(
                    "UPDATE bloodrequest SET status = 'completed' WHERE id = ?")) {
                ps.setInt(1, Integer.parseInt(idParam.trim()));
                int r = ps.executeUpdate();
                ok = (r > 0);
            }

        } else if (mobileParam != null && !mobileParam.trim().isEmpty()) {
            // update by mobilenumber
            try (PreparedStatement ps = con.prepareStatement(
                    "UPDATE bloodrequest SET status = 'completed' WHERE mobilenumber = ?")) {
                ps.setString(1, mobileParam.trim());
                int r = ps.executeUpdate();
                ok = (r > 0);
            }
        } else {
            // nothing to do
            ok = false;
        }

    } catch (NumberFormatException nfe) {
        // invalid id format
        ok = false;
    } catch (Exception e) {
        // log server-side for debugging
        e.printStackTrace();
        ok = false;
    }

    if (ok) {
        response.sendRedirect("requestForBlood.jsp?msg=done");
    } else {
        response.sendRedirect("requestForBlood.jsp?msg=error");
    }
%>
