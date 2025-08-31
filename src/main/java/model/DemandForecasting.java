package model;

public class DemandForecasting {
	int productId;
	String productName;
	String forecastMonth;
	int forecastQuantity;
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
	public String getForecastMonth() {
		return forecastMonth;
	}
	public void setForecastMonth(String forecastMonth) {
		this.forecastMonth = forecastMonth;
	}
	public int getForecastQuantity() {
		return forecastQuantity;
	}
	public void setForecastQuantity(int forecastQuantity) {
		this.forecastQuantity = forecastQuantity;
	}
}
