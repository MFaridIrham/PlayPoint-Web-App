package com.playpoint.data;

import com.playpoint.util.Koneksi;
import java.sql.*;

public class DatabaseAdmin {
    
    // Method untuk mengecek login
    public boolean cekLogin(String username, String password) {
        boolean isValid = false;
        String query = "SELECT * FROM admin WHERE username = ? AND password = ?";
        
        try (Connection conn = Koneksi.getConnection();
             PreparedStatement ps = conn.prepareStatement(query)) {
            
            ps.setString(1, username);
            ps.setString(2, password);
            
            ResultSet rs = ps.executeQuery();
            if(rs.next()) {
                isValid = true; // Ketemu! Login sukses
            }
            
        } catch (Exception e) {
            e.printStackTrace();
        }
        return isValid;
    }
}