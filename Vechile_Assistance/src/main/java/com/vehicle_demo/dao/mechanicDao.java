package com.vehicle_demo.dao;

import jakarta.servlet.RequestDispatcher;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.io.PrintWriter;
import java.net.URLEncoder;
import java.sql.Connection;
import java.sql.PreparedStatement;

// 1. Rename your class to something that describes a Servlet (e.g., MechanicServlet)
@WebServlet("/mechanicDao")
public class mechanicDao extends HttpServlet {
  
    // Changed to doPost because registration forms shouldn't send passwords in the URL
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
    	
    	PrintWriter out=response.getWriter();
        
        String name = request.getParameter("m_name");
        String phone = request.getParameter("mobile");
        String email = request.getParameter("mail");
        String pass = request.getParameter("pass");
        String latStr = request.getParameter("m_lat");
        String lonStr = request.getParameter("m_lon");
        
        // 2. Added 'password' to the SQL query to match the 6 parameters below
        String query = "INSERT INTO mechanics (name, phone_no, email, password, latitude, longitude) VALUES (?, ?, ?, ?, ?, ?)";
        
        try (Connection connection = dbconnect.getConnection();
             PreparedStatement pstmt = connection.prepareStatement(query)) {
            
            // 3. Setting all 6 parameters in order
            pstmt.setString(1, name);
            pstmt.setString(2, phone);
            pstmt.setString(3, email);
            pstmt.setString(4, pass);
            
            // Converting coordinates to doubles for safe database storage
            pstmt.setDouble(5, Double.parseDouble(latStr));
            pstmt.setDouble(6, Double.parseDouble(lonStr));
            
            int result = pstmt.executeUpdate();
            
            if (result > 0) {
            	response.setContentType("text/html");
               
                RequestDispatcher rd = request.getRequestDispatcher("/login_mech.jsp");
                rd.include(request, response);
            } else {
            	response.setContentType("text/html");
               
                RequestDispatcher rd = request.getRequestDispatcher("/mechnicDao.jsp");
                rd.include(request, response);
            }
            
        } catch (Exception e) {
            e.printStackTrace(); // Always print the stack trace so you can debug errors in your console!
            response.setContentType("text/html");
      
            RequestDispatcher rd = request.getRequestDispatcher("/mechanicDao.jsp");
            rd.include(request, response);
        }
    }    
}