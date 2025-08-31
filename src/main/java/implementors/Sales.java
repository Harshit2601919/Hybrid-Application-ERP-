package implementors;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.util.Date;
import java.util.HashMap;
import java.util.Map;

import jdbc.GetConnection;
import model.ProductPojo;

public class Sales {

    public Map<ProductPojo, Map<String, Object>> getSalesForEachProduct() {
        Map<ProductPojo, Map<String, Object>> salesMap = new HashMap<>();
        try {
            String sql = "SELECT p.productid, p.productname, p.category, p.cost, p.sellingprice, p.stock, p.salesdata, p.reorderlevel, p.supplierinfo, p.expirydate, SUM(s.totalamount) as totalsales, MAX(s.date) as lastsaledate "
                    +
                    "FROM products p " +
                    "JOIN sales s ON p.productid = s.productid " +
                    "GROUP BY p.productid, p.productname, p.category, p.cost, p.sellingprice, p.stock, p.salesdata, p.reorderlevel, p.supplierinfo, p.expirydate";

            Connection connection = GetConnection.getConnection();
            PreparedStatement ps = connection.prepareStatement(sql);
            ResultSet rs = ps.executeQuery();

            while (rs.next()) {
                ProductPojo product = new ProductPojo();
                
                product.setProductID(rs.getInt("productid"));
                product.setName(rs.getString("productname"));
                product.setCategory(rs.getString("category"));
                product.setCost(rs.getDouble("cost"));
                product.setSellingPrice(rs.getInt("sellingprice"));
                product.setStock(rs.getInt("stock"));
                product.setSalesData(rs.getString("salesdata"));
                product.setReorderLevel(rs.getInt("reorderlevel"));
                product.setSupplierInfo(rs.getString("supplierinfo"));
                product.setExpiryDate(rs.getDate("expirydate"));
                
                
                    

                double totalSales = rs.getDouble("totalsales");
                Date lastSaleDate = rs.getDate("lastsaledate");

                Map<String, Object> salesDetails = new HashMap<>();
                salesDetails.put("totalsales", totalSales);
                salesDetails.put("lastsaledate", lastSaleDate);

                salesMap.put(product, salesDetails);
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        return salesMap;
    }

    public Map<Integer, Double> getProfitForEachProduct() {
        Map<Integer, Double> profitMap = new HashMap<>();
        try {
            String sql = "SELECT p.productid, SUM(s.quantity * (p.sellingprice - p.cost))  as profit FROM product p JOIN sales s ON p.productid = s.productid GROUP BY p.productid";
            Connection connection = GetConnection.getConnection();
            PreparedStatement ps = connection.prepareStatement(sql);
            ResultSet rs = ps.executeQuery();

            while (rs.next()) {
                int productID = rs.getInt("productid");
                double profit = rs.getDouble("profit");

                profitMap.put(productID, profit);
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        return profitMap;
    }

}