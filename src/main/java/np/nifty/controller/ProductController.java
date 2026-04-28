package np.nifty.controller;

import java.io.IOException;
import java.util.ArrayList;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import np.nifty.dao.ProductDAO;
import np.nifty.dao.CategoryDAO;
import np.nifty.model.Product;
import np.nifty.model.Category;

@WebServlet("/ProductController")
public class ProductController extends HttpServlet {
    private static final long serialVersionUID = 1L;
    private ProductDAO productDAO;
    private CategoryDAO categoryDAO;

    public ProductController() {
        super();
        productDAO = new ProductDAO();
        categoryDAO = new CategoryDAO();
    }

    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        String action = request.getParameter("action");
        
        if (action == null) {
            action = "list";
        }

        switch (action) {
            case "list":
                listProducts(request, response);
                break;
            case "detail":
                getProductDetail(request, response);
                break;
            case "category":
                getProductsByCategory(request, response);
                break;
            default:
                listProducts(request, response);
                break;
        }
    }

    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        response.sendRedirect(request.getContextPath() + "/products.jsp");
    }

    private void listProducts(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        ArrayList<Product> products = productDAO.getProducts();
        ArrayList<Category> categories = categoryDAO.getCategories();
        
        request.setAttribute("products", products);
        request.setAttribute("categories", categories);
        request.getRequestDispatcher("/products.jsp").forward(request, response);
    }

    private void getProductDetail(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        String productId = request.getParameter("id");
        
        if (productId != null) {
            Product product = productDAO.getProductById(productId);
            request.setAttribute("product", product);
        }
        
        request.getRequestDispatcher("/product-detail.jsp").forward(request, response);
    }

    private void getProductsByCategory(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        String categoryId = request.getParameter("categoryId");
        
        ArrayList<Product> products;
        ArrayList<Category> categories = categoryDAO.getCategories();
        
        if (categoryId != null && !categoryId.isEmpty()) {
            products = productDAO.getProductsByCategory(categoryId);
        } else {
            products = productDAO.getProducts();
        }
        
        request.setAttribute("products", products);
        request.setAttribute("categories", categories);
        request.setAttribute("selectedCategory", categoryId);
        request.getRequestDispatcher("/products.jsp").forward(request, response);
    }
}
