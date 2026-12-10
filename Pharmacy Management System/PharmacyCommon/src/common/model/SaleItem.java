package common.model;

import java.io.Serializable;

public class SaleItem implements Serializable {

    private static final long serialVersionUID = 1L;

    private int id;

    private int saleId;

    private int medicineId;

    private String medicineName;

    private int quantity;

    private double unitPrice;

    private double subtotal;

    public SaleItem() {
    }

    // =====================================================
    // ID
    // =====================================================

    public int getId() {
        return id;
    }

    public void setId(int id) {
        this.id = id;
    }

    // =====================================================
    // SALE ID
    // =====================================================

    public int getSaleId() {
        return saleId;
    }

    public void setSaleId(int saleId) {
        this.saleId = saleId;
    }

    // =====================================================
    // MEDICINE ID
    // =====================================================

    public int getMedicineId() {
        return medicineId;
    }

    public void setMedicineId(int medicineId) {
        this.medicineId = medicineId;
    }

    // =====================================================
    // MEDICINE NAME
    // =====================================================

    public String getMedicineName() {
        return medicineName;
    }

    public void setMedicineName(String medicineName) {
        this.medicineName = medicineName;
    }

    // =====================================================
    // QUANTITY
    // =====================================================

    public int getQuantity() {
        return quantity;
    }

    public void setQuantity(int quantity) {
        this.quantity = quantity;
    }

    // =====================================================
    // UNIT PRICE
    // =====================================================

    public double getUnitPrice() {
        return unitPrice;
    }

    public void setUnitPrice(double unitPrice) {
        this.unitPrice = unitPrice;
    }

    // =====================================================
    // SUBTOTAL
    // =====================================================

    public double getSubtotal() {
        return subtotal;
    }

    public void setSubtotal(double subtotal) {
        this.subtotal = subtotal;
    }
}