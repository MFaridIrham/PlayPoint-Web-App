<%@page import="com.playpoint.model.GameItem"%>
<%@page import="com.playpoint.data.DatabaseItem"%>
<%
    int id = Integer.parseInt(request.getParameter("id"));
    String nama = request.getParameter("nama_item");
    String jenis = request.getParameter("jenis");
    double harga = Double.parseDouble(request.getParameter("harga_sewa"));

    GameItem item = new GameItem();
    item.setId(id);
    item.setNamaItem(nama);
    item.setJenis(jenis);
    item.setHargaSewa(harga);

    DatabaseItem db = new DatabaseItem();
    db.updateItem(item);

    response.sendRedirect("data_item.jsp");
%>