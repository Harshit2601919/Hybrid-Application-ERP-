package model;

public class AbcClassification {
	int productId;
	double totalSales;
	String category;
	String cPercentage;

	public int getProductId() {
		return productId;
	}

	public void setProductId(int productId) {
		this.productId = productId;
	}

	public double getTotalSales() {
		return totalSales;
	}

	public void setTotalSales(double totalSales) {
		this.totalSales = totalSales;
	}

	public String getCategory() {
		return category;
	}

	public void setCategory(String category) {
		this.category = category;
	}

	public String getcPercentage() {
		return cPercentage;
	}

	public void setcPercentage(String cPercentage) {
		this.cPercentage = cPercentage;
	}
}