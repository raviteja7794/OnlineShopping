package com.shopping.servlet;


import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

import com.shopping.dao.CustomerDAO;
import com.shopping.model.Customer;

import java.io.IOException;
import java.sql.SQLException;
import java.util.List;

@WebServlet("/CustomerManagementServlet")
public class CustomerManagementServlet extends HttpServlet {
    private CustomerDAO customerDAO = new CustomerDAO();
    
    protected void doGet(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        
        // Check admin authentication
        if (!isAdminLoggedIn(request)) {
            response.sendRedirect("admin-login.jsp");
            return;
        }
        
        String action = request.getParameter("action");
        
        try {
            switch (action != null ? action : "list") {
                case "list":
                    listCustomers(request, response);
                    break;
                case "view":
                    viewCustomer(request, response);
                    break;
                case "edit":
                    editCustomer(request, response);
                    break;
                case "delete":
                    deleteCustomer(request, response);
                    break;
                case "search":
                    searchCustomers(request, response);
                    break;
                default:
                    listCustomers(request, response);
                    break;
            }
        } catch (SQLException e) {
            e.printStackTrace();
            request.setAttribute("errorMessage", "Database error occurred!");
            request.getRequestDispatcher("register.jsp").forward(request, response);
        }
    }
    
    protected void doPost(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        
        // Check admin authentication
        if (!isAdminLoggedIn(request)) {
            response.sendRedirect("admin-login.jsp");
            return;
        }
        
        String action = request.getParameter("action");
        
        try {
            if ("update".equals(action)) {
                updateCustomer(request, response);
            }
        } catch (SQLException e) {
            e.printStackTrace();
            request.setAttribute("errorMessage", "Database error occurred!");
            request.getRequestDispatcher("register.jsp").forward(request, response);
        }
    }
    
    private void listCustomers(HttpServletRequest request, HttpServletResponse response) 
            throws SQLException, ServletException, IOException {
        
        List<Customer> customers = customerDAO.getAllCustomers();
        int totalCustomers = customerDAO.getTotalCustomers();
        int activeCustomers = customerDAO.getActiveCustomers();
        
        request.setAttribute("customers", customers);
        request.setAttribute("totalCustomers", totalCustomers);
        request.setAttribute("activeCustomers", activeCustomers);
        request.setAttribute("inactiveCustomers", totalCustomers - activeCustomers);
        
        request.getRequestDispatcher("register.jsp").forward(request, response);
    }
    
    private void viewCustomer(HttpServletRequest request, HttpServletResponse response) 
            throws SQLException, ServletException, IOException {
        
        int customerId = Integer.parseInt(request.getParameter("id"));
        Customer customer = customerDAO.getCustomerById(customerId);
        
        request.setAttribute("customer", customer);
        request.getRequestDispatcher("register.jsp").forward(request, response);
    }
    
    private void editCustomer(HttpServletRequest request, HttpServletResponse response) 
            throws SQLException, ServletException, IOException {
        
        int customerId = Integer.parseInt(request.getParameter("id"));
        Customer customer = customerDAO.getCustomerById(customerId);
        
        request.setAttribute("customer", customer);
        request.getRequestDispatcher("register.jsp").forward(request, response);
    }
    
    private void updateCustomer(HttpServletRequest request, HttpServletResponse response) 
            throws SQLException, ServletException, IOException {
        
        int customerId = Integer.parseInt(request.getParameter("customerId"));
        String name = request.getParameter("name");
        String email = request.getParameter("email");
        String phone = request.getParameter("phone");
        String address = request.getParameter("address");
        String status = request.getParameter("status");
        
        Customer customer = new Customer();
        customer.setCustomerId(customerId);
        customer.setName(name);
        customer.setEmail(email);
        customer.setPhone(phone);
        customer.setAddress(address);
        customer.setStatus(status);
        
        if (customerDAO.updateCustomer(customer)) {
            request.setAttribute("successMessage", "Customer updated successfully!");
        } else {
            request.setAttribute("errorMessage", "Failed to update customer!");
        }
        
        response.sendRedirect("CustomerManagementServlet?action=list");
    }
    
    private void deleteCustomer(HttpServletRequest request, HttpServletResponse response) 
            throws SQLException, ServletException, IOException {
        
        int customerId = Integer.parseInt(request.getParameter("id"));
        
        if (customerDAO.deleteCustomer(customerId)) {
            request.setAttribute("successMessage", "Customer deleted successfully!");
        } else {
            request.setAttribute("errorMessage", "Failed to delete customer!");
        }
        
        response.sendRedirect("CustomerManagementServlet?action=list");
    }
    
    private void searchCustomers(HttpServletRequest request, HttpServletResponse response) 
            throws SQLException, ServletException, IOException {
        
        String searchTerm = request.getParameter("searchTerm");
        List<Customer> customers = customerDAO.searchCustomers(searchTerm);
        
        int totalCustomers = customerDAO.getTotalCustomers();
        int activeCustomers = customerDAO.getActiveCustomers();
        
        request.setAttribute("customers", customers);
        request.setAttribute("totalCustomers", totalCustomers);
        request.setAttribute("activeCustomers", activeCustomers);
        request.setAttribute("inactiveCustomers", totalCustomers - activeCustomers);
        request.setAttribute("searchTerm", searchTerm);
        
        request.getRequestDispatcher("register.jsp").forward(request, response);
    }
    
    private boolean isAdminLoggedIn(HttpServletRequest request) {
        HttpSession session = request.getSession(false);
        return session != null && Boolean.TRUE.equals(session.getAttribute("adminLoggedIn"));
    }
}