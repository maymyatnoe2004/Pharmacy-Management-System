package common.model;

import java.io.Serializable;
import java.sql.Date;

public class Medicine implements Serializable {

    private static final long serialVersionUID = 1L;

    private int id;
    private String name;
    private String genericName;
    private String category;
    private int quantity;
    private double price;
    private Date expiryDate;

    public Medicine() {
    }

    public Medicine(int id, String name, String genericName,
                    String category, int quantity,
                    double price, Date expiryDate) {

        this.id = id;
        this.name = name;
        this.genericName = genericName;
        this.category = category;
        this.quantity = quantity;
        this.price = price;
        this.expiryDate = expiryDate;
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

    public String getGenericName() {
        return genericName;
    }

    public void setGenericName(String genericName) {
        this.genericName = genericName;
    }

    public String getCategory() {
        return category;
    }

    public void setCategory(String category) {
        this.category = category;
    }

    public int getQuantity() {
        return quantity;
    }

    public void setQuantity(int quantity) {
        this.quantity = quantity;
    }

    public double getPrice() {
        return price;
    }

    public void setPrice(double price) {
        this.price = price;
    }

    public Date getExpiryDate() {
        return expiryDate;
    }

    public void setExpiryDate(Date expiryDate) {
        this.expiryDate = expiryDate;
    }
}