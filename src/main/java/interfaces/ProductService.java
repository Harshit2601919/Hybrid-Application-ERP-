package interfaces;

import model.ProductPojo;
import java.util.List;

public interface ProductService {
    boolean addProduct(ProductPojo product,int adminId);
    boolean updateProduct(ProductPojo product,int adminId);
    boolean deleteProduct(int productId,int adminId );
    ProductPojo getProductById(int productId);
    List<ProductPojo> getAllProducts();
}