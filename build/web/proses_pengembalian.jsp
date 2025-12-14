<%@page import="com.playpoint.data.DatabaseTransaksi"%>
<%
    // 1. Tangkap ID Transaksi dan ID Item dari URL
    String idTransStr = request.getParameter("id");
    String idItemStr = request.getParameter("id_item");
    
    if(idTransStr != null && idItemStr != null) {
        int idTransaksi = Integer.parseInt(idTransStr);
        int idItem = Integer.parseInt(idItemStr);
        
        // 2. Panggil Database untuk update status
        DatabaseTransaksi db = new DatabaseTransaksi();
        db.selesaikanTransaksi(idTransaksi, idItem);
    }

    // 3. Balik ke tabel riwayat
    response.sendRedirect("data_transaksi.jsp");
%>