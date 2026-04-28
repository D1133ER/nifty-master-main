package np.nifty.dao;

import np.nifty.model.OrderItem;
import np.nifty.utils.DatabaseConnection;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.UUID;

public class OrderItemDAO {

    public ArrayList<OrderItem> getOrderItems() {
        ArrayList<OrderItem> orderItems = new ArrayList<>();
        Connection conn = null;
        PreparedStatement ps = null;
        ResultSet rs = null;
        
        try {
            conn = DatabaseConnection.getConnection();
            ps = conn.prepareStatement("SELECT * FROM orderItem");
            rs = ps.executeQuery();

            while (rs.next()) {
                OrderItem orderItem = new OrderItem(
                    rs.getString("id"),
                    rs.getString("orderId"),
                    rs.getString("productId"),
                    rs.getInt("quantity"),
                    rs.getDouble("priceOnOrder")
                );
                orderItems.add(orderItem);
            }
        } catch (SQLException e) {
            System.err.println("Error fetching order items: " + e.getMessage());
            e.printStackTrace();
        } finally {
            closeResources(rs, ps, conn);
        }

        return orderItems;
    }

    public ArrayList<OrderItem> getOrderItemsByOrder(String orderId) {
        ArrayList<OrderItem> orderItems = new ArrayList<>();
        Connection conn = null;
        PreparedStatement ps = null;
        ResultSet rs = null;
        
        try {
            conn = DatabaseConnection.getConnection();
            ps = conn.prepareStatement("SELECT * FROM orderItem WHERE orderId = ?");
            ps.setString(1, orderId);
            rs = ps.executeQuery();

            while (rs.next()) {
                OrderItem orderItem = new OrderItem(
                    rs.getString("id"),
                    rs.getString("orderId"),
                    rs.getString("productId"),
                    rs.getInt("quantity"),
                    rs.getDouble("priceOnOrder")
                );
                orderItems.add(orderItem);
            }
        } catch (SQLException e) {
            System.err.println("Error fetching order items: " + e.getMessage());
            e.printStackTrace();
        } finally {
            closeResources(rs, ps, conn);
        }

        return orderItems;
    }

    public boolean addOrderItem(String orderId, String productId, int quantity, double priceOnOrder) {
        Connection conn = null;
        PreparedStatement ps = null;
        
        try {
            conn = DatabaseConnection.getConnection();
            ps = conn.prepareStatement("INSERT INTO orderItem (id, orderId, productId, quantity, priceOnOrder) VALUES (?, ?, ?, ?, ?)");
            ps.setString(1, UUID.randomUUID().toString());
            ps.setString(2, orderId);
            ps.setString(3, productId);
            ps.setInt(4, quantity);
            ps.setDouble(5, priceOnOrder);
            
            return ps.executeUpdate() > 0;
        } catch (SQLException e) {
            System.err.println("Error adding order item: " + e.getMessage());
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
