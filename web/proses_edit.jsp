<%@page import="com.playpoint.model.Pelanggan"%>
<%@page import="com.playpoint.data.DatabasePelanggan"%>

<%
    // 1. Tangkap semua data dari form edit
    int id = Integer.parseInt(request.getParameter("id"));
    String nama = request.getParameter("nama");
    String hp = request.getParameter("no_hp");
    String alamat = request.getParameter("alamat");

    // 2. Masukkan ke objek Pelanggan
    Pelanggan p = new Pelanggan();
    p.setId(id);
    p.setNama(nama);
    p.setNoHp(hp);
    p.setAlamat(alamat);

    // 3. Update ke Database
    DatabasePelanggan db = new DatabasePelanggan();
    db.updatePelanggan(p);

    // 4. Balik ke tabel
    response.sendRedirect("data_pelanggan.jsp");
%>