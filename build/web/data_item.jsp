<%@page import="java.text.NumberFormat"%>
<%@page import="java.util.Locale"%>
<%@page import="java.util.List"%>
<%@page import="com.playpoint.model.GameItem"%>
<%@page import="com.playpoint.data.DatabaseItem"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="id">
<head>
    <meta charset="UTF-8">
    <title>Inventory Barang - PlayPoint</title>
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
        
        /* Header & Button */
        .page-header { display: flex; justify-content: space-between; align-items: center; margin-bottom: 30px; }
        .page-header h1 { font-size: 24px; color: #2c3e50; }
        
        .btn-add { background: #8e44ad; color: white; padding: 10px 20px; text-decoration: none; border-radius: 50px; box-shadow: 0 4px 10px rgba(142, 68, 173, 0.3); transition: 0.3s; }
        .btn-add:hover { transform: translateY(-2px); box-shadow: 0 6px 15px rgba(142, 68, 173, 0.4); }

        /* TABLE STYLE */
        .table-container { background: white; padding: 25px; border-radius: 15px; box-shadow: 0 5px 15px rgba(0,0,0,0.05); }
        
        table { width: 100%; border-collapse: collapse; margin-top: 10px; }
        th { background-color: #f8f9fa; color: #555; font-weight: 600; padding: 15px; text-align: left; border-bottom: 2px solid #eee; }
        td { padding: 15px; border-bottom: 1px solid #eee; color: #555; vertical-align: middle; }
        tr:hover { background-color: #fcfcfc; }
        
        /* Custom Badges untuk Item */
        .badge { padding: 6px 12px; border-radius: 50px; font-size: 11px; font-weight: 600; letter-spacing: 0.5px; text-transform: uppercase; }
        .b-console { background: #e3f2fd; color: #1976d2; border: 1px solid #bbdefb; } /* Biru */
        .b-game { background: #f3e5f5; color: #7b1fa2; border: 1px solid #e1bee7; } /* Ungu */
        
        /* Status Dot Indicator */
        .status-wrapper { display: flex; align-items: center; }
        .status-dot { height: 8px; width: 8px; border-radius: 50%; display: inline-block; margin-right: 8px; }
        .ready { background-color: #4caf50; box-shadow: 0 0 5px #4caf50; } /* Hijau Glowing */
        .rented { background-color: #f44336; } /* Merah */
        
        /* Action Buttons */
        .btn-action { text-decoration: none; padding: 6px 10px; border-radius: 6px; font-size: 14px; margin-right: 5px; transition: 0.2s; display: inline-block; }
        .btn-edit { background: #fff3e0; color: #ff9800; }
        .btn-delete { background: #ffebee; color: #e53935; }
        .btn-edit:hover { background: #ff9800; color: white; }
        .btn-delete:hover { background: #e53935; color: white; }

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
                <a href="data_item.jsp" class="active"><i class="fas fa-box-open"></i> Inventory Barang</a> <!-- Menu Active -->
                <a href="data_transaksi.jsp"><i class="fas fa-history"></i> Riwayat Transaksi</a>
            </div>
        </div>

        <!-- Konten Utama -->
        <div class="main-content">
            <div class="page-header">
                <h1><i class="fas fa-box"></i> Inventory Barang</h1>
                <a href="input_item.jsp" class="btn-add"><i class="fas fa-plus"></i> Tambah Barang</a>
            </div>

            <div class="table-container">
                <table>
                    <thead>
                        <tr>
                            <th>ID</th>
                            <th>Jenis</th>
                            <th>Nama Barang</th>
                            <th>Harga Sewa / Hari</th>
                            <th>Status Ketersediaan</th>
                            <th width="120">Aksi</th>
                        </tr>
                    </thead>
                    <tbody>
                        <%
                            // Init Database & Formatter
                            DatabaseItem db = new DatabaseItem();
                            List<GameItem> list = db.getAllItems();
                            NumberFormat rp = NumberFormat.getCurrencyInstance(new Locale("id", "ID"));

                            for(GameItem item : list) {
                        %>
                        <tr>
                            <td>#<%= item.getId() %></td>
                            <td>
                                <!-- Logika Badge Warna-warni -->
                                <span class="badge <%= item.getJenis().equals("Console") ? "b-console" : "b-game" %>">
                                    <%= item.getJenis() %>
                                </span>
                            </td>
                            <td style="font-weight: 600; color: #333;"><%= item.getNamaItem() %></td>
                            <td style="font-family: monospace; font-size: 14px;"><%= rp.format(item.getHargaSewa()) %></td>
                            <td>
                                <!-- Logika Status Dot -->
                                <div class="status-wrapper">
                                    <span class="status-dot <%= item.getStatus().equals("Tersedia") ? "ready" : "rented" %>"></span>
                                    <span style="font-weight: 500; font-size: 13px; color: <%= item.getStatus().equals("Tersedia") ? "#2e7d32" : "#c62828" %>">
                                        <%= item.getStatus() %>
                                    </span>
                                </div>
                            </td>
                            <td>
                                <!-- Tombol Aksi dengan Ikon -->
                                <a href="edit_item.jsp?id=<%= item.getId() %>" class="btn-action btn-edit" title="Edit Barang">
                                    <i class="fas fa-edit"></i>
                                </a>
                                <a href="proses_hapus_item.jsp?id=<%= item.getId() %>" onclick="return confirm('Hapus barang ini?')" class="btn-action btn-delete" title="Hapus Barang">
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