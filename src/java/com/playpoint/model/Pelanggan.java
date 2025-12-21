package com.playpoint.model;

// Menambahkan 'extends BaseEntity' = Menerapkan Inheritance
public class Pelanggan extends BaseEntity {
    // atribut 'id' SUDAH DIHAPUS karena sudah dapet warisan dari BaseEntity
    private String nama;
    private String noHp;
    private String alamat;

    // Constructor Kosong
    public Pelanggan() {}

    // Constructor Isi
    public Pelanggan(int id, String nama, String noHp, String alamat) {
        this.id = id; // 'this.id' tetap bisa dipakai karena diwariskan dari BaseEntity
        this.nama = nama;
        this.noHp = noHp;
        this.alamat = alamat;
    }

    // Getter dan Setter (getId dan setId tidak perlu ditulis lagi)

    public String getNama() { return nama; }
    public void setNama(String nama) { this.nama = nama; }

    public String getNoHp() { return noHp; }
    public void setNoHp(String noHp) { this.noHp = noHp; }

    public String getAlamat() { return alamat; }
    public void setAlamat(String alamat) { this.alamat = alamat; }
}