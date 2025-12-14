<%@page import="com.playpoint.model.Pelanggan"%>
<%@page import="com.playpoint.data.DatabasePelanggan"%>

<%
    // 1. Ambil data yang diketik user di form
    String namaInput = request.getParameter("nama");
    String hpInput = request.getParameter("no_hp");
    String alamatInput = request.getParameter("alamat");

    // 2. Bungkus data ke dalam objek Pelanggan
    Pelanggan p = new Pelanggan();
    p.setNama(namaInput);
    p.setNoHp(hpInput);
    p.setAlamat(alamatInput);

    // 3. Panggil Java Class untuk simpan ke Database
    DatabasePelanggan db = new DatabasePelanggan();
    db.tambahPelanggan(p);

    // 4. Jika selesai, paksa browser pindah ke halaman tabel lagi
    response.sendRedirect("data_pelanggan.jsp");
%>