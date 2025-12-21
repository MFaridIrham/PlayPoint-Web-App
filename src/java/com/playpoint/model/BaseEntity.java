package com.playpoint.model;

// INI ADALAH PARENT CLASS (Induk)
// Class ini menyimpan atribut 'id' yang dimiliki oleh semua anak-anaknya.
public class BaseEntity {
    protected int id; // 'protected' agar bisa diakses langsung oleh class turunan

    public int getId() {
        return id;
    }

    public void setId(int id) {
        this.id = id;
    }
}