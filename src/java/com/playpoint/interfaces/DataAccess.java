package com.playpoint.interfaces;

import java.util.List;

// INI PENERAPAN ABSTRAKSI
// Interface ini hanya berisi 'janji' method, tanpa kodingan isinya.
public interface DataAccess<T> {
    
    // Siapapun yang pakai interface ini, WAJIB punya method getAll()
    List<T> getAll();
    
}