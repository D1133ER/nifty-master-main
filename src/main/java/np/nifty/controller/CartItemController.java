package np.nifty.controller;

import java.io.IOException;
import java.util.ArrayList;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

import np.nifty.dao.CartItemDAO;
import np.nifty.dao.ProductDAO;
import np.nifty.model.CartItem;
import np.nifty.model.Product;

@WebServlet("/CartItemController")
public class CartItemController extends HttpServlet {
    private static final long serialVersionUID = 1L;
    private CartItemDAO cartItemDAO;
    private ProductDAO productDAO;

    public CartItemController() {
        super();
        cartItemDAO = new CartItemDAO();
        productDAO = new ProductDAO();
    }

    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        String action = request.getParameter("action");
        
        if (action == null) {
            action = "view";
        }

        switch (action) {
            case "view":
                viewCart(request, response);
                break;
            case "clear":
                clearCart(request, response);
                break;
            default:
                viewCart(request, response);
                break;
        }
    }

    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        String action = request.getParameter("action");
        
        if (action == null) {
            action = "add";
        }

        switch (action) {
            case "add":
                addToCart(request, response);
                break;
            case "update":
                updateCart(request, response);
                break;
            case "remove":
                removeFromCart(request, response);
                break;
            default:
                response.sendRedirect(request.getContextPath() + "/cart.jsp");
                break;
        }
    }

    private void viewCart(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        HttpSession session = request.getSession();
        String customerId = (String) session.getAttribute("customerId");
        
        if (customerId == null) {
            response.sendRedirect(request.getContextPath() + "/login.jsp");
            return;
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
        
        request.setAttribute("cartItems", cartItems);
        request.setAttribute("cartProducts", cartProducts);
        request.setAttribute("cartTotal", total);
        request.getRequestDispatcher("/cart.jsp").forward(request, response);
    }

    private void addToCart(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        HttpSession session = request.getSession();
        String customerId = (String) session.getAttribute("customerId");
        
        if (customerId == null) {
            response.sendRedirect(request.getContextPath() + "/login.jsp");
            return;
        }
        
        String productId = request.getParameter("productId");
        String quantityStr = request.getParameter("quantity");
        int quantity = 1;
        
        if (quantityStr != null && !quantityStr.isEmpty()) {
            try {
                quantity = Integer.parseInt(quantityStr);
            } catch (NumberFormatException e) {
                quantity = 1;
            }
        }
        
        if (productId != null && !productId.isEmpty()) {
            cartItemDAO.addToCart(customerId, productId, quantity);
        }
        
        response.sendRedirect(request.getContextPath() + "/cart.jsp");
    }

    private void updateCart(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        String itemId = request.getParameter("itemId");
        String quantityStr = request.getParameter("quantity");
        
        if (itemId != null && quantityStr != null) {
            try {
                int quantity = Integer.parseInt(quantityStr);
                if (quantity > 0) {
                    cartItemDAO.updateQuantity(itemId, quantity);
                } else {
                    cartItemDAO.removeCartItem(itemId);
                }
            } catch (NumberFormatException e) {
                // Invalid quantity
            }
        }
        
        response.sendRedirect(request.getContextPath() + "/cart.jsp");
    }

    private void removeFromCart(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        String itemId = request.getParameter("itemId");
        
        if (itemId != null) {
            cartItemDAO.removeCartItem(itemId);
        }
        
        response.sendRedirect(request.getContextPath() + "/cart.jsp");
    }

    private void clearCart(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        HttpSession session = request.getSession();
        String customerId = (String) session.getAttribute("customerId");
        
        if (customerId != null) {
            cartItemDAO.clearCart(customerId);
        }
        
        response.sendRedirect(request.getContextPath() + "/cart.jsp");
    }
}
