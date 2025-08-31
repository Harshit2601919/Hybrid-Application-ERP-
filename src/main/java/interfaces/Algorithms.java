package interfaces;

import java.util.List;

import model.AbcClassification;
import model.AlgorithmPojo;
import model.DemandForecasting;
import model.InventoryTurnover;
import model.ProductProfitability;
import model.SalesTrendAnalysis;

public interface Algorithms {
	List<AbcClassification> abcClassification(AlgorithmPojo ap);
	List<SalesTrendAnalysis> salesTrendAnalysis(AlgorithmPojo ap);
	List<ProductProfitability> productProfitability(AlgorithmPojo ap);
	List<DemandForecasting> demandForecasting(AlgorithmPojo ap);
	List<InventoryTurnover> inventoryTurnover(AlgorithmPojo ap);
}
