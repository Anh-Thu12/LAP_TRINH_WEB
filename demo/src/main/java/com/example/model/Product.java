package com.example.model;

import java.math.BigDecimal;

public class Product {

    private int id;
    private String name;
    private String category;
    private String material;
    private BigDecimal giaNhap;
    private BigDecimal giaBan;
    private int quantity;
    private String description;

    public Product() {
    }

    public Product(int id, String name, String category, String material,
                   BigDecimal giaNhap, BigDecimal giaBan, int quantity,
                   String description) {
        this.id = id;
        this.name = name;
        this.category = category;
        this.material = material;
        this.giaNhap = giaNhap;
        this.giaBan = giaBan;
        this.quantity = quantity;
        this.description = description;
    }

    public int getId() {
        return id;
    }

    public void setId(int id) {
        this.id = id;
    }

    public String getName() {
        return name;
    }

    public void setName(String name) {
        this.name = name;
    }

    public String getCategory() {
        return category;
    }

    public void setCategory(String category) {
        this.category = category;
    }

    public String getMaterial() {
        return material;
    }

    public void setMaterial(String material) {
        this.material = material;
    }

    public BigDecimal getGiaNhap() {
        return giaNhap;
    }

    public void setGiaNhap(BigDecimal giaNhap) {
        this.giaNhap = giaNhap;
    }

    public BigDecimal getGiaBan() {
        return giaBan;
    }

    public void setGiaBan(BigDecimal giaBan) {
        this.giaBan = giaBan;
    }

    public BigDecimal getPrice() {
        return giaBan;
    }

    public void setPrice(BigDecimal price) {
        this.giaBan = price;
    }

    public int getQuantity() {
        return quantity;
    }

    public void setQuantity(int quantity) {
        this.quantity = quantity;
    }

    public String getDescription() {
        return description;
    }

    public void setDescription(String description) {
        this.description = description;
    }
}
