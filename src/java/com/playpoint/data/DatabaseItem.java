package com.playpoint.data;

import com.playpoint.interfaces.DataAccess; // Import Interface
import com.playpoint.model.GameItem;
import com.playpoint.util.Koneksi;
import java.sql.*;
import java.util.ArrayList;
import java.util.List;

// POLYMORPHISM 1: Overriding
// Class ini mengimplementasikan Interface DataAccess
public class DatabaseItem implements DataAccess<GameItem> {

    // --- IMPLEMENTASI INTERFACE (OVERRIDING) ---
    // Nama method berubah dari 'getAllItems' menjadi 'getAll' 
    // untuk memenuhi kontrak Interface DataAccess.
    @Override
    public List<GameItem> getAll() {
        List<GameItem> list = new ArrayList<>();
        String query = "SELECT * FROM items ORDER BY id DESC";
        
        try (Connection conn = Koneksi.getConnection();
             PreparedStatement ps = conn.prepareStatement(query);
             ResultSet rs = ps.executeQuery()) {
            
            while (rs.next()) {
                GameItem item = new GameItem();
                item.setId(rs.getInt("id")); // Warisan BaseEntity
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

    // --- CONTOH POLYMORPHISM 2: OVERLOADING ---
    // Perhatikan dua method di bawah ini namanya SAMA persis: 'cariItem'
    // Tapi parameternya BEDA (satu int, satu String).
    
    // Versi 1: Cari berdasarkan ID (Mengembalikan 1 Item)
    // Ini juga dipakai untuk Edit form
    public GameItem cariItem(int id) {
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

    // Versi 2: Cari berdasarkan Nama (Mengembalikan List Item)
    public List<GameItem> cariItem(String nama) {
        List<GameItem> list = new ArrayList<>();
        String query = "SELECT * FROM items WHERE nama_item LIKE ?";
        try (Connection conn = Koneksi.getConnection();
             PreparedStatement ps = conn.prepareStatement(query)) {
            ps.setString(1, "%" + nama + "%");
            ResultSet rs = ps.executeQuery();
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
            e.printStackTrace();
        }
        return list;
    }

    // --- METHOD CRUD LAINNYA ---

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