package com.playpoint.data;

import com.playpoint.model.GameItem;
import com.playpoint.util.Koneksi;
import java.sql.*;
import java.util.ArrayList;
import java.util.List;

public class DatabaseItem {

    // 1. Ambil Semua Item
    public List<GameItem> getAllItems() {
        List<GameItem> list = new ArrayList<>();
        String query = "SELECT * FROM items ORDER BY id DESC"; // Yang terbaru paling atas
        
        try (Connection conn = Koneksi.getConnection();
             PreparedStatement ps = conn.prepareStatement(query);
             ResultSet rs = ps.executeQuery()) {
            
            while (rs.next()) {
                GameItem item = new GameItem();
                item.setId(rs.getInt("id"));
                item.setNamaItem(rs.getString("nama_item"));
                item.setJenis(rs.getString("jenis"));
                item.setHargaSewa(rs.getDouble("harga_sewa"));
                item.setStatus(rs.getString("status"));
                list.add(item);
            }
        } catch (Exception e) {
            System.err.println("Error Get Items: " + e.getMessage());
        }
        return list;
    }

    // 2. Tambah Item Baru
    public void tambahItem(GameItem item) {
        String query = "INSERT INTO items (nama_item, jenis, harga_sewa, status) VALUES (?, ?, ?, 'Tersedia')";
        
        try (Connection conn = Koneksi.getConnection();
             PreparedStatement ps = conn.prepareStatement(query)) {
            
            ps.setString(1, item.getNamaItem());
            ps.setString(2, item.getJenis());
            ps.setDouble(3, item.getHargaSewa());
            
            ps.executeUpdate();
        } catch (Exception e) {
            System.err.println("Error Tambah Item: " + e.getMessage());
        }
    }
    // 3. Hapus Item
    public void hapusItem(int id) {
        String query = "DELETE FROM items WHERE id = ?";
        try (Connection conn = Koneksi.getConnection();
             PreparedStatement ps = conn.prepareStatement(query)) {
            ps.setInt(1, id);
            ps.executeUpdate();
        } catch (Exception e) {
            e.printStackTrace();
        }
    }

    // 4. Ambil 1 Item (Buat Edit)
    public GameItem getItemById(int id) {
        GameItem item = null;
        String query = "SELECT * FROM items WHERE id = ?";
        try (Connection conn = Koneksi.getConnection();
             PreparedStatement ps = conn.prepareStatement(query)) {
            ps.setInt(1, id);
            ResultSet rs = ps.executeQuery();
            if (rs.next()) {
                item = new GameItem();
                item.setId(rs.getInt("id"));
                item.setNamaItem(rs.getString("nama_item"));
                item.setJenis(rs.getString("jenis"));
                item.setHargaSewa(rs.getDouble("harga_sewa"));
                item.setStatus(rs.getString("status"));
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        return item;
    }

    // 5. Update Item
    public void updateItem(GameItem item) {
        String query = "UPDATE items SET nama_item=?, jenis=?, harga_sewa=? WHERE id=?";
        try (Connection conn = Koneksi.getConnection();
             PreparedStatement ps = conn.prepareStatement(query)) {
            ps.setString(1, item.getNamaItem());
            ps.setString(2, item.getJenis());
            ps.setDouble(3, item.getHargaSewa());
            ps.setInt(4, item.getId());
            ps.executeUpdate();
        } catch (Exception e) {
            e.printStackTrace();
        }
    }
}