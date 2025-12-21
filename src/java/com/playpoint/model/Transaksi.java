package com.playpoint.model;
import java.sql.Date;

// Menambahkan 'extends BaseEntity' = Menerapkan Inheritance
public class Transaksi extends BaseEntity {
    // atribut 'id' SUDAH DIHAPUS karena sudah dapet warisan dari BaseEntity
    private int idPelanggan;
    private int idItem;
    private String namaPelanggan; 
    private String namaItem;      
    private Date tanggalSewa;
    private int lamaSewa;
    private double totalBiaya;
    private String statusTransaksi;

    // Constructor Kosong
    public Transaksi() {}

    // Getter Setter Lengkap (getId dan setId tidak perlu ditulis lagi)

    public int getIdPelanggan() { return idPelanggan; }
    public void setIdPelanggan(int idPelanggan) { this.idPelanggan = idPelanggan; }

    public int getIdItem() { return idItem; }
    public void setIdItem(int idItem) { this.idItem = idItem; }

    public String getNamaPelanggan() { return namaPelanggan; }
    public void setNamaPelanggan(String namaPelanggan) { this.namaPelanggan = namaPelanggan; }

    public String getNamaItem() { return namaItem; }
    public void setNamaItem(String namaItem) { this.namaItem = namaItem; }

    public Date getTanggalSewa() { return tanggalSewa; }
    public void setTanggalSewa(Date tanggalSewa) { this.tanggalSewa = tanggalSewa; }

    public int getLamaSewa() { return lamaSewa; }
    public void setLamaSewa(int lamaSewa) { this.lamaSewa = lamaSewa; }

    public double getTotalBiaya() { return totalBiaya; }
    public void setTotalBiaya(double totalBiaya) { this.totalBiaya = totalBiaya; }

    public String getStatusTransaksi() { return statusTransaksi; }
    public void setStatusTransaksi(String statusTransaksi) { this.statusTransaksi = statusTransaksi; }
}