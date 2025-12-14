<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="id">
<head>
    <meta charset="UTF-8">
    <title>Input Barang - PlayPoint</title>
    <!-- Font Poppins & Icon FontAwesome -->
    <link href="https://fonts.googleapis.com/css2?family=Poppins:wght@300;400;600&display=swap" rel="stylesheet">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css">
    
    <style>
        /* --- GLOBAL STYLE (Sama dengan Dashboard) --- */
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
        
        /* FORM CARD STYLE */
        .form-card {
            background: white;
            width: 100%;
            max-width: 500px; /* Lebar maksimal form */
            padding: 40px;
            border-radius: 15px;
            box-shadow: 0 10px 25px rgba(0,0,0,0.05); /* Bayangan halus */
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

        /* Buttons */
        .btn-submit {
            width: 100%;
            padding: 12px;
            background: linear-gradient(90deg, #2980b9, #3498db);
            color: white;
            border: none;
            border-radius: 8px;
            font-size: 16px;
            font-weight: 600;
            cursor: pointer;
            transition: 0.3s;
            margin-top: 10px;
        }
        .btn-submit:hover { transform: translateY(-2px); box-shadow: 0 5px 15px rgba(41, 128, 185, 0.3); }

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
        <!-- Sidebar (Tetap ada biar user ga bingung) -->
        <div class="sidebar">
            <div class="brand"><i class="fas fa-gamepad"></i> PLAYPOINT</div>
            <div class="menu">
                <a href="index.html"><i class="fas fa-home"></i> Dashboard</a>
                <a href="data_pelanggan.jsp"><i class="fas fa-users"></i> Pelanggan</a>
                <a href="data_item.jsp" class="active"><i class="fas fa-box-open"></i> Inventory Barang</a> <!-- Active -->
                <a href="data_transaksi.jsp"><i class="fas fa-history"></i> Riwayat Transaksi</a>
            </div>
        </div>

        <!-- Konten Utama (Form di Tengah) -->
        <div class="main-content">
            
            <div class="form-card">
                <div class="form-header">
                    <h2><i class="fas fa-plus-circle"></i> Tambah Barang</h2>
                    <p>Masukkan data konsol atau game baru.</p>
                </div>

                <form action="proses_tambah_item.jsp" method="post">
                    
                    <!-- Input Nama -->
                    <div class="form-group">
                        <label class="form-label"><i class="fas fa-tag"></i> Nama Barang</label>
                        <input type="text" name="nama_item" class="form-control" required placeholder="Contoh: PlayStation 5 Disc Edition">
                    </div>

                    <!-- Input Jenis -->
                    <div class="form-group">
                        <label class="form-label"><i class="fas fa-layer-group"></i> Jenis Barang</label>
                        <select name="jenis" class="form-control">
                            <option value="Console">Console (Mesin Game)</option>
                            <option value="Game">Game Disk (Kaset BD/DVD)</option>
                        </select>
                    </div>

                    <!-- Input Harga -->
                    <div class="form-group">
                        <label class="form-label"><i class="fas fa-money-bill-wave"></i> Harga Sewa per Hari (Rp)</label>
                        <input type="number" name="harga_sewa" class="form-control" required placeholder="Contoh: 150000" min="0">
                    </div>

                    <button type="submit" class="btn-submit">Simpan Barang</button>
                    <a href="data_item.jsp" class="btn-cancel">Batal / Kembali</a>
                </form>
            </div>

        </div>
    </div>
</body>
</html>