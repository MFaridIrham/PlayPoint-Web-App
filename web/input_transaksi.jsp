<%@page import="java.util.List"%>
<%@page import="com.playpoint.model.*"%>
<%@page import="com.playpoint.data.*"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="id">
<head>
    <meta charset="UTF-8">
    <title>Transaksi Baru - PlayPoint</title>
    <!-- Font Poppins & Icon FontAwesome -->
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
        .main-content { margin-left: 250px; flex: 1; padding: 40px; display: flex; justify-content: center; align-items: flex-start; }
        
        /* FORM CARD */
        .form-card {
            background: white;
            width: 100%;
            max-width: 550px;
            padding: 40px;
            border-radius: 15px;
            box-shadow: 0 10px 25px rgba(0,0,0,0.05);
            margin-top: 20px;
        }

        .form-header { text-align: center; margin-bottom: 30px; }
        .form-header h2 { color: #2c3e50; font-weight: 600; }
        .form-header p { color: #888; font-size: 14px; margin-top: 5px; }

        /* Input Styles */
        .form-group { margin-bottom: 20px; }
        .form-label { display: block; margin-bottom: 8px; font-weight: 500; color: #555; }
        .form-label i { margin-right: 5px; color: #2980b9; }

        .form-control {
            width: 100%;
            padding: 12px 15px;
            border: 1px solid #e0e0e0;
            border-radius: 8px;
            font-size: 14px;
            transition: 0.3s;
            background-color: #fafafa;
        }
        .form-control:focus {
            border-color: #2980b9;
            background-color: #fff;
            outline: none;
            box-shadow: 0 0 0 3px rgba(41, 128, 185, 0.1);
        }

        /* Readonly Input Style */
        .form-control[readonly] {
            background-color: #e9ecef;
            color: #495057;
            font-weight: bold;
            border-color: #ced4da;
        }

        /* Buttons */
        .btn-submit {
            width: 100%;
            padding: 12px;
            background: linear-gradient(90deg, #27ae60, #2ecc71); /* Hijau untuk Transaksi */
            color: white;
            border: none;
            border-radius: 8px;
            font-size: 16px;
            font-weight: 600;
            cursor: pointer;
            transition: 0.3s;
            margin-top: 10px;
        }
        .btn-submit:hover { transform: translateY(-2px); box-shadow: 0 5px 15px rgba(39, 174, 96, 0.3); }

        .btn-cancel {
            display: block;
            text-align: center;
            margin-top: 15px;
            color: #777;
            text-decoration: none;
            font-size: 14px;
            font-weight: 500;
        }
        .btn-cancel:hover { color: #333; }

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
                <a href="data_transaksi.jsp" class="active"><i class="fas fa-history"></i> Riwayat Transaksi</a> <!-- Active -->
            </div>
        </div>

        <!-- Konten Utama -->
        <div class="main-content">
            
            <div class="form-card">
                <div class="form-header">
                    <h2><i class="fas fa-cart-plus"></i> Transaksi Baru</h2>
                    <p>Silakan pilih pelanggan dan barang yang akan disewa.</p>
                </div>

                <form action="proses_transaksi.jsp" method="post">
                    
                    <!-- 1. Pilih Pelanggan -->
                    <div class="form-group">
                        <label class="form-label"><i class="fas fa-user"></i> Pilih Pelanggan</label>
                        <select name="id_pelanggan" class="form-control" required>
                            <option value="">-- Cari Nama Pelanggan --</option>
                            <%
                                DatabasePelanggan dbPel = new DatabasePelanggan();
                                for(Pelanggan p : dbPel.getAllPelanggan()) {
                            %>
                            <option value="<%= p.getId() %>"><%= p.getNama() %></option>
                            <% } %>
                        </select>
                    </div>

                    <!-- 2. Pilih Barang -->
                    <div class="form-group">
                        <label class="form-label"><i class="fas fa-gamepad"></i> Pilih Barang (Tersedia)</label>
                        <select name="id_item" id="itemSelect" class="form-control" onchange="hitungTotal()" required>
                            <option value="" data-harga="0">-- Pilih Barang --</option>
                            <%
                                DatabaseItem dbItem = new DatabaseItem();
                                for(GameItem item : dbItem.getAllItems()) {
                                    // Filter: Cuma tampilkan yang Tersedia
                                    if(item.getStatus().equals("Tersedia")) {
                            %>
                            <option value="<%= item.getId() %>" data-harga="<%= item.getHargaSewa() %>">
                                <%= item.getNamaItem() %> - Rp <%= (int)item.getHargaSewa() %>/hari
                            </option>
                            <%      } 
                                } 
                            %>
                        </select>
                    </div>

                    <!-- 3. Lama Sewa -->
                    <div class="form-group">
                        <label class="form-label"><i class="fas fa-clock"></i> Lama Sewa (Hari)</label>
                        <input type="number" name="lama_sewa" id="lamaSewa" class="form-control" min="1" value="1" oninput="hitungTotal()" required>
                    </div>

                    <!-- 4. Total Biaya -->
                    <div class="form-group">
                        <label class="form-label"><i class="fas fa-coins"></i> Estimasi Total Biaya</label>
                        <!-- Tampil Cantik (Readonly) -->
                        <input type="text" id="totalTampil" class="form-control" readonly placeholder="Rp 0">
                        <!-- Data Asli yg dikirim (Hidden) -->
                        <input type="hidden" name="total_biaya" id="totalBiayaHidden"> 
                    </div>

                    <button type="submit" class="btn-submit">Proses Penyewaan</button>
                    <a href="data_transaksi.jsp" class="btn-cancel">Batal / Kembali</a>
                </form>
            </div>

        </div>
    </div>

    <!-- Script Javascript: Hitung Harga Realtime & Format Rupiah -->
    <script>
        function hitungTotal() {
            var select = document.getElementById("itemSelect");
            var hargaPerHari = select.options[select.selectedIndex].getAttribute("data-harga");
            var lama = document.getElementById("lamaSewa").value;
            
            // Default ke 0 jika data tidak valid
            if(!hargaPerHari) hargaPerHari = 0;
            if(!lama || lama < 1) lama = 0;

            var total = hargaPerHari * lama;
            
            // 1. Simpan nilai asli ke Input Hidden (untuk dikirim ke Java)
            document.getElementById("totalBiayaHidden").value = total;

            // 2. Tampilkan nilai Cantik ke User (Format Rupiah)
            var formatRupiah = new Intl.NumberFormat('id-ID', {
                style: 'currency',
                currency: 'IDR',
                minimumFractionDigits: 0
            }).format(total);

            document.getElementById("totalTampil").value = formatRupiah;
        }
        
        // Jalankan sekali saat halaman loading
        hitungTotal();
    </script>
</body>
</html>