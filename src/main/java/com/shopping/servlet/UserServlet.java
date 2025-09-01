package com.shopping.servlet;

import java.io.IOException;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;


@WebServlet({"/customerRegister"})
public class UserServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;

    public UserServlet() {
        super();
    }

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        
        String action = request.getServletPath();
       
        System.out.println("action"+ action);
        switch (action) {
            case "/customerLogin":
            case "/login":
                handleLogin(request, response);
                break;
            case "/customerRegister":
            case "/register":
                handleRegistration(request, response);
                break;
            default:
                response.sendRedirect("index.jsp");
                break;
        }
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        doGet(request, response);
    }

    
    private void handleLogin(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        
        String email = request.getParameter("email");
        String password = request.getParameter("password");
        
        // Basic validation
        if (email == null || email.trim().isEmpty() || 
            password == null || password.trim().isEmpty()) {
            
            request.setAttribute("loginStatus", "Please fill in all fields!");
            request.getRequestDispatcher("login.jsp").forward(request, response);
            return;
        }
        
        // TODO: Replace with actual database authentication
        // For demo purposes, using hardcoded credentials
        if (authenticateUser(email, password)) {
            // Successful login
            HttpSession session = request.getSession();
            session.setAttribute("userEmail", email);
            session.setAttribute("isLoggedIn", true);
            
            // Redirect to dashboard or home page
            response.sendRedirect("dashboard.jsp");
        } else {
            // Failed login
            request.setAttribute("loginStatus", "Invalid email or password!");
            request.getRequestDispatcher("login.jsp").forward(request, response);
        }
    }

    
    private void handleRegistration(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        
        String firstName = request.getParameter("firstName");
        String lastName = request.getParameter("lastName");
        String email = request.getParameter("email");
        String phone = request.getParameter("phone");
        String password = request.getParameter("password");
        String confirmPassword = request.getParameter("confirmPassword");
        String gender = request.getParameter("gender");
        String address = request.getParameter("address");
        
        // Validation
        if (isAnyFieldEmpty(firstName, lastName, email, phone, password, confirmPassword)) {
            request.setAttribute("registrationStatus", "Please fill in all required fields!");
            request.getRequestDispatcher("register.jsp").forward(request, response);
            return;
        }
        
        if (!password.equals(confirmPassword)) {
            request.setAttribute("registrationStatus", "Passwords do not match!");
            request.getRequestDispatcher("register.jsp").forward(request, response);
            return;
        }
        
        if (!isValidEmail(email)) {
            request.setAttribute("registrationStatus", "Please enter a valid email address!");
            request.getRequestDispatcher("register.jsp").forward(request, response);
            return;
        }
        
        // TODO: Replace with actual database insertion
        // For demo purposes, assuming registration is successful
        if (registerUser(firstName, lastName, email, phone, password, gender, address)) {
            request.setAttribute("registrationStatus", "Registration successful! Please login.");
            request.getRequestDispatcher("login.jsp").forward(request, response);
        } else {
            request.setAttribute("registrationStatus", "Registration failed! Email might already exist.");
            request.getRequestDispatcher("register.jsp").forward(request, response);
        }
    }

    /**
     * Authenticate user credentials
     * TODO: Replace with actual database query
     */
    private boolean authenticateUser(String email, String password) {
        // Demo authentication - replace with database query
        // For testing purposes, accept any email with password "123456"
        return password.equals("123456") || 
               (email.equals("admin@shopeasy.com") && password.equals("admin123")) ||
               (email.equals("customer@shopeasy.com") && password.equals("customer123"));
    }

    /**
     * Register new user
     * TODO: Replace with actual database insertion
     */
    private boolean registerUser(String firstName, String lastName, String email, 
                               String phone, String password, String gender, String address) {
        // Demo registration - replace with database insertion
        // For demo purposes, always return true (successful registration)
        System.out.println("New user registered:");
        System.out.println("Name: " + firstName + " " + lastName);
        System.out.println("Email: " + email);
        System.out.println("Phone: " + phone);
        System.out.println("Gender: " + gender);
        System.out.println("Address: " + address);
        
        return true; // Simulating successful registration
    }

       private boolean isAnyFieldEmpty(String... fields) {
        for (String field : fields) {
            if (field == null || field.trim().isEmpty()) {
                return true;
            }
        }
        return false;
    }

   
    private boolean isValidEmail(String email) {
        return email != null && email.contains("@") && email.contains(".");
    }

    @Override
    public void init() throws ServletException {
        super.init();
        System.out.println("UserServlet initialized successfully!");
    }

    @Override
    public void destroy() {
        super.destroy();
        System.out.println("UserServlet destroyed!");
    }
}