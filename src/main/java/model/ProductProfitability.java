package model;

public class ProductProfitability {

	private int productId;
    private String productName;
    private int totalQuantitySold;
    private double costPrice;
    private double sellingPrice;
    private double totalCosts;
    private double totalRevenue;
    private double totalProfit;
    private String profitabilityPercentage;
    
	public int getProductId() {
		return productId;
	}
	public void setProductId(int productId) {
		this.productId = productId;
	}
	public String getProductName() {
		return productName;
	}
	public void setProductName(String productName) {
		this.productName = productName;
	}
	public int getTotalQuantitySold() {
		return totalQuantitySold;
	}
	public void setTotalQuantitySold(int totalQuantitySold) {
		this.totalQuantitySold = totalQuantitySold;
	}
	public double getCostPrice() {
		return costPrice;
	}
	public void setCostPrice(double costPrice) {
		this.costPrice = costPrice;
	}
	public double getSellingPrice() {
		return sellingPrice;
	}
	public void setSellingPrice(double sellingPrice) {
		this.sellingPrice = sellingPrice;
	}
	public double getTotalCosts() {
		return totalCosts;
	}
	public void setTotalCosts(double totalCosts) {
		this.totalCosts = totalCosts;
	}
	public double getTotalRevenue() {
		return totalRevenue;
	}
	public void setTotalRevenue(double totalRevenue) {
		this.totalRevenue = totalRevenue;
	}
	public double getTotalProfit() {
		return totalProfit;
	}
	public void setTotalProfit(double totalProfit) {
		this.totalProfit = totalProfit;
	}
	public String getProfitabilityPercentage() {
		return profitabilityPercentage;
	}
	public void setProfitabilityPercentage(String profitabilityPercentage) {
		this.profitabilityPercentage = profitabilityPercentage;
	}
}
