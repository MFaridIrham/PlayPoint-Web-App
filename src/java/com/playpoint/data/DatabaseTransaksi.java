package com.playpoint.data;

import com.playpoint.model.Transaksi;
import com.playpoint.util.Koneksi;
import java.sql.*;
import java.util.ArrayList;
import java.util.List;

public class DatabaseTransaksi {

    // 1. Ambil Semua Data Transaksi (JOIN Table biar muncul nama)
    public List<Transaksi> getAllTransaksi() {
        List<Transaksi> list = new ArrayList<>();
        String query = "SELECT t.*, p.nama, i.nama_item " +
                       "FROM transaksi t " +
                       "JOIN pelanggan p ON t.id_pelanggan = p.id " +
                       "JOIN items i ON t.id_item = i.id " +
                       "ORDER BY t.id DESC";

        try (Connection conn = Koneksi.getConnection();
             PreparedStatement ps = conn.prepareStatement(query);
             ResultSet rs = ps.executeQuery()) {

            while (rs.next()) {
                Transaksi t = new Transaksi();
                t.setId(rs.getInt("id"));
                t.setNamaPelanggan(rs.getString("nama"));      // Dari tabel Pelanggan
                t.setNamaItem(rs.getString("nama_item"));      // Dari tabel Item
                t.setTanggalSewa(rs.getDate("tanggal_sewa"));
                t.setLamaSewa(rs.getInt("lama_sewa"));
                t.setTotalBiaya(rs.getDouble("total_biaya"));
                t.setStatusTransaksi(rs.getString("status_transaksi"));
                list.add(t);
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        return list;
    }

    // 2. Tambah Transaksi Baru (Input data + Update Item jadi 'Disewa')
    public void tambahTransaksi(Transaksi t) {
        String sqlInsert = "INSERT INTO transaksi (id_pelanggan, id_item, tanggal_sewa, lama_sewa, total_biaya) VALUES (?, ?, ?, ?, ?)";
        String sqlUpdateItem = "UPDATE items SET status = 'Disewa' WHERE id = ?";

        try (Connection conn = Koneksi.getConnection()) {
            // INSERT Transaksi
            PreparedStatement ps1 = conn.prepareStatement(sqlInsert);
            ps1.setInt(1, t.getIdPelanggan());
            ps1.setInt(2, t.getIdItem());
            ps1.setDate(3, t.getTanggalSewa());
            ps1.setInt(4, t.getLamaSewa());
            ps1.setDouble(5, t.getTotalBiaya());
            ps1.executeUpdate();

            // UPDATE Status Barang
            PreparedStatement ps2 = conn.prepareStatement(sqlUpdateItem);
            ps2.setInt(1, t.getIdItem());
            ps2.executeUpdate();

        } catch (Exception e) {
            e.printStackTrace();
        }
        
    }
    // 3. Menyelesaikan Transaksi (Pengembalian Barang)
    public void selesaikanTransaksi(int idTransaksi, int idItem) {
        String sqlTransaksi = "UPDATE transaksi SET status_transaksi = 'Selesai' WHERE id = ?";
        String sqlItem = "UPDATE items SET status = 'Tersedia' WHERE id = ?";
        
        try (Connection conn = Koneksi.getConnection()) {
            // Update Transaksi
            PreparedStatement ps1 = conn.prepareStatement(sqlTransaksi);
            ps1.setInt(1, idTransaksi);
            ps1.executeUpdate();
            
            // Update Barang (Balikin jadi Tersedia)
            PreparedStatement ps2 = conn.prepareStatement(sqlItem);
            ps2.setInt(1, idItem);
            ps2.executeUpdate();
            
        } catch (Exception e) {
            e.printStackTrace();
        }
    }
}