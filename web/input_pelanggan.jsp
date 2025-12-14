<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <title>Tambah Pelanggan Baru</title>
        <style>
            body { font-family: sans-serif; padding: 20px; }
            form { width: 300px; margin: auto; padding: 20px; border: 1px solid #ccc; border-radius: 5px; }
            input, textarea { width: 100%; margin-bottom: 10px; padding: 5px; box-sizing: border-box; }
            button { width: 100%; padding: 10px; background: #4CAF50; color: white; border: none; cursor: pointer; }
            button:hover { background: #45a049; }
            .btn-kembali { display: block; text-align: center; margin-top: 10px; text-decoration: none; color: #333; }
        </style>
    </head>
    <body>
        <h2 style="text-align: center;">Tambah Pelanggan</h2>
        
        <!-- Form mengirim data ke file proses_tambah.jsp -->
        <form action="proses_tambah.jsp" method="post">
            
            <label>Nama Lengkap:</label>
            <input type="text" name="nama" required placeholder="Contoh: Budi Santoso">
            
            <label>No. Handphone:</label>
            <input type="text" name="no_hp" required placeholder="Contoh: 0812345678">
            
            <label>Alamat:</label>
            <textarea name="alamat" required placeholder="Alamat lengkap..."></textarea>
            
            <button type="submit">Simpan Data</button>
            <a href="data_pelanggan.jsp" class="btn-kembali">Batal / Kembali</a>
        </form>
    </body>
</html>