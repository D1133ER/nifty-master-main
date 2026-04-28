package np.nifty.controller;

import java.io.IOException;
import java.util.ArrayList;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import np.nifty.dao.OrderItemDAO;
import np.nifty.dao.ProductDAO;
import np.nifty.model.OrderItem;
import np.nifty.model.Product;

@WebServlet("/OrderItemController")
public class OrderItemController extends HttpServlet {
    private static final long serialVersionUID = 1L;
    private OrderItemDAO orderItemDAO;
    private ProductDAO productDAO;

    public OrderItemController() {
        super();
        orderItemDAO = new OrderItemDAO();
        productDAO = new ProductDAO();
    }

    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        String action = request.getParameter("action");
        
        if (action == null) {
            action = "list";
        }

        switch (action) {
            case "list":
                listOrderItems(request, response);
                break;
            default:
                listOrderItems(request, response);
                break;
        }
    }

    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        response.sendError(HttpServletResponse.SC_METHOD_NOT_ALLOWED);
    }

    private void listOrderItems(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        String orderId = request.getParameter("orderId");
        
        if (orderId != null) {
            ArrayList<OrderItem> orderItems = orderItemDAO.getOrderItemsByOrder(orderId);
            ArrayList<Product> products = new ArrayList<>();
            
            for (OrderItem item : orderItems) {
                Product product = productDAO.getProductById(item.getProductId());
                if (product != null) {
                    products.add(product);
                }
            }
            
            request.setAttribute("orderItems", orderItems);
            request.setAttribute("products", products);
        }
    }
}
