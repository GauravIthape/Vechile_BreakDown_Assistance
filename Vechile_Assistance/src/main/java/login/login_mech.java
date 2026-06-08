package login;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import java.io.IOException;
import java.sql.*;

import com.vehicle_demo.dao.dbconnect;

@WebServlet("/login_mech")
public class login_mech extends HttpServlet {

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String email = request.getParameter("uname");
        String password = request.getParameter("pass");

        if (email != null) email = email.trim();
        if (password != null) password = password.trim();

        if (email == null || password == null || email.isEmpty() || password.isEmpty()) {
            response.sendRedirect("login_mech.jsp?msg=empty");
            return;
        }

        String query = "SELECT id, name, status FROM mechanics WHERE email=? AND password=?";

        try (Connection conn = dbconnect.getConnection();
             PreparedStatement ps = conn.prepareStatement(query)) {

            ps.setString(1, email);
            ps.setString(2, password);

            ResultSet rs = ps.executeQuery();

            if (rs.next()) {

                String status = rs.getString("status");

                if ("Approved".equalsIgnoreCase(status)) {

                    HttpSession session = request.getSession();
                    session.setAttribute("mechanicId", rs.getInt("id"));
                    session.setAttribute("mechanic_name", rs.getString("name"));

                    response.sendRedirect("mechanic_dashboard.jsp");

                } else if ("Pending".equalsIgnoreCase(status)) {

                    response.sendRedirect("login_mech.jsp?msg=pending");

                } else if ("Rejected".equalsIgnoreCase(status)) {

                    response.sendRedirect("login_mech.jsp?msg=rejected");
                }

            } else {
                response.sendRedirect("login_mech.jsp?msg=invalid");
            }

        } catch (Exception e) {
            e.printStackTrace();
            response.sendRedirect("login_mech.jsp?msg=error");
        }
    }
}