package model;

import java.util.List;

import implementors.Algorithms;

public class AlgorithmPojo {
	private int adminId;

	public int getAdminId() {
		return adminId;
	}

	public void setAdminId(int adminId) {
		this.adminId = adminId;
	}
	
	public List<AbcClassification> abcClassification(AlgorithmPojo ap) {
		return new Algorithms().abcClassification(ap);
	}
	
	public List<InventoryTurnover> inventoryTurnover(AlgorithmPojo ap) {
		return new Algorithms().inventoryTurnover(ap);
	}
	
	public List<ProductProfitability> productProfitability(AlgorithmPojo ap) {
		return new Algorithms().productProfitability(ap);
	}
	
	public List<SalesTrendAnalysis> salesTrendAnalysis(AlgorithmPojo ap) {
		return new Algorithms().salesTrendAnalysis(ap);
	}
	
	public List<DemandForecasting> demandForecasting(AlgorithmPojo ap) {
		return new Algorithms().demandForecasting(ap);
	}
}
