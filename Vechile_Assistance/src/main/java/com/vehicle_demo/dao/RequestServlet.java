package com.vehicle_demo.dao;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.sql.Connection;
import java.sql.PreparedStatement;

/**
 * Servlet implementation class RequestServlet
 */
@WebServlet("/RequestServlet")
public class RequestServlet extends HttpServlet {
		

	
	protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		String name = request.getParameter("name");
        String phone = request.getParameter("phone");
        String vehicleModel = request.getParameter("vehicleModel");
        String vehicleNumber = request.getParameter("vehicleNumber");
        String problem = request.getParameter("problem");
        String description = request.getParameter("description");
        String urgency = request.getParameter("urgency");
        String lat = request.getParameter("lat");
        String lng = request.getParameter("lng");
        
        String query = "INSERT INTO service_requests(name, phone, vehicle_model, vehicle_number, problem_type, description, location, urgency) VALUES (?,?,?,?,?,?,POINT(?,?),?)";

       try (Connection connection = dbconnect.getConnection();
    		   PreparedStatement ps = connection.prepareStatement(query)){
    	   ps.setString(1, name);
    	   ps.setString(2, phone);
    	   ps.setString(3, vehicleModel);
    	   ps.setString(4, vehicleNumber);
    	   ps.setString(5, problem);
    	   ps.setString(6, description);
    	   ps.setDouble(7, Double.parseDouble(lat));
    	   ps.setDouble(8, Double.parseDouble(lng));
    	   ps.setString(9, urgency);

    	   ps.executeUpdate();
    	   
    	   response.sendRedirect("profile.jsp");

		
	} catch (Exception e) {
		e.printStackTrace();
	}
	}

}
