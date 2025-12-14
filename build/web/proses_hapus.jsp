<%@page import="com.playpoint.data.DatabasePelanggan"%>

<%
    // 1. Tangkap ID dari URL (contoh: proses_hapus.jsp?id=5)
    String idString = request.getParameter("id");
    
    if(idString != null) {
        int id = Integer.parseInt(idString);
        
        // 2. Panggil Database untuk menghapus
        DatabasePelanggan db = new DatabasePelanggan();
        db.hapusPelanggan(id);
    }

    // 3. Balik ke tabel
    response.sendRedirect("data_pelanggan.jsp");
%>