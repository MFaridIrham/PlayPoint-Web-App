<%@page import="com.playpoint.data.DatabaseItem"%>
<%
    String idStr = request.getParameter("id");
    if(idStr != null) {
        DatabaseItem db = new DatabaseItem();
        db.hapusItem(Integer.parseInt(idStr));
    }
    response.sendRedirect("data_item.jsp");
%>