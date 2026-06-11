<%@page import="java.util.List"%>
<%@page import="com.playpoint.model.Pelanggan"%>
<%@page import="com.playpoint.data.DatabasePelanggan"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="id">
<head>
    <meta charset="UTF-8">
    <title>Data Pelanggan - PlayPoint</title>
    <!-- Font Keren & Icon -->
    <link href="https://fonts.googleapis.com/css2?family=Poppins:wght@300;400;600&display=swap" rel="stylesheet">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css">
    
    <style>
        /* --- GLOBAL STYLE (Agar sama dengan Dashboard) --- */
        * { margin: 0; padding: 0; box-sizing: border-box; font-family: 'Poppins', sans-serif; }
        body { background-color: #f0f2f5; color: #333; }
        .container { display: flex; min-height: 100vh; }
        /* --- Style Khusus Halaman Data Pelanggan --- */
        /* SIDEBAR (Menu Kiri) */
        .sidebar { width: 250px; background: linear-gradient(180deg, #2c3e50, #000000); color: white; padding: 20px; display: flex; flex-direction: column; position: fixed; height: 100%; }
        .brand { font-size: 24px; font-weight: bold; margin-bottom: 40px; text-align: center; letter-spacing: 1px; }
        .brand i { color: #e74c3c; }
        .menu a { display: block; padding: 15px; color: #bdc3c7; text-decoration: none; margin-bottom: 10px; border-radius: 8px; transition: 0.3s; }
        .menu a:hover, .menu a.active { background-color: rgba(255,255,255,0.1); color: white; transform: translateX(5px); }
        .menu i { width: 30px; }

        /* CONTENT (Isi Kanan) */
        .main-content { margin-left: 250px; flex: 1; padding: 30px; } 
        
        /* Judul & Tombol Tambah */
        .page-header { display: flex; justify-content: space-between; align-items: center; margin-bottom: 30px; }
        .page-header h1 { font-size: 24px; color: #2c3e50; }
        
        .btn-add { background: #2980b9; color: white; padding: 10px 20px; text-decoration: none; border-radius: 50px; box-shadow: 0 4px 10px rgba(41, 128, 185, 0.3); transition: 0.3s; }
        .btn-add:hover { transform: translateY(-2px); box-shadow: 0 6px 15px rgba(41, 128, 185, 0.4); }

        /* TABEL STYLE */
        .table-container { background: white; padding: 25px; border-radius: 15px; box-shadow: 0 5px 15px rgba(0,0,0,0.05); }
        
        table { width: 100%; border-collapse: collapse; margin-top: 10px; }
        th { background-color: #f8f9fa; color: #555; font-weight: 600; padding: 15px; text-align: left; border-bottom: 2px solid #eee; }
        td { padding: 15px; border-bottom: 1px solid #eee; color: #555; }
        tr:hover { background-color: #fcfcfc; }
        
        /* Tombol Aksi Kecil (Edit & Hapus) */
        .btn-action { text-decoration: none; padding: 5px 10px; border-radius: 5px; font-size: 12px; font-weight: 600; margin-right: 5px; }
        .btn-edit { background: #fff3e0; color: #ff9800; }
        .btn-delete { background: #ffebee; color: #e53935; }
        .btn-edit:hover { background: #ff9800; color: white; }
        .btn-delete:hover { background: #e53935; color: white; }

    </style>
</head>
<body>
    <div class="container">
        <!-- Sidebar Menu -->
        <div class="sidebar">
            <div class="brand"><i class="fas fa-gamepad"></i> PLAYPOINT</div>
            <div class="menu">
                <a href="index.html"><i class="fas fa-home"></i> Dashboard</a>
                <a href="data_pelanggan.jsp" class="active"><i class="fas fa-users"></i> Pelanggan</a> <!-- Menu ini nyala (active) -->
                <a href="data_item.jsp"><i class="fas fa-box-open"></i> Inventory Barang</a>
                <a href="data_transaksi.jsp"><i class="fas fa-history"></i> Riwayat Transaksi</a>
            </div>
        </div>

        <!-- Konten Utama -->
        <div class="main-content">
            <!-- Header Halaman -->
            <div class="page-header">
                <h1><i class="fas fa-users"></i> Data Pelanggan</h1>
                <a href="input_pelanggan.jsp" class="btn-add"><i class="fas fa-plus"></i> Tambah Pelanggan</a>
            </div>

            <!-- Tabel Data -->
            <div class="table-container">
                <table>
                    <thead>
                        <tr>
                            <th>ID</th>
                            <th>Nama Lengkap</th>
                            <th>No. Handphone</th>
                            <th>Alamat</th>
                            <th width="150">Aksi</th>
                        </tr>
                    </thead>
                    <tbody>
                        <% 
                            // Logika Java Mengambil Data
                            DatabasePelanggan db = new DatabasePelanggan();
                            List<Pelanggan> list = db.getAll();
                            for(Pelanggan p : list) {
                        %>
                        <tr>
                            <td>#<%= p.getId() %></td>
                            <td style="font-weight: 600; color: #2c3e50;"><%= p.getNama() %></td>
                            <td><%= p.getNoHp() %></td>
                            <td><%= p.getAlamat() %></td>
                            <td>
                                <!-- Tombol Edit (Ikon Pensil) -->
                                <a href="edit_pelanggan.jsp?id=<%= p.getId() %>" class="btn-action btn-edit" title="Edit Data">
                                    <i class="fas fa-edit"></i>
                                </a>
                                <!-- Tombol Hapus (Ikon Sampah) -->
                                <a href="proses_hapus.jsp?id=<%= p.getId() %>" onclick="return confirm('Hapus pelanggan <%= p.getNama() %>?')" class="btn-action btn-delete" title="Hapus Data">
                                    <i class="fas fa-trash"></i>
                                </a>
                            </td>
                        </tr>
                        <% } %>
                    </tbody>
                </table>
            </div>
        </div>
    </div>
</body>
</html>