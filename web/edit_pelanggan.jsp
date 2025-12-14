<%@page import="com.playpoint.model.Pelanggan"%>
<%@page import="com.playpoint.data.DatabasePelanggan"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>

<%
    // Ambil ID dari link, lalu cari datanya di DB
    String idStr = request.getParameter("id");
    DatabasePelanggan db = new DatabasePelanggan();
    Pelanggan p = db.getPelangganById(Integer.parseInt(idStr));
%>

<!DOCTYPE html>
<html>
    <head>
        <title>Edit Pelanggan</title>
        <style>
            body { font-family: sans-serif; padding: 20px; }
            form { width: 300px; margin: auto; padding: 20px; border: 1px solid #ccc; border-radius: 5px; }
            input, textarea { width: 100%; margin-bottom: 10px; padding: 5px; }
            button { width: 100%; padding: 10px; background: #FFA500; color: white; border: none; cursor: pointer; }
        </style>
    </head>
    <body>
        <h2 style="text-align: center;">Edit Data Pelanggan</h2>
        
        <form action="proses_edit.jsp" method="post">
            <!-- PENTING: ID disembunyikan (Hidden) agar sistem tahu siapa yang diedit -->
            <input type="hidden" name="id" value="<%= p.getId() %>">
            
            <label>Nama Lengkap:</label>
            <input type="text" name="nama" value="<%= p.getNama() %>" required>
            
            <label>No. Handphone:</label>
            <input type="text" name="no_hp" value="<%= p.getNoHp() %>" required>
            
            <label>Alamat:</label>
            <textarea name="alamat" required><%= p.getAlamat() %></textarea>
            
            <button type="submit">Simpan Perubahan</button>
            <div style="text-align: center; margin-top: 10px;">
                <a href="data_pelanggan.jsp">Batal</a>
            </div>
        </form>
    </body>
</html>