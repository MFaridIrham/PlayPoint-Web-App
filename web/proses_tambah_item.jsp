<%@page import="com.playpoint.model.GameItem"%>
<%@page import="com.playpoint.data.DatabaseItem"%>

<%
    // 1. Tangkap inputan
    String nama = request.getParameter("nama_item");
    String jenis = request.getParameter("jenis");
    String hargaStr = request.getParameter("harga_sewa");

    // 2. Konversi Harga dari String ke Double
    double harga = 0;
    if(hargaStr != null && !hargaStr.isEmpty()) {
        harga = Double.parseDouble(hargaStr);
    }

    // 3. Masukkan ke object GameItem
    GameItem item = new GameItem();
    item.setNamaItem(nama);
    item.setJenis(jenis);
    item.setHargaSewa(harga);
    // Status otomatis 'Tersedia' di DatabaseItem.java, jadi tidak perlu diset disini

    // 4. Simpan ke Database
    DatabaseItem db = new DatabaseItem();
    db.tambahItem(item);

    // 5. Balik ke tabel barang
    response.sendRedirect("data_item.jsp");
%>