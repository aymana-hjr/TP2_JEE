package com.example.beans;

import java.io.Serializable;
import java.util.ArrayList;
import java.util.List;

public class Visiteurs implements Serializable {
    private List<String> liste = new ArrayList<>();

    public List<String> getListe() {
        return liste;
    }

    public void ajouter(String nom) {
        if (nom != null && !nom.trim().isEmpty()) {
            liste.add(nom);
        }
    }
}