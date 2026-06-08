package login;
import java.io.IOException;
import java.sql.*;
import jakarta.servlet.*;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import com.vehicle_demo.dao.dbconnect;

@WebServlet("/UpdateMechanicStatus")
public class UpdateMechanicStatus extends HttpServlet {

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        int id = Integer.parseInt(request.getParameter("id"));
        String status = request.getParameter("status");

        try {
            Connection con = dbconnect.getConnection();

            String query = "UPDATE mechanics SET status=? WHERE id=?";
            PreparedStatement ps = con.prepareStatement(query);
            ps.setString(1, status);
            ps.setInt(2, id);

            ps.executeUpdate();

            response.sendRedirect("admin_dashboard.jsp");

        } catch(Exception e) {
            e.printStackTrace();
        }
    }
}