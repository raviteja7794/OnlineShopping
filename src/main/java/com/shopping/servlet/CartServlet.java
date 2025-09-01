package com.shopping.servlet;

import com.shopping.dao.CartDAO;
import com.shopping.dao.ProductDAO;
import com.shopping.model.CartItem;
import com.shopping.model.Product;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;
import java.io.IOException;
import java.math.BigDecimal;
import java.util.List;

@WebServlet("/cart")
public class CartServlet extends HttpServlet {
    private CartDAO cartDAO;
    private ProductDAO productDAO;
    
    @Override
    public void init() {
        cartDAO = new CartDAO();
        productDAO = new ProductDAO();
    }
    
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        
        HttpSession session = request.getSession();
        Integer userId = (Integer) session.getAttribute("userId");
        
        if (userId == null) {
            response.sendRedirect(request.getContextPath() + "login.jsp");
            return;
        }
        
        String action = request.getParameter("action");
        
        if ("remove".equals(action)) {
            removeFromCart(request, response, userId);
        } else {
            viewCart(request, response, userId);
        }
    }
    
    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        
        HttpSession session = request.getSession();
        Integer userId = (Integer) session.getAttribute("userId");
        
        if (userId == null) {
            response.sendRedirect(request.getContextPath() + "login.jsp");
            return;
        }
        
        String action = request.getParameter("action");
        
        if ("add".equals(action)) {
            addToCart(request, response, userId);
        } else if ("update".equals(action)) {
            updateCart(request, response, userId);
        } else if ("clear".equals(action)) {
            clearCart(request, response, userId);
        }
    }
    
    private void viewCart(HttpServletRequest request, HttpServletResponse response, int userId) 
            throws ServletException, IOException {
        List<CartItem> cartItems = cartDAO.getCartItems(userId);
        
        // Calculate total
        BigDecimal total = BigDecimal.ZERO;
        for (CartItem item : cartItems) {
            total = total.add(item.getTotalPrice());
        }
        
        request.setAttribute("cartItems", cartItems);
        request.setAttribute("cartTotal", total);
        request.setAttribute("cartItemCount", cartItems.size());
        
        request.getRequestDispatcher("cart.jsp").forward(request, response);
    }
    
    private void addToCart(HttpServletRequest request, HttpServletResponse response, int userId) 
            throws ServletException, IOException {
        
        String productIdStr = request.getParameter("productId");
        String quantityStr = request.getParameter("quantity");
        
        if (productIdStr == null || quantityStr == null) {
            response.sendError(HttpServletResponse.SC_BAD_REQUEST, "Missing parameters");
            return;
        }
        
        try {
            int productId = Integer.parseInt(productIdStr);
            int quantity = Integer.parseInt(quantityStr);
            
            // Validate product exists and has sufficient stock
            Product product = productDAO.getProductById(productId);
            if (product == null) {
                response.sendError(HttpServletResponse.SC_NOT_FOUND, "Product not found");
                return;
            }
            
            if (product.getStockQuantity() < quantity) {
                request.setAttribute("error", "Insufficient stock available");
                request.setAttribute("product", product);
                request.getRequestDispatcher("products.jsp").forward(request, response);
                return;
            }
            
            // Add to cart
            CartItem cartItem = new CartItem(userId, productId, quantity);
            if (cartDAO.addToCart(cartItem)) {
                response.sendRedirect(request.getContextPath() + "cart.jsp");
            } else {
                request.setAttribute("error", "Failed to add product to cart");
                request.setAttribute("product", product);
                request.getRequestDispatcher("products.jsp").forward(request, response);
            }
            
        } catch (NumberFormatException e) {
            response.sendError(HttpServletResponse.SC_BAD_REQUEST, "Invalid parameters");
        }
    }
    
    private void updateCart(HttpServletRequest request, HttpServletResponse response, int userId) 
            throws ServletException, IOException {
        
        String productIdStr = request.getParameter("productId");
        String quantityStr = request.getParameter("quantity");
        
        if (productIdStr == null || quantityStr == null) {
            response.sendError(HttpServletResponse.SC_BAD_REQUEST, "Missing parameters");
            return;
        }
        
        try {
            int productId = Integer.parseInt(productIdStr);
            int quantity = Integer.parseInt(quantityStr);
            
            if (quantity <= 0) {
                cartDAO.removeFromCart(userId, productId);
            } else {
                // Validate stock
                Product product = productDAO.getProductById(productId);
                if (product != null && product.getStockQuantity() >= quantity) {
                    cartDAO.updateCartItemQuantity(userId, productId, quantity);
                }
            }
            
            response.sendRedirect(request.getContextPath() + "cart.jsp");
            
        } catch (NumberFormatException e) {
            response.sendError(HttpServletResponse.SC_BAD_REQUEST, "Invalid parameters");
        }
    }
    
    private void removeFromCart(HttpServletRequest request, HttpServletResponse response, int userId) 
            throws ServletException, IOException {
        
        String productIdStr = request.getParameter("productId");
        
        if (productIdStr == null) {
            response.sendError(HttpServletResponse.SC_BAD_REQUEST, "Missing product ID");
            return;
        }
        
        try {
            int productId = Integer.parseInt(productIdStr);
            cartDAO.removeFromCart(userId, productId);
            response.sendRedirect(request.getContextPath() + "cart.jsp");
            
        } catch (NumberFormatException e) {
            response.sendError(HttpServletResponse.SC_BAD_REQUEST, "Invalid product ID");
        }
    }
    
    private void clearCart(HttpServletRequest request, HttpServletResponse response, int userId) 
            throws ServletException, IOException {
        cartDAO.clearCart(userId);
        response.sendRedirect(request.getContextPath() + "cart.jsp");
    }
}