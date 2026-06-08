package login;

import jakarta.servlet.*;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import java.io.IOException;
import java.sql.*;

import com.vehicle_demo.dao.dbconnect;

@WebServlet("/admin_login")
public class admin_login extends HttpServlet {

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String email = request.getParameter("email");
        String password = request.getParameter("pass");

        try (Connection con = dbconnect.getConnection()) {

            String query = "SELECT * FROM admin WHERE email=? AND password=?";
            PreparedStatement ps = con.prepareStatement(query);
            ps.setString(1, email);
            ps.setString(2, password);

            ResultSet rs = ps.executeQuery();

            if (rs.next()) {

                HttpSession session = request.getSession();
                session.setAttribute("admin", email);

                response.sendRedirect("admin_dashboard.jsp");

            } else {
                response.getWriter().println("Invalid Admin Login");
            }

        } catch (Exception e) {
            e.printStackTrace();
        }
    }
}