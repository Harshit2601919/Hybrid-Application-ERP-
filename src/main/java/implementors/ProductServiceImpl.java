package implementors;

import model.ProductPojo;
import implementors.Product;
import interfaces.ProductService;
import jdbc.GetConnection;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.List;

public class ProductServiceImpl implements ProductService {
    @Override
    public boolean addProduct(ProductPojo product,int adminId) {
        return Product.addProduct(product,adminId);
    }

	@Override
	public boolean updateProduct(ProductPojo product,int adminId) {
		// TODO Auto-generated method stub
		
		return Product.updateProduct(product,adminId);
	}

	@Override
	public boolean deleteProduct(int productId,int adminId) {
		// TODO Auto-generated method stub
		return Product.deleteProduct(productId,adminId);
	}

	@Override
	public ProductPojo getProductById(int productId) {
		// TODO Auto-generated method stub
		return null;
	}

	@Override
	public List<ProductPojo> getAllProducts() {
		// TODO Auto-generated method stub
	    List<ProductPojo> productList = new ArrayList<>();
	    String query = "SELECT product_id, product_name, cost, selling_price, stock, category, expiry_date, reorder_level, supplier_info, sales_data FROM product";

	    try (Connection connection = GetConnection.getConnection();
	         PreparedStatement preparedStatement = connection.prepareStatement(query);
	         ResultSet resultSet = preparedStatement.executeQuery()) {

	        while (resultSet.next()) {
	            ProductPojo product = new ProductPojo();
	            product.setProductID(resultSet.getInt("product_id"));
	            product.setName(resultSet.getString("product_name"));
	            product.setCost(resultSet.getDouble("cost")); // Using getDouble for cost
	            product.setSellingPrice(resultSet.getDouble("selling_price")); // Using getDouble for selling_price
	            product.setStock(resultSet.getInt("stock"));
	            product.setCategory(resultSet.getString("category"));
	            product.setExpiryDate(resultSet.getDate("expiry_date"));
	            product.setReorderLevel(resultSet.getInt("reorder_level"));
	            product.setSupplierInfo(resultSet.getString("supplier_info"));
	            product.setSalesData(resultSet.getInt("sales_data"));
	            productList.add(product);
	        }
	    } catch (SQLException e) {
	        System.err.println("Error fetching products: " + e.getMessage());
	    }

	    return productList;
	}


}