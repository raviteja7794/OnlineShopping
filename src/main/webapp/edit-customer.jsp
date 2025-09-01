<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="com.shopping.model.Customer" %>
<%
    // Check if admin is logged in
    if(session.getAttribute("adminUser") == null) {
        response.sendRedirect("admin-login.jsp");
        return;
    }
    
    Customer customer = (Customer) request.getAttribute("customer");
%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Edit Customer</title>
    <style>
        body { font-family: Arial, sans-serif; margin: 0; padding: 0; background-color: #f8f9fa; }
        .header { background-color: #343a40; color: white; padding: 15px 20px; }
        .header h1 { margin: 0; }
        .container { max-width: 600px; margin: 20px auto; background: white; padding: 30px; border-radius: 10px; box-shadow: 0 0 10px rgba(0,0,0,0.1); }
        .form-group { margin-bottom: 20px; }
        label { display: block; margin-bottom: 5px; font-weight: bold; }
        input[type="text"], input[type="email"], textarea { width: 100%; padding: 10px; border: 1px solid #ddd; border-radius: 5px; box-sizing: border-box; }
        textarea { height: 80px; resize: vertical; }
        .btn { padding: 10px 20px; border: none; border-radius: 5px; cursor: pointer; margin-right: 10px; }
        .btn-primary { background-color: #007bff; color: white; }
        .btn-primary:hover { background-color: #0056b3; }
        .btn-secondary { background-color: #6c757d; color: white; text-decoration: none; display: inline-block; }
        .btn-secondary:hover { background-color: #545b62; }
        .success { color: green; margin-bottom: 15px; }
        .error { color: red; margin-bottom: 15px; }
    </style>
</head>
<body>
    <div class="header">
        <h1>Edit Customer</h1>
    </div>
    
    <div class="container">
        <% if(request.getParameter("success") != null) { %>
            <div class="success">Customer updated successfully!</div>
        <% } %>
        
        <% if(request.getParameter("error") != null) { %>
            <div class="error">Error updating customer. Please try again.</div>
        <% } %>
        
        <form action="UpdateCustomerServlet" method="post">
           
            
            <div class="form-group">
                <label for="name">Name:</label>
                <input type="text" id="name" name="name" value="<%= customer != null ? customer.getName() : "" %>" required>
            </div>
            
            <div class="form-group">
                <label for="email">Email:</label>
                <input type="email" id="email" name="email" value="<%= customer != null ? customer.getEmail() : "" %>" required>
            </div>
            
            <div class="form-group">
                <label for="phone">Phone:</label>
                <input type="text" id="phone" name="phone" value="<%= customer != null ? customer.getPhone() : "" %>" required>
            </div>
            
            <div class="form-group">
                <label for="address">Address:</label>
                <textarea id="address" name="address" required><%= customer != null ? customer.getAddress() : "" %></textarea>
            </div>
            
            <button type="submit" class="btn btn-primary">Update Customer</button>
            <a href="AdminDashboardServlet" class="btn btn-secondary">Cancel</a>
        </form>
    </div>
</body>
</html>