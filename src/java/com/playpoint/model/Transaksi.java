package com.playpoint.model;
import java.sql.Date;

public class Transaksi {
    private int id;
    private int idPelanggan;
    private int idItem;
    private String namaPelanggan; // Helper untuk tampilan
    private String namaItem;      // Helper untuk tampilan
    private Date tanggalSewa;
    private int lamaSewa;
    private double totalBiaya;
    private String statusTransaksi;

    // Constructor Kosong
    public Transaksi() {}

    // Getter Setter Lengkap (Generate pakai Alt+Insert kalau mau cepat)
    public int getId() { return id; }
    public void setId(int id) { this.id = id; }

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