package np.nifty.dao;

import np.nifty.model.Product;
import np.nifty.utils.DatabaseConnection;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;
import org.slf4j.Logger;
import org.slf4j.LoggerFactory;

public class ProductDAO {
    private static final Logger logger = LoggerFactory.getLogger(ProductDAO.class);

    public ArrayList<Product> getProducts() {
        ArrayList<Product> products = new ArrayList<>();
        Connection conn = null;
        PreparedStatement ps = null;
        ResultSet rs = null;
        
        try {
            conn = DatabaseConnection.getConnection();
            ps = conn.prepareStatement("SELECT * FROM product");
            rs = ps.executeQuery();

            while (rs.next()) {
                Product product = new Product(
                    rs.getString("id"),
                    rs.getString("name"),
                    rs.getString("image"),
                    rs.getString("slug"),
                    rs.getString("description"),
                    rs.getInt("stock"),
                    rs.getString("categoryId"),
                    rs.getDouble("price"),
                    rs.getDate("createdAt"),
                    rs.getDate("updatedAt"),
                    rs.getString("createdBy")
                );
                products.add(product);
            }
        } catch (SQLException e) {
            logger.error("Error fetching all products: ", e);
        } finally {
            closeResources(rs, ps, conn);
        }

        return products;
    }

    public Product getProductById(String id) {
        Connection conn = null;
        PreparedStatement ps = null;
        ResultSet rs = null;
        
        try {
            conn = DatabaseConnection.getConnection();
            ps = conn.prepareStatement("SELECT * FROM product WHERE id = ?");
            ps.setString(1, id);
            rs = ps.executeQuery();

            if (rs.next()) {
                return new Product(
                    rs.getString("id"),
                    rs.getString("name"),
                    rs.getString("image"),
                    rs.getString("slug"),
                    rs.getString("description"),
                    rs.getInt("stock"),
                    rs.getString("categoryId"),
                    rs.getDouble("price"),
                    rs.getDate("createdAt"),
                    rs.getDate("updatedAt"),
                    rs.getString("createdBy")
                );
            }
        } catch (SQLException e) {
            logger.error("Error fetching product by ID {}: ", id, e);
        } finally {
            closeResources(rs, ps, conn);
        }

        return null;
    }

    public ArrayList<Product> getProductsByCategory(String categoryId) {
        ArrayList<Product> products = new ArrayList<>();
        Connection conn = null;
        PreparedStatement ps = null;
        ResultSet rs = null;
        
        try {
            conn = DatabaseConnection.getConnection();
            ps = conn.prepareStatement("SELECT * FROM product WHERE categoryId = ?");
            ps.setString(1, categoryId);
            rs = ps.executeQuery();

            while (rs.next()) {
                Product product = new Product(
                    rs.getString("id"),
                    rs.getString("name"),
                    rs.getString("image"),
                    rs.getString("slug"),
                    rs.getString("description"),
                    rs.getInt("stock"),
                    rs.getString("categoryId"),
                    rs.getDouble("price"),
                    rs.getDate("createdAt"),
                    rs.getDate("updatedAt"),
                    rs.getString("createdBy")
                );
                products.add(product);
            }
        } catch (SQLException e) {
            logger.error("Error fetching products by category {}: ", categoryId, e);
        } finally {
            closeResources(rs, ps, conn);
        }

        return products;
    }

    private void closeResources(ResultSet rs, PreparedStatement ps, Connection conn) {
        try {
            if (rs != null) rs.close();
            if (ps != null) ps.close();
            if (conn != null) conn.close();
        } catch (SQLException e) {
            e.printStackTrace();
        }
    }
}
