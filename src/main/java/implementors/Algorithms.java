package implementors;

import java.sql.CallableStatement;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.List;

import jdbc.GetConnection;
import model.AbcClassification;
import model.AlgorithmPojo;
import model.DemandForecasting;
import model.InventoryTurnover;
import model.ProductProfitability;
import model.SalesTrendAnalysis;

public class Algorithms implements interfaces.Algorithms {

	@Override
	public List<AbcClassification> abcClassification(AlgorithmPojo ap) {
		// TODO Auto-generated method stub
		List<AbcClassification> results = new ArrayList<AbcClassification>();
		try (Connection connection = GetConnection.getConnection()) {
			CallableStatement callableStatement = connection.prepareCall("CALL abc_classification(?)");
			callableStatement.setInt(1, ap.getAdminId());

			ResultSet rs = callableStatement.executeQuery();
			while (rs.next()) {
				AbcClassification result = new AbcClassification();
				result.setProductId(rs.getInt("product_id"));
				result.setTotalSales(rs.getDouble("total_sales"));
				result.setCategory(rs.getString("category"));
				result.setcPercentage(rs.getString("cumulative_percentage"));
				results.add(result);
			}
			return results;
		} catch (SQLException e) {
			System.err.println("****Error " + e.getMessage());
			return results;
		}
	}

	@Override
	public List<SalesTrendAnalysis> salesTrendAnalysis(AlgorithmPojo ap) {
		// TODO Auto-generated method stub
		List<SalesTrendAnalysis> results = new ArrayList<SalesTrendAnalysis>();
		try (Connection connection = GetConnection.getConnection()) {
			CallableStatement callableStatement = connection.prepareCall("CALL sales_trend(?)");
			callableStatement.setInt(1, ap.getAdminId());

			ResultSet rs = callableStatement.executeQuery();
			while (rs.next()) {
				SalesTrendAnalysis result = new SalesTrendAnalysis();
				result.setSalesMonth(rs.getString("sales_month"));
				result.setProductName(rs.getString("product_name"));
				result.setTotalQuantitySold(rs.getInt("total_quantity_sold"));
				result.setTotalRevenue(rs.getDouble("total_revenue"));
				results.add(result);
			}
			System.out.println(results);
			return results;
		} catch (SQLException e) {
			System.err.println("****Error " + e.getMessage());
			return results;
		}
	}

	@Override
	public List<ProductProfitability> productProfitability(AlgorithmPojo ap) {
		// TODO Auto-generated method stub
		List<ProductProfitability> results = new ArrayList<ProductProfitability>();
		try (Connection connection = GetConnection.getConnection()) {
			CallableStatement callableStatement = connection.prepareCall("CALL product_profitability(?)");
			callableStatement.setInt(1, ap.getAdminId());

			ResultSet rs = callableStatement.executeQuery();
			while (rs.next()) {
				if (rs.getDouble("total_profit") > 50) {
					ProductProfitability result = new ProductProfitability();
					result.setProductId(rs.getInt("product_id"));
					result.setProductName(rs.getString("product_name"));
					result.setTotalQuantitySold(rs.getInt("total_quantity_sold"));
					result.setCostPrice(rs.getDouble("cost_price"));
					result.setSellingPrice(rs.getDouble("selling_price"));
					result.setTotalCosts(rs.getDouble("total_cogs"));
					result.setTotalRevenue(rs.getDouble("total_revenue"));
					result.setTotalProfit(rs.getDouble("total_profit"));
					result.setProfitabilityPercentage(rs.getString("profitability_percentage"));

					results.add(result);
				}
			}
			System.out.println(results);
			return results;
		} catch (SQLException e) {
			System.err.println("****Error " + e.getMessage());
			return results;
		}
	}

	@Override
	public List<DemandForecasting> demandForecasting(AlgorithmPojo ap) {
	    List<DemandForecasting> forecastList = new ArrayList<>();
	    
	    try {
	        String query = "SELECT product_id, product_name, forecast_month, forecast_quantity FROM product_forecast_view order by forecast_quantity desc limit 5;";
	        try (Connection connection = GetConnection.getConnection();
	             PreparedStatement pstmt = connection.prepareStatement(query)) {
	            
	            try (ResultSet rs = pstmt.executeQuery()) {
	                while (rs.next()) {
	                    DemandForecasting forecast = new DemandForecasting();
	                    forecast.setProductId(rs.getInt("product_id"));
	                    forecast.setProductName(rs.getString("product_name"));
	                    forecast.setForecastMonth(rs.getString("forecast_month"));
	                    forecast.setForecastQuantity(rs.getInt("forecast_quantity"));
	                    
	                    forecastList.add(forecast);
	                }
	            }
	        }
	    } catch (SQLException e) {
	    	System.err.println("****Error " + e.getMessage());
	    }
	    
	    return forecastList;
	}

	@Override
	public List<InventoryTurnover> inventoryTurnover(AlgorithmPojo ap) {
		// TODO Auto-generated method stub
		List<InventoryTurnover> results = new ArrayList<InventoryTurnover>();
		try (Connection connection = GetConnection.getConnection()) {
			CallableStatement callableStatement = connection.prepareCall("CALL inventory_turnover(?)");
			callableStatement.setInt(1, ap.getAdminId());

			ResultSet rs = callableStatement.executeQuery();
			while (rs.next()) {
				if (rs.getDouble("turnover_ratio") != 0) {
					InventoryTurnover result = new InventoryTurnover();
					result.setProductId(rs.getInt("product_id"));
					result.setProductName(rs.getString("product_name"));
					result.setCogs(rs.getDouble("cogs"));
					result.setAverageInventory(rs.getDouble("average_inventory"));
					result.setTurnoverRatio(rs.getDouble("turnover_ratio"));
					results.add(result);
				}
			}
			return results;
		} catch (SQLException e) {
			System.err.println("****Error " + e.getMessage());
			return results;
		}
	}

}
