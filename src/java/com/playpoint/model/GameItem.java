package com.playpoint.model;

// Menambahkan 'extends BaseEntity' = Menerapkan Inheritance
public class GameItem extends BaseEntity {
    // atribut 'id' SUDAH DIHAPUS karena sudah dapet warisan dari BaseEntity
    private String namaItem;
    private String jenis;      
    private double hargaSewa;  
    private String status;     

    public GameItem() {}

    // Getter dan Setter untuk atribut spesifik saja
    // (getId dan setId tidak perlu ditulis lagi)

    public String getNamaItem() { return namaItem; }
    public void setNamaItem(String namaItem) { this.namaItem = namaItem; }

    public String getJenis() { return jenis; }
    public void setJenis(String jenis) { this.jenis = jenis; }

    public double getHargaSewa() { return hargaSewa; }
    public void setHargaSewa(double hargaSewa) { this.hargaSewa = hargaSewa; }

    public String getStatus() { return status; }
    public void setStatus(String status) { this.status = status; }
}