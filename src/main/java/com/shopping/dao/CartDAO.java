package com.shopping.dao;

import com.shopping.model.CartItem;
import com.shopping.util.DatabaseConnection;

import java.sql.*;
import java.util.ArrayList;
import java.util.List;
import java.util.logging.Logger;
import java.util.logging.Level;

public class CartDAO {
    
    private static final Logger logger = Logger.getLogger(CartDAO.class.getName());
    
    // Add item to cart with enhanced error handling and logging
    public boolean addToCart(CartItem cartItem) {
        // Validate input
        if (cartItem == null) {
            logger.severe("CartItem is null");
            return false;
        }
        
        if (cartItem.getUserId() <= 0 || cartItem.getProductId() <= 0 || cartItem.getQuantity() <= 0) {
            logger.severe("Invalid CartItem data: userId=" + cartItem.getUserId() + 
                         ", productId=" + cartItem.getProductId() + 
                         ", quantity=" + cartItem.getQuantity());
            return false;
        }
        
        logger.info("Adding to cart: userId=" + cartItem.getUserId() + 
                   ", productId=" + cartItem.getProductId() + 
                   ", quantity=" + cartItem.getQuantity());
        
        try {
            // First check if item already exists in cart
            if (isItemInCart(cartItem.getUserId(), cartItem.getProductId())) {
                logger.info("Item already exists in cart, updating quantity");
                // If exists, update quantity
                int currentQty = getCurrentQuantity(cartItem.getUserId(), cartItem.getProductId());
                int newQty = currentQty + cartItem.getQuantity();
                return updateCartItemQuantity(cartItem.getUserId(), cartItem.getProductId(), newQty);
            } else {
                // If not exists, add new item
                logger.info("Adding new item to cart");
                String sql = "INSERT INTO cart (user_id, product_id, quantity) VALUES (?, ?, ?)";
                
                try (Connection conn = DatabaseConnection.getConnection()) {
                    if (conn == null) {
                        logger.severe("Database connection is null");
                        return false;
                    }
                    
                    try (PreparedStatement pstmt = conn.prepareStatement(sql)) {
                        pstmt.setInt(1, cartItem.getUserId());
                        pstmt.setInt(2, cartItem.getProductId());
                        pstmt.setInt(3, cartItem.getQuantity());
                        
                        int result = pstmt.executeUpdate();
                        boolean success = result > 0;
                        
                        if (success) {
                            logger.info("Successfully added item to cart");
                        } else {
                            logger.warning("No rows affected when adding to cart");
                        }
                        
                        return success;
                    }
                } catch (SQLException e) {
                    logger.log(Level.SEVERE, "SQL Error in addToCart: " + e.getMessage(), e);
                    return false;
                }
            }
        } catch (Exception e) {
            logger.log(Level.SEVERE, "Unexpected error in addToCart: " + e.getMessage(), e);
            return false;
        }
    }
    
    // Get all cart items for a user
    public List<CartItem> getCartItems(int userId) {
        List<CartItem> cartItems = new ArrayList<>();
        
        if (userId <= 0) {
            logger.warning("Invalid userId: " + userId);
            return cartItems;
        }
        
        String sql = "SELECT c.*, p.product_name, p.price, p.image_url FROM cart c " +
                    "JOIN products p ON c.product_id = p.product_id WHERE c.user_id = ?";
        
        try (Connection conn = DatabaseConnection.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql)) {
            
            pstmt.setInt(1, userId);
            ResultSet rs = pstmt.executeQuery();
            
            while (rs.next()) {
                CartItem cartItem = new CartItem();
                cartItem.setCartId(rs.getInt("cart_id"));
                cartItem.setUserId(rs.getInt("user_id"));
                cartItem.setProductId(rs.getInt("product_id"));
                cartItem.setQuantity(rs.getInt("quantity"));
                cartItem.setAddedAt(rs.getTimestamp("added_at"));
                cartItem.setProductName(rs.getString("product_name"));
                cartItem.setPrice(rs.getBigDecimal("price"));
                cartItem.setImageUrl(rs.getString("image_url"));
                cartItems.add(cartItem);
            }
            
            logger.info("Retrieved " + cartItems.size() + " cart items for user " + userId);
            
        } catch (SQLException e) {
            logger.log(Level.SEVERE, "SQL Error in getCartItems: " + e.getMessage(), e);
        }
        
