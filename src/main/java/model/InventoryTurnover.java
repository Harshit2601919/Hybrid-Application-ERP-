package model;

public class InventoryTurnover {
	private int productId;
    private String productName;
    private double cogs;
    private double averageInventory;
    private double turnoverRatio;
    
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
	public double getCogs() {
		return cogs;
	}
	public void setCogs(double cogs) {
		this.cogs = cogs;
	}
	public double getAverageInventory() {
		return averageInventory;
	}
	public void setAverageInventory(double averageInventory) {
		this.averageInventory = averageInventory;
	}
	public double getTurnoverRatio() {
		return turnoverRatio;
	}
	public void setTurnoverRatio(double turnoverRatio) {
		this.turnoverRatio = turnoverRatio;
	}
}
	

	