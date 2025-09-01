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
    <title>Delete Customer Confirmation</title>
    <style>
        body { font-family: Arial, sans-serif; margin: 0; padding: 0; background-color: #f8f9fa; }
        .header { background-color: #343a40; color: white; padding: 15px 20px; }
        .header h1 { margin: 0; }
        .container { max-width: 500px; margin: 50px auto; background: white; padding: 30px; border-radius: 10px; box-shadow: 0 0 10px rgba(0,0,0,0.1); text-align: center; }
        .customer-info { background-color: #f8f9fa; padding: 20px; border-radius: 5px; margin: 20px 0; text-align: left; }
        .btn { padding: 10px 20px; border: none; border-radius: 5px; cursor: pointer; margin: 10px; text-decoration: none; display: inline-block; }
        .btn-danger { background-color: #dc3545; color: white; }
        .btn-danger:hover { background-color: #c82333; }
        .btn-secondary { background-color: #6c757d; color: white; }
        .btn-secondary:hover { background-color: #545b62; }
        .warning { color: #dc3545; font-size: 18px; margin-bottom: 20px; }
    </style>
</head>
<body>
    <div class="header">
        <h1>Delete Customer</h1>
    </div>
    
    <div class="container">
        <div class="warning">⚠️ Are you sure you want to delete this customer?</div>
        
        <% if(customer != null) { %>
        <div class="customer-info">
            <strong>Customer Details:</strong><br>
           
            <strong>Name:</strong> <%= customer.getName() %><br>
            <strong>Email:</strong> <%= customer.getEmail() %><br>
            <strong>Phone:</strong> <%= customer.getPhone() %>
        </div>
        
        <p>This action cannot be undone!</p>
        
        <form action="DeleteCustomerServlet" method="post" style="display: inline;">
            <button type="submit" class="btn btn-danger">Yes, Delete Customer</button>
        </form>
        <% } %>
        
        <a href="AdminDashboardServlet" class="btn btn-secondary">Cancel</a>
    </div>
</body>
</html>