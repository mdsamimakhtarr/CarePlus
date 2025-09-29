package org.apache.jsp;

import javax.servlet.*;
import javax.servlet.http.*;
import javax.servlet.jsp.*;
import java.sql.*;
import java.io.*;
import javax.servlet.http.HttpSession;

public final class viewPrescriptions_jsp extends org.apache.jasper.runtime.HttpJspBase
    implements org.apache.jasper.runtime.JspSourceDependent {

  private static final JspFactory _jspxFactory = JspFactory.getDefaultFactory();

  private static java.util.List<String> _jspx_dependants;

  private org.glassfish.jsp.api.ResourceInjector _jspx_resourceInjector;

  public java.util.List<String> getDependants() {
    return _jspx_dependants;
  }

  public void _jspService(HttpServletRequest request, HttpServletResponse response)
        throws java.io.IOException, ServletException {

    PageContext pageContext = null;
    HttpSession session = null;
    ServletContext application = null;
    ServletConfig config = null;
    JspWriter out = null;
    Object page = this;
    JspWriter _jspx_out = null;
    PageContext _jspx_page_context = null;

    try {
      response.setContentType("text/html");
      pageContext = _jspxFactory.getPageContext(this, request, response,
      			null, true, 8192, true);
      _jspx_page_context = pageContext;
      application = pageContext.getServletContext();
      config = pageContext.getServletConfig();
      session = pageContext.getSession();
      out = pageContext.getOut();
      _jspx_out = out;
      _jspx_resourceInjector = (org.glassfish.jsp.api.ResourceInjector) application.getAttribute("com.sun.appserv.jsp.resource.injector");

      out.write("\n");
      out.write("\n");
      out.write("\n");

    // Session check
    com.in.model.User user = (com.in.model.User) session.getAttribute("Session_user");
    if(user == null){
        response.sendRedirect("login.jsp");
        return;
    }
    String userName = user.getName();

      out.write("\n");
      out.write("<!DOCTYPE html>\n");
      out.write("<html lang=\"en\">\n");
      out.write("<head>\n");
      out.write("<meta charset=\"UTF-8\">\n");
      out.write("<meta name=\"viewport\" content=\"width=device-width, initial-scale=1.0\">\n");
      out.write("<title>View Prescriptions - CarePlus+</title>\n");
      out.write("<link href=\"https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css\" rel=\"stylesheet\">\n");
      out.write("<link rel=\"stylesheet\" href=\"https://cdn.jsdelivr.net/npm/bootstrap-icons@1.10.5/font/bootstrap-icons.css\">\n");
      out.write("<style>\n");
      out.write("body { font-family: Arial, sans-serif; background:#f4f4f4; margin:0; display:flex; flex-direction:column; min-height:100vh; color:#1c1c1c; }\n");
      out.write(".navbar { background:#1c1c1c; }\n");
      out.write(".navbar-brand { color:#00ffd5 !important; font-weight:bold; }\n");
      out.write(".btn-logout { background:#00ffd5; color:#1c1c1c; border-radius:10px; font-weight:600; }\n");
      out.write(".user-info { display:flex; align-items:center; }\n");
      out.write("\n");
      out.write(".content-wrapper { display:flex; flex:1; }\n");
      out.write(".sidebar { width:220px; background-color:#1c1c1c; padding-top:80px; border-right:1px solid #00ffd5; min-height:100vh; position:fixed; }\n");
      out.write(".sidebar ul { list-style:none; padding:0; margin:0; }\n");
      out.write(".sidebar ul li { padding:15px 20px; border-bottom:1px solid rgba(0,255,213,0.2); }\n");
      out.write(".sidebar ul li a { color:#fff; text-decoration:none; display:block; }\n");
      out.write(".sidebar ul li a i { margin-right:10px; color:#00ffd5; }\n");
      out.write(".sidebar ul li:hover { background: rgba(0,255,213,0.1); border-radius:8px; }\n");
      out.write("\n");
      out.write(".main-content { flex:1; margin-left:220px; padding:40px; }\n");
      out.write(".main-content h2 { color:#00bfa5; font-weight:bold; margin-bottom:20px; }\n");
      out.write("\n");
      out.write(".table thead { background:#00bfa5; color:#fff; }\n");
      out.write(".table tbody tr:nth-child(even) { background:#f9f9f9; }\n");
      out.write("\n");
      out.write("footer { background:#1c1c1c; color:#fff; padding:30px 20px; text-align:center; border-radius:20px 20px 0 0; }\n");
      out.write("footer a { color:#00ffd5; text-decoration:none; margin:0 5px; }\n");
      out.write("footer a:hover { text-decoration:underline; }\n");
      out.write("</style>\n");
      out.write("</head>\n");
      out.write("<body>\n");
      out.write("\n");
      out.write("<!-- Navbar -->\n");
      out.write("<nav class=\"navbar navbar-expand-lg navbar-dark fixed-top\">\n");
      out.write("<div class=\"container-fluid\">\n");
      out.write("<a class=\"navbar-brand\" href=\"#\">CarePlus+</a>\n");
      out.write("<div class=\"ms-auto user-info\">\n");
      out.write("    <i class=\"bi bi-person-circle\" style=\"color:#00ffd5; font-size:1.5rem;\"></i>\n");
      out.write("    <span class=\"text-white me-3\">");
      out.print( userName );
      out.write("</span>\n");
      out.write("    <form action=\"./logout\" method=\"post\">\n");
      out.write("        <button type=\"submit\" class=\"btn btn-logout\">\n");
      out.write("            <i class=\"bi bi-box-arrow-right\"></i> Logout\n");
      out.write("        </button>\n");
      out.write("    </form>\n");
      out.write("</div>\n");
      out.write("</div>\n");
      out.write("</nav>\n");
      out.write("\n");
      out.write("<div class=\"content-wrapper\">\n");
      out.write("<!-- Sidebar -->\n");
      out.write("<div class=\"sidebar\">\n");
      out.write("<h5 style=\"color:#00ffd5; text-align:center; padding:15px 0; border-bottom:1px solid rgba(0,255,213,0.2);\">Our Services</h5>\n");
      out.write("<ul>\n");
      out.write("<li><a href=\"Profile.jsp\"><i class=\"bi bi-person-circle\"></i> Profile</a></li>\n");
      out.write("<li><a href=\"ViewDoctors.jsp\"><i class=\"bi bi-journal-medical\"></i> View Doctors</a></li>\n");
      out.write("<li><a href=\"Request.jsp\"><i class=\"bi bi-calendar-check-fill\"></i> Book Doctor Appointment</a></li>\n");
      out.write("<li><a href=\"Query.jsp\"><i class=\"bi bi-journal-check\"></i> My Appointment</a></li>\n");
      out.write("<li><a href=\"MedicineRequest.jsp\"><i class=\"bi bi-bandaid-fill\"></i> Emergency Request</a></li>\n");
      out.write("<li><a href=\"LabRequest.jsp\"><i class=\"bi bi-capsule-pill\"></i> Order Medicine</a></li>\n");
      out.write("<li><a href=\"EmergencyRequest.jsp\"><i class=\"bi bi-activity\"></i> Lab Test</a></li>\n");
      out.write("<li><a href=\"Settings.jsp\"><i class=\"bi bi-gear-fill\"></i> Settings</a></li>\n");
      out.write("</ul>\n");
      out.write("</div>\n");
      out.write("\n");
      out.write("<!-- Main Content -->\n");
      out.write("<div class=\"main-content\">\n");
      out.write("<br><br>\n");
      out.write("<h2>Uploaded Prescriptions</h2>\n");
      out.write("<p>Here you can view all uploaded prescriptions.</p>\n");
      out.write("\n");
      out.write("<table class=\"table table-bordered\">\n");
      out.write("    <thead>\n");
      out.write("        <tr>\n");
      out.write("            <th>ID</th>\n");
      out.write("            <th>Patient Name</th>\n");
      out.write("            <th>Age</th>\n");
      out.write("            <th>File</th>\n");
      out.write("            <th>Uploaded Time</th>\n");
      out.write("        </tr>\n");
      out.write("    </thead>\n");
      out.write("    <tbody>\n");
      out.write("        ");

            try {
                Class.forName("com.mysql.cj.jdbc.Driver");
                Connection con = DriverManager.getConnection("jdbc:mysql://localhost:3306/careplus","root","Samim");
                PreparedStatement ps = con.prepareStatement("SELECT * FROM prescriptions ORDER BY upload_time DESC");
                ResultSet rs = ps.executeQuery();
                while(rs.next()) {
                    int id = rs.getInt("id");
                    String name = rs.getString("patient_name");
                    int age = rs.getInt("patient_age");
                    String path = rs.getString("file_path");
                    Timestamp time = rs.getTimestamp("upload_time");
        
      out.write("\n");
      out.write("        <tr>\n");
      out.write("            <td>");
      out.print( id );
      out.write("</td>\n");
      out.write("            <td>");
      out.print( name );
      out.write("</td>\n");
      out.write("            <td>");
      out.print( age );
      out.write("</td>\n");
      out.write("            <td>\n");
      out.write("                <a href=\"");
      out.print( path );
      out.write("\" target=\"_blank\" class=\"btn btn-primary btn-sm\">\n");
      out.write("                    <i class=\"bi bi-eye\"></i> View\n");
      out.write("                </a>\n");
      out.write("            </td>\n");
      out.write("            <td>");
      out.print( time );
      out.write("</td>\n");
      out.write("        </tr>\n");
      out.write("        ");

                }
                rs.close();
                ps.close();
                con.close();
            } catch(Exception e) {
                out.println("<tr><td colspan='5'>Error: "+e.getMessage()+"</td></tr>");
            }
        
      out.write("\n");
      out.write("    </tbody>\n");
      out.write("</table>\n");
      out.write("</div>\n");
      out.write("</div>\n");
      out.write("\n");
      out.write("<footer>\n");
      out.write("<p>© 2025 CarePlus+. All Rights Reserved.</p>\n");
      out.write("<p>\n");
      out.write("<a href=\"#\">Facebook</a> | \n");
      out.write("<a href=\"#\">Instagram</a> | \n");
      out.write("<a href=\"#\">Twitter</a> | \n");
      out.write("<a href=\"#\">LinkedIn</a>\n");
      out.write("</p>\n");
      out.write("</footer>\n");
      out.write("\n");
      out.write("<script src=\"https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js\"></script>\n");
      out.write("</body>\n");
      out.write("</html>\n");
    } catch (Throwable t) {
      if (!(t instanceof SkipPageException)){
        out = _jspx_out;
        if (out != null && out.getBufferSize() != 0)
          out.clearBuffer();
        if (_jspx_page_context != null) _jspx_page_context.handlePageException(t);
        else throw new ServletException(t);
      }
    } finally {
      _jspxFactory.releasePageContext(_jspx_page_context);
    }
  }
}
