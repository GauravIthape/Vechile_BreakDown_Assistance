package com.vehicle_demo.dao;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.sql.Connection;
import java.sql.PreparedStatement;
@WebServlet("/AcceptServlet")
public class AcceptServlet extends HttpServlet {

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        int id = Integer.parseInt(request.getParameter("id"));

        // 🔥 Get logged-in mechanic
        String mechanic = (String) request.getSession().getAttribute("mechanic_name");

        try (Connection con = dbconnect.getConnection();
             PreparedStatement ps = con.prepareStatement(
                     "UPDATE service_requests SET status='Accepted', mechanic_name=? WHERE id=?")) {

            ps.setString(1, mechanic);
            ps.setInt(2, id);

            ps.executeUpdate();

            response.sendRedirect("mechanic_dashboard.jsp");

        } catch (Exception e) {
            e.printStackTrace();
        }
    }
}