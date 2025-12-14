package com.playpoint.model;

public class GameItem {
    private int id;
    private String namaItem;
    private String jenis;      // Isinya 'Console' atau 'Game'
    private double hargaSewa;  // Harga per hari
    private String status;     // 'Tersedia' atau 'Disewa'

    public GameItem() {}

    // Getter dan Setter
    public int getId() { return id; }
    public void setId(int id) { this.id = id; }

    public String getNamaItem() { return namaItem; }
    public void setNamaItem(String namaItem) { this.namaItem = namaItem; }

    public String getJenis() { return jenis; }
    public void setJenis(String jenis) { this.jenis = jenis; }

    public double getHargaSewa() { return hargaSewa; }
    public void setHargaSewa(double hargaSewa) { this.hargaSewa = hargaSewa; }

    public String getStatus() { return status; }
    public void setStatus(String status) { this.status = status; }
}