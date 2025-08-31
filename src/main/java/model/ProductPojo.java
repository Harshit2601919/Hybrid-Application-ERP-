package model;

import java.util.List;

import implementors.Product;
import implementors.UserFunctionality;

public class ProductPojo {
	private int productId;
	private String name;
    private String category;
    private double cost;
    private double sellingPrice;
    private int stock;
    private int salesData;
    private int reorderLevel;
    private String supplierInfo;
    private java.sql.Date expiryDate;
	
    public int getProductID() {
		return productId;
	}
	public void setProductID(int productID) {
		this.productId = productID;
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
	public double getCost() {
		return cost;
	}
	public void setCost(double cost) {
		this.cost = cost;
	}
	public double getSellingPrice() {
		return sellingPrice;
	}
	public void setSellingPrice(double sellingPrice) {
		this.sellingPrice = sellingPrice;
	}
	public int getStock() {
		return stock;
	}
	public void setStock(int stock) {
		this.stock = stock;
	}
	public int getSalesData() {
		return salesData;
	}
	public void setSalesData(int salesData) {
		this.salesData = salesData;
	}
	public int getReorderLevel() {
		return reorderLevel;
	}
	public void setReorderLevel(int reorderLevel) {
		this.reorderLevel = reorderLevel;
	}
	public String getSupplierInfo() {
		return supplierInfo;
	}
	public void setSupplierInfo(String supplierInfo) {
		this.supplierInfo = supplierInfo;
	}
	public java.sql.Date getExpiryDate() {
		return expiryDate;
	}
	public void setExpiryDate(java.sql.Date expiryDate) {
		this.expiryDate = expiryDate;
	}
	public List<ProductPojo> browseProduct(){
		return new UserFunctionality().browseProduct();
	}
	public ProductPojo getProductDetail(int productId){
		return new UserFunctionality().getProductDetail(productId);
	}	
	
	public void purchaseProduct(int productId, int customerId, int quantity, String paymentMethod) {
		new UserFunctionality().purchaseProduct(productId, customerId, quantity, paymentMethod);
	}
}
