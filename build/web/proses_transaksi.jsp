<%@page import="java.sql.Date"%>
<%@page import="com.playpoint.model.Transaksi"%>
<%@page import="com.playpoint.data.DatabaseTransaksi"%>
<%
    // 1. Tangkap Data
    int idPel = Integer.parseInt(request.getParameter("id_pelanggan"));
    int idItem = Integer.parseInt(request.getParameter("id_item"));
    int lama = Integer.parseInt(request.getParameter("lama_sewa"));
    double total = Double.parseDouble(request.getParameter("total_biaya"));
    
    // Ambil tanggal hari ini otomatis
    long millis = System.currentTimeMillis();
    Date tanggalSewa = new Date(millis);

    // 2. Bungkus ke Objek
    Transaksi t = new Transaksi();
    t.setIdPelanggan(idPel);
    t.setIdItem(idItem);
    t.setLamaSewa(lama);
    t.setTotalBiaya(total);
    t.setTanggalSewa(tanggalSewa);

    // 3. Simpan
    DatabaseTransaksi db = new DatabaseTransaksi();
    db.tambahTransaksi(t);

    // 4. Redirect ke halaman riwayat (nanti kita buat)
    response.sendRedirect("data_transaksi.jsp");
%>