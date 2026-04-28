package np.nifty.controller;

import java.io.IOException;
import java.util.ArrayList;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import np.nifty.dao.CategoryDAO;
import np.nifty.model.Category;

@WebServlet("/CategoryController")
public class CategoryController extends HttpServlet {
    private static final long serialVersionUID = 1L;
    private CategoryDAO categoryDAO;

    public CategoryController() {
        super();
        categoryDAO = new CategoryDAO();
    }

    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        String action = request.getParameter("action");
        
        if (action == null) {
            action = "list";
        }

        switch (action) {
            case "list":
                listCategories(request, response);
                break;
            case "detail":
                getCategoryDetail(request, response);
                break;
            default:
                listCategories(request, response);
                break;
        }
    }

    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        response.sendError(HttpServletResponse.SC_METHOD_NOT_ALLOWED);
    }

    private void listCategories(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        ArrayList<Category> categories = categoryDAO.getCategories();
        request.setAttribute("categories", categories);
        request.getRequestDispatcher("/products.jsp").forward(request, response);
    }

    private void getCategoryDetail(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        String slug = request.getParameter("slug");
        
        if (slug != null) {
            Category category = categoryDAO.getCategoryBySlug(slug);
            request.setAttribute("category", category);
        }
        
        request.getRequestDispatcher("/products.jsp").forward(request, response);
    }
}
