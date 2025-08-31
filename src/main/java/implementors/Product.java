package implementors;

import java.sql.*;
import java.util.ArrayList;
import java.util.List;
import jdbc.GetConnection;
import model.ProductPojo;

public class Product {
    
    public static boolean addProduct(ProductPojo product, int adminId) {
        String sql = "{CALL add_product_admin(?, ?, ?, ?, ?, ?, ?, ?, ?, ?)}";
        
        try (Connection conn = GetConnection.getConnection();
             CallableStatement cs = conn.prepareCall(sql)) {
            
            cs.setString(1, product.getName());
            cs.setDouble(2, product.getCost());
            cs.setDouble(3, product.getSellingPrice());
            cs.setInt(4, product.getStock());
            cs.setString(5, product.getCategory());
            cs.setDate(6, product.getExpiryDate());
            cs.setInt(7, product.getReorderLevel());
            cs.setString(8, product.getSupplierInfo());
            cs.setInt(9, product.getSalesData());
            cs.setInt(10, adminId);
            
            cs.execute();
            return true;
        } catch (SQLException e) {
            e.printStackTrace();
            
            return false;
        }
    }
    public static boolean updateProduct(ProductPojo product,int adminId) {
        String sql = "{CALL edit_product_admin(?, ?, ?, ?, ?, ?, ?, ?, ?, ?)}";
        
        try (Connection conn = GetConnection.getConnection();
             CallableStatement cs = conn.prepareCall(sql)) {
            
           
            cs.setInt(1, product.getProductID());            
            cs.setString(2, product.getName());              
            cs.setDouble(3, product.getCost());              
            cs.setDouble(4, product.getSellingPrice());    
            cs.setInt(5, product.getStock());               
            cs.setString(6, product.getCategory()); 
            cs.setDate(7, null); 
            cs.setInt(8, product.getReorderLevel());        
            cs.setString(9, product.getSupplierInfo());    
            
            cs.setInt(10,adminId);
            
            // Execute the stored procedure
            cs.executeUpdate();
            return true;
            
        } catch (SQLException e) {
            e.printStackTrace();
            return false;
        }
    }
    public static boolean deleteProduct(int productId, int adminId) {
        String sql = "{CALL delete_product_admin(?, ?)}";
        
        try (Connection conn = GetConnection.getConnection();
             CallableStatement cs = conn.prepareCall(sql)) {
            
            cs.setInt(1, productId);
            cs.setInt(2, adminId);
            int rowsAffected = cs.executeUpdate();
         
            return rowsAffected>0;
        } catch (SQLException e) {
            e.printStackTrace();
            return false;
        }
    }
    
    public static ProductPojo getProductDetail(int productId) {
        String sql = "SELECT * FROM product WHERE productid = ?";
        
        try (Connection conn = GetConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            
            ps.setInt(1, productId);
            ResultSet rs = ps.executeQuery();
            
            if (rs.next()) {
                return mapResultSetToProduct(rs);
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return null;
    }
    
    public static List<ProductPojo> getAllProducts() {
        List<ProductPojo> products = new ArrayList<>();
        String sql = "SELECT * FROM product";
        
        try (Connection conn = GetConnection.getConnection();
             Statement stmt = conn.createStatement();
             ResultSet rs = stmt.executeQuery(sql)) {
            
            while (rs.next()) {
                products.add(mapResultSetToProduct(rs));
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return products;
    }
   
    
    private static ProductPojo mapResultSetToProduct(ResultSet rs) throws SQLException {
        ProductPojo product = new ProductPojo();
        product.setProductID(rs.getInt("productid"));
        product.setName(rs.getString("productname"));
        product.setCategory(rs.getString("category"));
        product.setCost(rs.getDouble("cost"));
        product.setSellingPrice(rs.getDouble("sellingprice"));
        product.setStock(rs.getInt("stock"));
        product.setSalesData(rs.getInt("salesdata"));
        product.setReorderLevel(rs.getInt("reorderlevel"));
        product.setSupplierInfo(rs.getString("supplierinfo"));
        product.setExpiryDate(rs.getDate("expirydate"));
        return product;
    }
}