        return cartItems;
    }
    
    // Update cart item quantity
    public boolean updateCartItemQuantity(int userId, int productId, int newQuantity) {
        if (newQuantity <= 0) {
            logger.info("New quantity is 0 or negative, removing item from cart");
            return removeFromCart(userId, productId);
        }
        
        String sql = "UPDATE cart SET quantity = ? WHERE user_id = ? AND product_id = ?";
        
        try (Connection conn = DatabaseConnection.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql)) {
            
            pstmt.setInt(1, newQuantity);
            pstmt.setInt(2, userId);
            pstmt.setInt(3, productId);
            
            int result = pstmt.executeUpdate();
            boolean success = result > 0;
            
            if (success) {
                logger.info("Updated cart item quantity: userId=" + userId + 
                           ", productId=" + productId + ", newQuantity=" + newQuantity);
            } else {
                logger.warning("No rows updated for cart item: userId=" + userId + 
                              ", productId=" + productId);
            }
            
            return success;
            
        } catch (SQLException e) {
            logger.log(Level.SEVERE, "SQL Error in updateCartItemQuantity: " + e.getMessage(), e);
            return false;
        }
    }
    
    // Remove item from cart
    public boolean removeFromCart(int userId, int productId) {
        String sql = "DELETE FROM cart WHERE user_id = ? AND product_id = ?";
        
        try (Connection conn = DatabaseConnection.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql)) {
            
            pstmt.setInt(1, userId);
            pstmt.setInt(2, productId);
            
            int result = pstmt.executeUpdate();
            boolean success = result > 0;
            
            if (success) {
                logger.info("Removed item from cart: userId=" + userId + ", productId=" + productId);
            } else {
                logger.warning("No item found to remove: userId=" + userId + ", productId=" + productId);
            }
            
            return success;
            
        } catch (SQLException e) {
            logger.log(Level.SEVERE, "SQL Error in removeFromCart: " + e.getMessage(), e);
            return false;
        }
    }
    
    // Clear entire cart for user
    public boolean clearCart(int userId) {
        String sql = "DELETE FROM cart WHERE user_id = ?";
        
        try (Connection conn = DatabaseConnection.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql)) {
            
            pstmt.setInt(1, userId);
            int result = pstmt.executeUpdate();
            boolean success = result > 0;
            
            if (success) {
                logger.info("Cleared cart for user: " + userId + ", removed " + result + " items");
            } else {
                logger.info("No items to clear for user: " + userId);
            }
            
            return success;
            
        } catch (SQLException e) {
            logger.log(Level.SEVERE, "SQL Error in clearCart: " + e.getMessage(), e);
            return false;
        }
    }
    
    // Get cart item count for user
    public int getCartItemCount(int userId) {
        String sql = "SELECT SUM(quantity) FROM cart WHERE user_id = ?";
        
        try (Connection conn = DatabaseConnection.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql)) {
            
            pstmt.setInt(1, userId);
            ResultSet rs = pstmt.executeQuery();
            
            if (rs.next()) {
                int count = rs.getInt(1);
                logger.info("Cart item count for user " + userId + ": " + count);
                return count;
            }
            
        } catch (SQLException e) {
            logger.log(Level.SEVERE, "SQL Error in getCartItemCount: " + e.getMessage(), e);
        }
        
        return 0;
    }
    
    // Check if item is already in cart
    private boolean isItemInCart(int userId, int productId) {
        String sql = "SELECT COUNT(*) FROM cart WHERE user_id = ? AND product_id = ?";
        
        try (Connection conn = DatabaseConnection.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql)) {
            
            pstmt.setInt(1, userId);
            pstmt.setInt(2, productId);
            ResultSet rs = pstmt.executeQuery();
            
            if (rs.next()) {
                boolean exists = rs.getInt(1) > 0;
                logger.info("Item in cart check: userId=" + userId + 
                           ", productId=" + productId + ", exists=" + exists);
                return exists;
            }
            
        } catch (SQLException e) {
            logger.log(Level.SEVERE, "SQL Error in isItemInCart: " + e.getMessage(), e);
        }
        
        return false;
    }
    
    // Get current quantity of item in cart
    private int getCurrentQuantity(int userId, int productId) {
        String sql = "SELECT quantity FROM cart WHERE user_id = ? AND product_id = ?";
        
        try (Connection conn = DatabaseConnection.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql)) {
            
            pstmt.setInt(1, userId);
            pstmt.setInt(2, productId);
            ResultSet rs = pstmt.executeQuery();
            
            if (rs.next()) {
                int quantity = rs.getInt("quantity");
                logger.info("Current quantity: userId=" + userId + 
                           ", productId=" + productId + ", quantity=" + quantity);
                return quantity;
            }
            
        } catch (SQLException e) {
            logger.log(Level.SEVERE, "SQL Error in getCurrentQuantity: " + e.getMessage(), e);
        }
        
        return 0;
    }
    
    // Debug method to test database connection
    public boolean testConnection() {
        try (Connection conn = DatabaseConnection.getConnection()) {
            if (conn != null && !conn.isClosed()) {
                logger.info("Database connection test successful");
                return true;
            } else {
                logger.severe("Database connection test failed - connection is null or closed");
                return false;
            }
        } catch (SQLException e) {
            logger.log(Level.SEVERE, "Database connection test failed: " + e.getMessage(), e);
            return false;
        }
    }
    
    // Debug method to check if tables exist
    public boolean checkTablesExist() {
        try (Connection conn = DatabaseConnection.getConnection()) {
            DatabaseMetaData meta = conn.getMetaData();
            
            // Check cart table
            ResultSet cartTable = meta.getTables(null, null, "cart", new String[]{"TABLE"});
            boolean cartExists = cartTable.next();
            logger.info("Cart table exists: " + cartExists);
            
            // Check products table
            ResultSet productsTable = meta.getTables(null, null, "products", new String[]{"TABLE"});
            boolean productsExists = productsTable.next();
            logger.info("Products table exists: " + productsExists);
            
            return cartExists && productsExists;
            
        } catch (SQLException e) {
            logger.log(Level.SEVERE, "Error checking tables: " + e.getMessage(), e);
            return false;
        }
    }
}