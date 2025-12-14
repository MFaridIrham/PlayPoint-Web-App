<%@page import="com.playpoint.model.GameItem"%>
<%@page import="com.playpoint.data.DatabaseItem"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%
    String idStr = request.getParameter("id");
    DatabaseItem db = new DatabaseItem();
    GameItem item = db.getItemById(Integer.parseInt(idStr));
%>
<!DOCTYPE html>
<html>
    <head>
        <title>Edit Barang</title>
        <style>
            body { font-family: sans-serif; padding: 20px; background-color: #f4f4f4; }
            form { width: 350px; margin: 50px auto; padding: 20px; background: white; border-radius: 8px; }
            input, select { width: 100%; padding: 10px; margin-bottom: 15px; box-sizing: border-box; }
            button { width: 100%; padding: 10px; background: #e67e22; color: white; border: none; cursor: pointer; }
        </style>
    </head>
    <body>
        <form action="proses_edit_item.jsp" method="post">
            <h2 style="text-align: center;">Edit Barang</h2>
            <input type="hidden" name="id" value="<%= item.getId() %>">

            <label>Nama Barang:</label>
            <input type="text" name="nama_item" value="<%= item.getNamaItem() %>" required>

            <label>Jenis Barang:</label>
            <select name="jenis">
                <!-- Logika: Jika data lama adalah Console, tambahkan atribut 'selected' di opsi Console -->
                <option value="Console" <%= item.getJenis().equals("Console") ? "selected" : "" %>>Console (Mesin)</option>
                <option value="Game" <%= item.getJenis().equals("Game") ? "selected" : "" %>>Game Disk</option>
            </select>

            <label>Harga Sewa (Rp):</label>
            <input type="number" name="harga_sewa" value="<%= (int)item.getHargaSewa() %>" required>

            <button type="submit">Update Barang</button>
            <div style="text-align: center; margin-top: 10px;">
                <a href="data_item.jsp">Batal</a>
            </div>
        </form>
    </body>
</html>