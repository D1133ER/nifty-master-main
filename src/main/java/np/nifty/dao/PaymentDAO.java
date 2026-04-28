package np.nifty.dao;

import np.nifty.model.Payment;
import np.nifty.utils.DatabaseConnection;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.UUID;

public class PaymentDAO {

    public ArrayList<Payment> getPayments() {
        ArrayList<Payment> payments = new ArrayList<>();
        Connection conn = null;
        PreparedStatement ps = null;
        ResultSet rs = null;
        
        try {
            conn = DatabaseConnection.getConnection();
            ps = conn.prepareStatement("SELECT * FROM payment");
            rs = ps.executeQuery();

            while (rs.next()) {
                Payment payment = new Payment(
                    rs.getString("id"),
                    rs.getDouble("amount"),
                    rs.getString("remark"),
                    rs.getString("paymentMethod"),
                    rs.getDate("createdAt")
                );
                payments.add(payment);
            }
        } catch (SQLException e) {
            System.err.println("Error fetching payments: " + e.getMessage());
            e.printStackTrace();
        } finally {
            closeResources(rs, ps, conn);
        }

        return payments;
    }

    public Payment getPaymentById(String id) {
        Connection conn = null;
        PreparedStatement ps = null;
        ResultSet rs = null;
        
        try {
            conn = DatabaseConnection.getConnection();
            ps = conn.prepareStatement("SELECT * FROM payment WHERE id = ?");
            ps.setString(1, id);
            rs = ps.executeQuery();

            if (rs.next()) {
                return new Payment(
                    rs.getString("id"),
                    rs.getDouble("amount"),
                    rs.getString("remark"),
                    rs.getString("paymentMethod"),
                    rs.getDate("createdAt")
                );
            }
        } catch (SQLException e) {
            System.err.println("Error fetching payment: " + e.getMessage());
            e.printStackTrace();
        } finally {
            closeResources(rs, ps, conn);
        }

        return null;
    }

    public String createPayment(double amount, String paymentMethod, String remark) {
        Connection conn = null;
        PreparedStatement ps = null;
        String paymentId = UUID.randomUUID().toString();
        
        try {
            conn = DatabaseConnection.getConnection();
            ps = conn.prepareStatement("INSERT INTO payment (id, amount, paymentMethod, remark, status) VALUES (?, ?, ?, ?, 'completed')");
            ps.setString(1, paymentId);
            ps.setDouble(2, amount);
            ps.setString(3, paymentMethod);
            ps.setString(4, remark);
            
            if (ps.executeUpdate() > 0) {
                return paymentId;
            }
        } catch (SQLException e) {
            System.err.println("Error creating payment: " + e.getMessage());
            e.printStackTrace();
        } finally {
            closeResources(null, ps, conn);
        }

        return null;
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
