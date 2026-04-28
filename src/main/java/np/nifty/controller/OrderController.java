package np.nifty.controller;

import java.io.IOException;
import java.util.ArrayList;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

import np.nifty.dao.OrderDAO;
import np.nifty.dao.OrderItemDAO;
import np.nifty.dao.CartItemDAO;
import np.nifty.dao.PaymentDAO;
import np.nifty.dao.ProductDAO;
import np.nifty.dao.CustomerDAO;
import np.nifty.model.Order;
import np.nifty.model.OrderItem;
import np.nifty.model.CartItem;
import np.nifty.model.Product;
import np.nifty.model.Customer;

@WebServlet("/OrderController")
public class OrderController extends HttpServlet {
    private static final long serialVersionUID = 1L;
    private OrderDAO orderDAO;
    private OrderItemDAO orderItemDAO;
    private CartItemDAO cartItemDAO;
    private PaymentDAO paymentDAO;
    private ProductDAO productDAO;

    public OrderController() {
        super();
        orderDAO = new OrderDAO();
        orderItemDAO = new OrderItemDAO();
        cartItemDAO = new CartItemDAO();
        paymentDAO = new PaymentDAO();
        productDAO = new ProductDAO();
        customerDAO = new CustomerDAO();
    }

    private CustomerDAO customerDAO;

    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        String action = request.getParameter("action");
        
        if (action == null) {
            action = "history";
        }

        switch (action) {
            case "history":
                viewOrderHistory(request, response);
                break;
            case "detail":
                viewOrderDetail(request, response);
                break;
            case "checkout":
                showCheckout(request, response);
                break;
            default:
                viewOrderHistory(request, response);
                break;
        }
    }

    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        String action = request.getParameter("action");
        
        if (action == null) {
            action = "create";
        }

        switch (action) {
            case "create":
                createOrder(request, response);
                break;
            default:
                response.sendRedirect(request.getContextPath() + "/OrderController?action=history");
                break;
        }
    }

    private void viewOrderHistory(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        HttpSession session = request.getSession();
        String customerId = (String) session.getAttribute("customerId");
        
        if (customerId == null) {
            response.sendRedirect(request.getContextPath() + "/login.jsp");
            return;
        }
        
        ArrayList<Order> orders = orderDAO.getOrdersByCustomer(customerId);
        request.setAttribute("orders", orders);
        request.getRequestDispatcher("/order-history.jsp").forward(request, response);
    }

    private void showCheckout(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        HttpSession session = request.getSession();
        String customerId = (String) session.getAttribute("customerId");
        
        if (customerId == null) {
            response.sendRedirect(request.getContextPath() + "/login.jsp");
            return;
        }
        
        Customer customer = customerDAO.getCustomerById(customerId);
        
        String productId = request.getParameter("productId");
        if (productId != null && !productId.isEmpty()) {
            cartItemDAO.addToCart(customerId, productId, 1);
        }
        
        ArrayList<CartItem> cartItems = cartItemDAO.getCartItemsByCustomer(customerId);
        ArrayList<Product> cartProducts = new ArrayList<>();
        double total = 0;
        
        for (CartItem item : cartItems) {
            Product product = productDAO.getProductById(item.getProductId());
            if (product != null) {
                cartProducts.add(product);
                total += product.getPrice() * item.getQuantity();
            }
        }
        
        request.setAttribute("customer", customer);
        request.setAttribute("cartItems", cartItems);
        request.setAttribute("cartProducts", cartProducts);
        request.setAttribute("cartTotal", total);
        request.getRequestDispatcher("/order-now.jsp").forward(request, response);
    }

    private void viewOrderDetail(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        String orderId = request.getParameter("id");
        
        if (orderId != null) {
            Order order = orderDAO.getOrderById(orderId);
            ArrayList<OrderItem> orderItems = orderItemDAO.getOrderItemsByOrder(orderId);
            
            request.setAttribute("order", order);
            request.setAttribute("orderItems", orderItems);
        }
        
        request.getRequestDispatcher("/order-history.jsp").forward(request, response);
    }

    private void createOrder(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        HttpSession session = request.getSession();
        String customerId = (String) session.getAttribute("customerId");
        
        if (customerId == null) {
            response.sendRedirect(request.getContextPath() + "/login.jsp");
            return;
        }
        
        String paymentMethod = request.getParameter("paymentMethod");
        if (paymentMethod == null || paymentMethod.isEmpty()) {
            paymentMethod = "cod";
        }
        
        ArrayList<CartItem> cartItems = cartItemDAO.getCartItemsByCustomer(customerId);
        if (cartItems.isEmpty()) {
            response.sendRedirect(request.getContextPath() + "/cart.jsp");
            return;
        }
        
        double totalCost = 0;
        for (CartItem item : cartItems) {
            Product product = productDAO.getProductById(item.getProductId());
            if (product != null) {
                totalCost += product.getPrice() * item.getQuantity();
            }
        }
        
        String paymentId = paymentDAO.createPayment(totalCost, paymentMethod, "Order payment");
        if (paymentId == null) {
            request.setAttribute("error", "Payment processing failed");
            response.sendRedirect(request.getContextPath() + "/cart.jsp");
            return;
        }
        
        String orderId = orderDAO.createOrder(customerId, totalCost, paymentId);
        if (orderId != null) {
            for (CartItem item : cartItems) {
                Product product = productDAO.getProductById(item.getProductId());
                if (product != null) {
                    orderItemDAO.addOrderItem(orderId, item.getProductId(), item.getQuantity(), product.getPrice());
                }
            }
            
            cartItemDAO.clearCart(customerId);
            
            session.setAttribute("lastOrderId", orderId);
            response.sendRedirect(request.getContextPath() + "/OrderController?action=detail&id=" + orderId);
        } else {
            request.setAttribute("error", "Order creation failed");
            response.sendRedirect(request.getContextPath() + "/cart.jsp");
        }
    }
}
