package com.vehicle_demo.login;

import jakarta.servlet.RequestDispatcher;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

import java.io.IOException;
import java.io.PrintWriter;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;

// Removed the 'com.mysql.cj.Session' import to avoid conflicts

import com.vehicle_demo.dao.dbconnect;

/**
 * Servlet implementation class login_user
 */
@WebServlet("/login_user")
public class login_user extends HttpServlet {

    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        
        PrintWriter out = response.getWriter();
        
        String email = request.getParameter("uname");
        String pass = request.getParameter("pass");
        
        // 1. Updated table name to 'users' to match your DB schema
        String query = "select * from users where email=? and password=?";
        
        try (Connection connection = dbconnect.getConnection();
             PreparedStatement pstmt = connection.prepareStatement(query)) {
            
            pstmt.setString(1, email);
            pstmt.setString(2, pass);
            
            ResultSet rs = pstmt.executeQuery();
            
            if (rs.next()) {
                // Create session
                HttpSession session = request.getSession();
                session.setAttribute("uname", rs.getString("name"));

                // Redirect to home page with message
                response.sendRedirect("index.jsp?login=success");

            } else {
                response.setContentType("text/html");
                out.write("<h3 style='color:red; text-align:center;'>Invalid email or password</h3>");

                RequestDispatcher rd = request.getRequestDispatcher("/login_user.jsp");
                rd.include(request, response);
            }
        } catch (Exception e) {
            // 3. Always print the stack trace so you know if your DB connection fails!
            e.printStackTrace();
            response.setContentType("text/html");
            out.write("<h3 style='color:red;'>An internal database error occurred.</h3>");
        }
    }
}