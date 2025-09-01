package com.shopping.servlet;

import com.shopping.dao.ProductDAO;
import com.shopping.model.Product;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.util.List;

@WebServlet("/products")
public class ProductServlet extends HttpServlet {
    private ProductDAO productDAO;
    
    @Override
    public void init() {
        productDAO = new ProductDAO();
    }
    
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        
        String action = request.getParameter("action");
        String categoryId = request.getParameter("categoryId");
        String productId = request.getParameter("productId");
        String search = request.getParameter("search");
        
        if ("view".equals(action) && productId != null) {
            // View single product
            viewProduct(request, response, Integer.parseInt(productId));
        } else if ("category".equals(action) && categoryId != null) {
            // View products by category
            viewProductsByCategory(request, response, Integer.parseInt(categoryId));
        } else if ("search".equals(action) && search != null) {
            // Search products
            searchProducts(request, response, search);
        } else {
            // View all products
            viewAllProducts(request, response);
        }
    }
    
    private void viewAllProducts(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        List<Product> products = productDAO.getAllProducts();
        request.setAttribute("products", products);
        request.setAttribute("pageTitle", "All Products");
        request.getRequestDispatcher("products.jsp").forward(request, response);
    }
    
    private void viewProduct(HttpServletRequest request, HttpServletResponse response, int productId) 
            throws ServletException, IOException {
        Product product = productDAO.getProductById(productId);
        if (product != null) {
            request.setAttribute("product", product);
            request.getRequestDispatcher("product.jsp").forward(request, response);
        } else {
            response.sendError(HttpServletResponse.SC_NOT_FOUND, "Product not found");
        }
    }
    
    private void viewProductsByCategory(HttpServletRequest request, HttpServletResponse response, int categoryId) 
            throws ServletException, IOException {
        List<Product> products = productDAO.getProductsByCategory(categoryId);
        request.setAttribute("products", products);
        request.setAttribute("pageTitle", "Category Products");
        request.setAttribute("categoryId", categoryId);
        request.getRequestDispatcher("products.jsp").forward(request, response);
    }
    
    private void searchProducts(HttpServletRequest request, HttpServletResponse response, String search) 
            throws ServletException, IOException {
        List<Product> products = productDAO.searchProducts(search);
        request.setAttribute("products", products);
        request.setAttribute("pageTitle", "Search Results for: " + search);
        request.setAttribute("searchQuery", search);
        request.getRequestDispatcher("products.jsp").forward(request, response);
    }
}