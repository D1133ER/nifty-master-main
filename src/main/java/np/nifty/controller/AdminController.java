package np.nifty.controller;

import java.io.IOException;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

import np.nifty.dao.AdminDAO;
import np.nifty.dao.OrderDAO;
import np.nifty.dao.ProductDAO;
import np.nifty.dao.CustomerDAO;
import np.nifty.dao.CategoryDAO;
import np.nifty.model.Admin;
import np.nifty.model.Order;
import np.nifty.model.Product;
import np.nifty.model.Customer;
import np.nifty.model.Category;
import java.util.ArrayList;
import java.util.Map;
import java.util.HashMap;

@WebServlet("/AdminController")
public class AdminController extends HttpServlet {
    private static final long serialVersionUID = 1L;
    private AdminDAO adminDAO;
    private OrderDAO orderDAO;

    public AdminController() {
        super();
        adminDAO = new AdminDAO();
        orderDAO = new OrderDAO();
        productDAO = new ProductDAO();
        customerDAO = new CustomerDAO();
        categoryDAO = new CategoryDAO();
    }

    private ProductDAO productDAO;
    private CustomerDAO customerDAO;
    private CategoryDAO categoryDAO;

    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        String action = request.getParameter("action");
        
        if (action == null) {
            action = "login";
        }

        switch (action) {
            case "dashboard":
                showDashboard(request, response);
                break;
            case "logout":
                logout(request, response);
                break;
            default:
                showLoginForm(request, response);
                break;
        }
    }

    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        String action = request.getParameter("action");
        
        if (action == null) {
            action = "login";
        }

        switch (action) {
            case "login":
                login(request, response);
                break;
            case "updateStatus":
                updateOrderStatus(request, response);
                break;
            default:
                response.sendRedirect(request.getContextPath() + "/admin/login.jsp");
                break;
        }
    }

    private void showLoginForm(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        request.getRequestDispatcher("/admin/login.jsp").forward(request, response);
    }

    private void showDashboard(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        HttpSession session = request.getSession();
        Admin admin = (Admin) session.getAttribute("admin");
        if (admin == null) {
            response.sendRedirect(request.getContextPath() + "/AdminController?action=login");
            return;
        }

        ArrayList<Order> orders = orderDAO.getOrders();
        ArrayList<Product> products = productDAO.getProducts();
        ArrayList<Customer> customers = customerDAO.getCustomers();
        ArrayList<Category> categories = categoryDAO.getCategories();

        int pendingOrders = 0;
        double totalRevenue = 0;
        for (Order o : orders) {
            if ("pending".equals(o.getStatus())) pendingOrders++;
            totalRevenue += o.getTotalCost();
        }

        Map<String, String> customerNames = new HashMap<>();
        for (Order o : orders) {
            Customer c = customerDAO.getCustomerById(o.getCustomerId());
            if (c != null) {
                customerNames.put(o.getId(), c.getFirst_name() + " " + c.getLast_name());
            } else {
                customerNames.put(o.getId(), "Unknown");
            }
        }

        request.setAttribute("orders", orders);
        request.setAttribute("products", products);
        request.setAttribute("customers", customers);
        request.setAttribute("categories", categories);
        request.setAttribute("pendingOrders", pendingOrders);
        request.setAttribute("totalRevenue", totalRevenue);
        request.setAttribute("customerNames", customerNames);

        request.getRequestDispatcher("/admin/dashboard.jsp").forward(request, response);
    }

    private void login(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        String username = request.getParameter("username");
        String password = request.getParameter("password");

        if (username == null || password == null || username.isEmpty() || password.isEmpty()) {
            request.setAttribute("error", "Username and password are required");
            request.getRequestDispatcher("/admin/login.jsp").forward(request, response);
            return;
        }

        Admin admin = adminDAO.login(username, password);
        
        if (admin != null) {
            HttpSession session = request.getSession();
            session.setAttribute("admin", admin);
            session.setAttribute("adminId", admin.getId());
            response.sendRedirect(request.getContextPath() + "/AdminController?action=dashboard");
        } else {
            request.setAttribute("error", "Invalid username or password");
            request.getRequestDispatcher("/admin/login.jsp").forward(request, response);
        }
    }

    private void updateOrderStatus(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        Admin admin = (Admin) request.getSession().getAttribute("admin");
        if (admin == null) {
            response.sendError(HttpServletResponse.SC_UNAUTHORIZED);
            return;
        }

        String orderId = request.getParameter("orderId");
        String status = request.getParameter("status");

        if (orderId != null && status != null) {
            orderDAO.updateOrderStatus(orderId, status);
        }
    }

    private void logout(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        HttpSession session = request.getSession(false);
        if (session != null) {
            session.invalidate();
        }
        response.sendRedirect(request.getContextPath() + "/AdminController?action=login");
    }

}
