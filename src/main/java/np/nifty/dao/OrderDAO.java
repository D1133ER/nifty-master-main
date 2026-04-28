package np.nifty.dao;

import np.nifty.model.Order;
import np.nifty.utils.DatabaseConnection;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.UUID;

public class OrderDAO {

    public ArrayList<Order> getOrders() {
        ArrayList<Order> orders = new ArrayList<>();
        Connection conn = null;
        PreparedStatement ps = null;
        ResultSet rs = null;
        
        try {
            conn = DatabaseConnection.getConnection();
            ps = conn.prepareStatement("SELECT * FROM `order`");
            rs = ps.executeQuery();

            while (rs.next()) {
                Order order = new Order(
                    rs.getString("id"),
                    rs.getString("customerId"),
                    rs.getString("paymentId"),
                    rs.getDouble("totalCost"),
                    rs.getString("status"),
                    rs.getDate("createdAt")
                );
                orders.add(order);
            }
        } catch (SQLException e) {
            System.err.println("Error fetching orders: " + e.getMessage());
            e.printStackTrace();
        } finally {
            closeResources(rs, ps, conn);
        }

        return orders;
    }

    public Order getOrderById(String id) {
        Connection conn = null;
        PreparedStatement ps = null;
        ResultSet rs = null;
        
        try {
            conn = DatabaseConnection.getConnection();
            ps = conn.prepareStatement("SELECT * FROM `order` WHERE id = ?");
            ps.setString(1, id);
            rs = ps.executeQuery();

            if (rs.next()) {
                return new Order(
                    rs.getString("id"),
                    rs.getString("customerId"),
                    rs.getString("paymentId"),
                    rs.getDouble("totalCost"),
                    rs.getString("status"),
                    rs.getDate("createdAt")
                );
            }
        } catch (SQLException e) {
            System.err.println("Error fetching order: " + e.getMessage());
            e.printStackTrace();
        } finally {
            closeResources(rs, ps, conn);
        }

        return null;
    }

    public ArrayList<Order> getOrdersByCustomer(String customerId) {
        ArrayList<Order> orders = new ArrayList<>();
        Connection conn = null;
        PreparedStatement ps = null;
        ResultSet rs = null;
        
        try {
            conn = DatabaseConnection.getConnection();
            ps = conn.prepareStatement("SELECT * FROM `order` WHERE customerId = ? ORDER BY createdAt DESC");
            ps.setString(1, customerId);
            rs = ps.executeQuery();

            while (rs.next()) {
                Order order = new Order(
                    rs.getString("id"),
                    rs.getString("customerId"),
                    rs.getString("paymentId"),
                    rs.getDouble("totalCost"),
                    rs.getString("status"),
                    rs.getDate("createdAt")
                );
                orders.add(order);
            }
        } catch (SQLException e) {
            System.err.println("Error fetching customer orders: " + e.getMessage());
            e.printStackTrace();
        } finally {
            closeResources(rs, ps, conn);
        }

        return orders;
    }

    public String createOrder(String customerId, double totalCost, String paymentId) {
        Connection conn = null;
        PreparedStatement ps = null;
        String orderId = UUID.randomUUID().toString();
        
        try {
            conn = DatabaseConnection.getConnection();
            ps = conn.prepareStatement("INSERT INTO `order` (id, customerId, paymentId, totalCost, status) VALUES (?, ?, ?, ?, 'pending')");
            ps.setString(1, orderId);
            ps.setString(2, customerId);
            ps.setString(3, paymentId);
            ps.setDouble(4, totalCost);
            
            if (ps.executeUpdate() > 0) {
                return orderId;
            }
        } catch (SQLException e) {
            System.err.println("Error creating order: " + e.getMessage());
            e.printStackTrace();
        } finally {
            closeResources(null, ps, conn);
        }

        return null;
    }

    public boolean updateOrderStatus(String orderId, String status) {
        Connection conn = null;
        PreparedStatement ps = null;
        
        try {
            conn = DatabaseConnection.getConnection();
            ps = conn.prepareStatement("UPDATE `order` SET status = ? WHERE id = ?");
            ps.setString(1, status);
            ps.setString(2, orderId);
            
            return ps.executeUpdate() > 0;
        } catch (SQLException e) {
            System.err.println("Error updating order status: " + e.getMessage());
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
