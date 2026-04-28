package np.nifty.dao;

import np.nifty.model.CartItem;
import np.nifty.utils.DatabaseConnection;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.UUID;

public class CartItemDAO {

    public ArrayList<CartItem> getCartItemsByCustomer(String customerId) {
        ArrayList<CartItem> cartItems = new ArrayList<>();
        Connection conn = null;
        PreparedStatement ps = null;
        ResultSet rs = null;
        
        try {
            conn = DatabaseConnection.getConnection();
            ps = conn.prepareStatement("SELECT * FROM cartItem WHERE customerId = ?");
            ps.setString(1, customerId);
            rs = ps.executeQuery();

            while (rs.next()) {
                CartItem cartItem = new CartItem(
                    rs.getString("id"),
                    rs.getString("customerId"),
                    rs.getString("productId"),
                    rs.getInt("quantity")
                );
                cartItems.add(cartItem);
            }
        } catch (SQLException e) {
            System.err.println("Error fetching cart items: " + e.getMessage());
            e.printStackTrace();
        } finally {
            closeResources(rs, ps, conn);
        }

        return cartItems;
    }

    public CartItem getCartItem(String customerId, String productId) {
        Connection conn = null;
        PreparedStatement ps = null;
        ResultSet rs = null;
        
        try {
            conn = DatabaseConnection.getConnection();
            ps = conn.prepareStatement("SELECT * FROM cartItem WHERE customerId = ? AND productId = ?");
            ps.setString(1, customerId);
            ps.setString(2, productId);
            rs = ps.executeQuery();

            if (rs.next()) {
                return new CartItem(
                    rs.getString("id"),
                    rs.getString("customerId"),
                    rs.getString("productId"),
                    rs.getInt("quantity")
                );
            }
        } catch (SQLException e) {
            System.err.println("Error fetching cart item: " + e.getMessage());
            e.printStackTrace();
        } finally {
            closeResources(rs, ps, conn);
        }

        return null;
    }

    public boolean addToCart(String customerId, String productId, int quantity) {
        Connection conn = null;
        PreparedStatement ps = null;
        
        try {
            CartItem existing = getCartItem(customerId, productId);
            if (existing != null) {
                conn = DatabaseConnection.getConnection();
                ps = conn.prepareStatement("UPDATE cartItem SET quantity = quantity + ? WHERE customerId = ? AND productId = ?");
                ps.setInt(1, quantity);
                ps.setString(2, customerId);
                ps.setString(3, productId);
            } else {
                conn = DatabaseConnection.getConnection();
                ps = conn.prepareStatement("INSERT INTO cartItem (id, customerId, productId, quantity) VALUES (?, ?, ?, ?)");
                ps.setString(1, UUID.randomUUID().toString());
                ps.setString(2, customerId);
                ps.setString(3, productId);
                ps.setInt(4, quantity);
            }
            
            return ps.executeUpdate() > 0;
        } catch (SQLException e) {
            System.err.println("Error adding to cart: " + e.getMessage());
            e.printStackTrace();
        } finally {
            closeResources(null, ps, conn);
        }

        return false;
    }

    public boolean updateQuantity(String id, int quantity) {
        Connection conn = null;
        PreparedStatement ps = null;
        
        try {
            conn = DatabaseConnection.getConnection();
            ps = conn.prepareStatement("UPDATE cartItem SET quantity = ? WHERE id = ?");
            ps.setInt(1, quantity);
            ps.setString(2, id);
            
            return ps.executeUpdate() > 0;
        } catch (SQLException e) {
            System.err.println("Error updating cart item: " + e.getMessage());
            e.printStackTrace();
        } finally {
            closeResources(null, ps, conn);
        }

        return false;
    }

    public boolean removeCartItem(String id) {
        Connection conn = null;
        PreparedStatement ps = null;
        
        try {
            conn = DatabaseConnection.getConnection();
            ps = conn.prepareStatement("DELETE FROM cartItem WHERE id = ?");
            ps.setString(1, id);
            
            return ps.executeUpdate() > 0;
        } catch (SQLException e) {
            System.err.println("Error removing cart item: " + e.getMessage());
            e.printStackTrace();
        } finally {
            closeResources(null, ps, conn);
        }

        return false;
    }

    public boolean clearCart(String customerId) {
        Connection conn = null;
        PreparedStatement ps = null;
        
        try {
            conn = DatabaseConnection.getConnection();
            ps = conn.prepareStatement("DELETE FROM cartItem WHERE customerId = ?");
            ps.setString(1, customerId);
            
            return ps.executeUpdate() >= 0;
        } catch (SQLException e) {
            System.err.println("Error clearing cart: " + e.getMessage());
            e.printStackTrace();
        } finally {
            closeResources(null, ps, conn);
        }

        return false;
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
