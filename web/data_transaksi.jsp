<%@page import="java.text.SimpleDateFormat"%>
<%@page import="java.text.NumberFormat"%>
<%@page import="java.util.Locale"%>
<%@page import="java.util.List"%>
<%@page import="com.playpoint.model.Transaksi"%>
<%@page import="com.playpoint.data.DatabaseTransaksi"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="id">
<head>
    <meta charset="UTF-8">
    <title>Riwayat Transaksi - PlayPoint</title>
    <!-- Font Keren & Icon -->
    <link href="https://fonts.googleapis.com/css2?family=Poppins:wght@300;400;600&display=swap" rel="stylesheet">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css">
    
    <style>
        /* --- GLOBAL STYLE --- */
        * { margin: 0; padding: 0; box-sizing: border-box; font-family: 'Poppins', sans-serif; }
        body { background-color: #f0f2f5; color: #333; }
        .container { display: flex; min-height: 100vh; }
        
        /* SIDEBAR */
        .sidebar { width: 250px; background: linear-gradient(180deg, #2c3e50, #000000); color: white; padding: 20px; display: flex; flex-direction: column; position: fixed; height: 100%; }
        .brand { font-size: 24px; font-weight: bold; margin-bottom: 40px; text-align: center; letter-spacing: 1px; }
        .brand i { color: #e74c3c; }
        .menu a { display: block; padding: 15px; color: #bdc3c7; text-decoration: none; margin-bottom: 10px; border-radius: 8px; transition: 0.3s; }
        .menu a:hover, .menu a.active { background-color: rgba(255,255,255,0.1); color: white; transform: translateX(5px); }
        .menu i { width: 30px; }

        /* CONTENT */
        .main-content { margin-left: 250px; flex: 1; padding: 30px; }
        
        /* Header */
        .page-header { display: flex; justify-content: space-between; align-items: center; margin-bottom: 30px; }
        .page-header h1 { font-size: 24px; color: #2c3e50; }
        
        .btn-add { background: #27ae60; color: white; padding: 10px 20px; text-decoration: none; border-radius: 50px; box-shadow: 0 4px 10px rgba(39, 174, 96, 0.3); transition: 0.3s; }
        .btn-add:hover { transform: translateY(-2px); box-shadow: 0 6px 15px rgba(39, 174, 96, 0.4); }

        /* TABLE STYLE */
        .table-container { background: white; padding: 25px; border-radius: 15px; box-shadow: 0 5px 15px rgba(0,0,0,0.05); }
        
        table { width: 100%; border-collapse: collapse; margin-top: 10px; }
        th { background-color: #f8f9fa; color: #555; font-weight: 600; padding: 15px; text-align: left; border-bottom: 2px solid #eee; }
        td { padding: 15px; border-bottom: 1px solid #eee; color: #555; vertical-align: middle; }
        tr:hover { background-color: #fcfcfc; }

        /* Badge Status Transaksi */
        .status-badge { padding: 6px 12px; border-radius: 50px; font-size: 11px; font-weight: 600; text-transform: uppercase; letter-spacing: 0.5px; }
        .s-jalan { background: #fff8e1; color: #ff8f00; border: 1px solid #ffecb3; } /* Kuning */
        .s-selesai { background: #e8f5e9; color: #2e7d32; border: 1px solid #c8e6c9; } /* Hijau */

        /* Tombol Selesai */
        .btn-done { background: #2980b9; color: white; padding: 8px 15px; border-radius: 50px; text-decoration: none; font-size: 12px; font-weight: 600; box-shadow: 0 2px 5px rgba(0,0,0,0.1); transition: 0.2s; display: inline-block; }
        .btn-done:hover { background: #1f618d; transform: translateY(-1px); }
        
        .closed-text { color: #bbb; font-size: 12px; font-style: italic; }
    </style>
</head>
<body>
    <div class="container">
        <!-- Sidebar -->
        <div class="sidebar">
            <div class="brand"><i class="fas fa-gamepad"></i> PLAYPOINT</div>
            <div class="menu">
                <a href="index.html"><i class="fas fa-home"></i> Dashboard</a>
                <a href="data_pelanggan.jsp"><i class="fas fa-users"></i> Pelanggan</a>
                <a href="data_item.jsp"><i class="fas fa-box-open"></i> Inventory Barang</a>
                <a href="data_transaksi.jsp" class="active"><i class="fas fa-history"></i> Riwayat Transaksi</a> <!-- Active Menu -->
            </div>
        </div>

        <!-- Konten Utama -->
        <div class="main-content">
            <div class="page-header">
                <h1><i class="fas fa-file-invoice-dollar"></i> Riwayat Transaksi</h1>
                <a href="input_transaksi.jsp" class="btn-add"><i class="fas fa-plus"></i> Transaksi Baru</a>
            </div>

            <div class="table-container">
                <table>
                    <thead>
                        <tr>
                            <th>ID</th>
                            <th>Nama Pelanggan</th>
                            <th>Barang Disewa</th>
                            <th>Tgl Sewa</th>
                            <th>Lama</th>
                            <th>Total Biaya</th>
                            <th>Status</th>
                            <th>Aksi</th>
                        </tr>
                    </thead>
                    <tbody>
                        <%
                            // Init Database & Formatter
                            DatabaseTransaksi db = new DatabaseTransaksi();
                            List<Transaksi> list = db.getAllTransaksi();
                            
                            NumberFormat rp = NumberFormat.getCurrencyInstance(new Locale("id", "ID"));
                            SimpleDateFormat tgl = new SimpleDateFormat("dd MMM yyyy");

                            for(Transaksi t : list) {
                        %>
                        <tr>
                            <td>#<%= t.getId() %></td>
                            <td style="font-weight: 600; color: #2c3e50;"><%= t.getNamaPelanggan() %></td>
                            <td><%= t.getNamaItem() %></td>
                            <td><%= tgl.format(t.getTanggalSewa()) %></td>
                            <td><%= t.getLamaSewa() %> Hari</td>
                            <td style="font-family: monospace; font-size: 14px; font-weight: bold;"><%= rp.format(t.getTotalBiaya()) %></td>
                            <td>
                                <!-- Logika Badge Warna Status -->
                                <span class="status-badge <%= t.getStatusTransaksi().equals("Berjalan") ? "s-jalan" : "s-selesai" %>">
                                    <%= t.getStatusTransaksi() %>
                                </span>
                            </td>
                            <td>
                                <!-- Logika Tombol Selesai -->
                                <% if(t.getStatusTransaksi().equals("Berjalan")) { %>
                                    <a href="proses_pengembalian.jsp?id=<%= t.getId() %>&id_item=<%= t.getIdItem() %>" 
                                       class="btn-done"
                                       onclick="return confirm('Selesaikan transaksi ini? Barang akan kembali Tersedia.')">
                                       <i class="fas fa-check-circle"></i> Selesai
                                    </a>
                                <% } else { %>
                                    <span class="closed-text"><i class="fas fa-lock"></i> Closed</span>
                                <% } %>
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