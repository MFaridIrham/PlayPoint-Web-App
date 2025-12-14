package com.playpoint.util;

import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.SQLException;

public class Koneksi {
    
    // Settingan Database
    private static final String URL = "jdbc:mysql://localhost:3306/db_playpoint";
    private static final String USER = "root";
    private static final String PASS = ""; // Default XAMPP kosong
    
    public static Connection getConnection() {
        Connection conn = null;
        try {
            // 1. Register Driver (Wajib untuk Web App)
            Class.forName("com.mysql.cj.jdbc.Driver");
            
            // 2. Buat Koneksi
            conn = DriverManager.getConnection(URL, USER, PASS);
            // System.out.println("Koneksi Berhasil!"); // (Opsional: untuk debug)
            
        } catch (ClassNotFoundException e) {
            System.err.println("Driver JDBC tidak ditemukan: " + e.getMessage());
        } catch (SQLException e) {
            System.err.println("Gagal Konek Database: " + e.getMessage());
        }
        return conn;
    }
    
    // Main method HANYA untuk ngetes koneksi (Klik Kanan -> Run File)
    public static void main(String[] args) {
        if(getConnection() != null) {
            System.out.println("CEK KONEKSI SUKSES! Siap lanjut coding.");
        }
    }
}