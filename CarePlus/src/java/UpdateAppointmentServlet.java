import java.io.IOException;
import java.sql.*;
import javax.servlet.*;
import javax.servlet.http.*;

public class UpdateAppointmentServlet extends HttpServlet {
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        int id = Integer.parseInt(request.getParameter("id"));
        String action = request.getParameter("action"); // "Approved" or "Cancelled"

        String DB_URL = "jdbc:mysql://localhost:3306/careplus";
        String DB_USER = "root";
        String DB_PASS = "Samim";

        try {
            Class.forName("com.mysql.cj.jdbc.Driver");
            Connection con = DriverManager.getConnection(DB_URL, DB_USER, DB_PASS);
            PreparedStatement ps = con.prepareStatement("UPDATE appointments SET status=? WHERE id=?");
            ps.setString(1, action);
            ps.setInt(2, id);
            ps.executeUpdate();

            con.close();
        } catch(Exception e) {
            e.printStackTrace();
        }

        // redirect back to pending appointments page
        response.sendRedirect("admin_appointments.jsp");
    }
}
