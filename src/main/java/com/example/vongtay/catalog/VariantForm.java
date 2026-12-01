package com.example.vongtay.catalog;

import java.math.BigDecimal;

public class VariantForm {
    private Long idMauSac;
    private Long idKichThuoc;
<<<<<<< HEAD
    private BigDecimal phuPhiBienThe = BigDecimal.ZERO;
    private BigDecimal giaBan = new BigDecimal("250000.00");
=======
    private BigDecimal giaBan;
>>>>>>> origin/main
    private Integer soLuongTon = 0;
    private boolean trangThai = true;
    private Integer expectedStock;

    public static VariantForm from(ProductVariant v) {
        VariantForm f = new VariantForm();
        f.idMauSac = v.getIdMauSac();
        f.idKichThuoc = v.getIdKichThuoc();
<<<<<<< HEAD
        f.phuPhiBienThe = v.getPhuPhiBienThe() == null ? BigDecimal.ZERO : v.getPhuPhiBienThe();
        f.giaBan = v.getGiaBan() != null ? v.getGiaBan() : new BigDecimal("250000.00");
=======
        f.giaBan = v.getGiaBan();
>>>>>>> origin/main
        f.soLuongTon = v.getSoLuongTon();
        f.expectedStock = v.getSoLuongTon();
        f.trangThai = v.isTrangThai();
        return f;
    }
    public Long getIdMauSac() { return idMauSac; }
    public void setIdMauSac(Long v) { idMauSac = v; }
    public Long getIdKichThuoc() { return idKichThuoc; }
    public void setIdKichThuoc(Long v) { idKichThuoc = v; }
<<<<<<< HEAD
    public BigDecimal getPhuPhiBienThe() { return phuPhiBienThe; }
    public void setPhuPhiBienThe(BigDecimal v) { phuPhiBienThe = v; }
=======
>>>>>>> origin/main
    public BigDecimal getGiaBan() { return giaBan; }
    public void setGiaBan(BigDecimal v) { giaBan = v; }
    public Integer getSoLuongTon() { return soLuongTon; }
    public void setSoLuongTon(Integer v) { soLuongTon = v; }
    public Integer getExpectedStock() { return expectedStock; }
    public void setExpectedStock(Integer v) { expectedStock = v; }
    public boolean isTrangThai() { return trangThai; }
    public void setTrangThai(boolean v) { trangThai = v; }
<<<<<<< HEAD
}
=======
}
>>>>>>> origin/main
