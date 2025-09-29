import java.io.IOException;
import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.PreparedStatement;
import java.sql.SQLException;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

@WebServlet("/BookAppointmentServlet")
public class BookAppointmentServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String doctorIdStr = request.getParameter("doctorId");
        String userEmail = request.getParameter("userEmail");
        String userName = request.getParameter("userName");
        String appointmentDate = request.getParameter("appointmentDate");

        int doctorId = Integer.parseInt(doctorIdStr);

        Connection con = null;
        PreparedStatement ps = null;

        try {
            Class.forName("com.mysql.cj.jdbc.Driver");
            con = DriverManager.getConnection("jdbc:mysql://localhost:3306/careplus", "root", "Samim");

            String sql = "INSERT INTO appointments (user_email, doctor_id, appointment_date, status) "
                       + "VALUES (?, ?, ?, ?)";
            ps = con.prepareStatement(sql);
            ps.setString(1, userEmail);
            ps.setInt(2, doctorId);
            ps.setString(3, appointmentDate);
            ps.setString(4, "Pending"); // default status

            int i = ps.executeUpdate();
            if (i > 0) {
                response.sendRedirect("myAppointments.jsp?msg=success");
            } else {
                response.sendRedirect("bookAppointment.jsp?msg=error");
            }

        } catch (Exception e) {
            e.printStackTrace();
            response.sendRedirect("BookAppointment.jsp?msg=exception");
        } finally {
            try {
                if (ps != null) ps.close();
                if (con != null) con.close();
            } catch (SQLException e) {
                e.printStackTrace();
            }
        }
    }
}
