package com.playpoint.data;

import com.playpoint.interfaces.DataAccess; // Import Interface Abstraksi
import com.playpoint.model.Pelanggan;
import com.playpoint.util.Koneksi;
import java.sql.*;
import java.util.ArrayList;
import java.util.List;

// MENERAPKAN ABSTRAKSI: Class ini berjanji mematuhi kontrak DataAccess
public class DatabasePelanggan implements DataAccess<Pelanggan> {
    
    // Method ini WAJIB bernama 'getAll' karena override dari Interface
    @Override
    public List<Pelanggan> getAll() {
        List<Pelanggan> list = new ArrayList<>();
        String query = "SELECT * FROM pelanggan";
        
        try (Connection conn = Koneksi.getConnection();
             PreparedStatement ps = conn.prepareStatement(query);
             ResultSet rs = ps.executeQuery()) {
            
            while (rs.next()) {
                Pelanggan p = new Pelanggan();
                p.setId(rs.getInt("id"));
                p.setNama(rs.getString("nama"));
                p.setNoHp(rs.getString("no_hp"));
                p.setAlamat(rs.getString("alamat"));
                
                list.add(p);
            }
        } catch (Exception e) {
            System.err.println("Error ambil data: " + e.getMessage());
        }
        return list;
    }

    // --- Method di bawah ini TETAP SAMA (Tidak ada perubahan) ---

    // Method untuk menambah data ke database
    public void tambahPelanggan(Pelanggan p) {
        String query = "INSERT INTO pelanggan (nama, no_hp, alamat) VALUES (?, ?, ?)";
        
        try (Connection conn = Koneksi.getConnection();
             PreparedStatement ps = conn.prepareStatement(query)) {
            
            // Mengisi tanda tanya (?) dengan data dari parameter
            ps.setString(1, p.getNama());
            ps.setString(2, p.getNoHp());
            ps.setString(3, p.getAlamat());
            
            ps.executeUpdate(); // Eksekusi simpan
            
        } catch (Exception e) {
            System.err.println("Gagal Tambah Data: " + e.getMessage());
        }
    }

    // Method untuk menghapus data berdasarkan ID
    public void hapusPelanggan(int id) {
        String query = "DELETE FROM pelanggan WHERE id = ?";
        
        try (Connection conn = Koneksi.getConnection();
             PreparedStatement ps = conn.prepareStatement(query)) {
            
            ps.setInt(1, id);
            ps.executeUpdate();
            
        } catch (Exception e) {
            System.err.println("Gagal Hapus Data: " + e.getMessage());
        }
    }

    // 1. Method untuk mengambil 1 data pelanggan berdasarkan ID (Buat ngisi form edit)
    public Pelanggan getPelangganById(int id) {
        Pelanggan p = null;
        String query = "SELECT * FROM pelanggan WHERE id = ?";
        
        try (Connection conn = Koneksi.getConnection();
             PreparedStatement ps = conn.prepareStatement(query)) {
            
            ps.setInt(1, id);
            ResultSet rs = ps.executeQuery();
            
            if (rs.next()) {
                p = new Pelanggan();
                p.setId(rs.getInt("id"));
                p.setNama(rs.getString("nama"));
                p.setNoHp(rs.getString("no_hp"));
                p.setAlamat(rs.getString("alamat"));
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        return p;
    }

    // 2. Method untuk mengupdate data (Simpan perubahan)
    public void updatePelanggan(Pelanggan p) {
        String query = "UPDATE pelanggan SET nama=?, no_hp=?, alamat=? WHERE id=?";
        
        try (Connection conn = Koneksi.getConnection();
             PreparedStatement ps = conn.prepareStatement(query)) {
            
            ps.setString(1, p.getNama());
            ps.setString(2, p.getNoHp());
            ps.setString(3, p.getAlamat());
            ps.setInt(4, p.getId()); // ID dipakai di WHERE
            
            ps.executeUpdate();
            
        } catch (Exception e) {
            System.err.println("Gagal Update: " + e.getMessage());
        }
    }
}