package CharmHub;

import java.io.IOException;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.PreparedStatement;
import java.sql.ResultSet;

/**
 * Servlet implementation class AdminLoginServlet
 */
@WebServlet("/AdminLoginServlet")
public class AdminLoginServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;

    // Database details
    private static final String JDBC_URL = "jdbc:mysql://localhost:3306/charmhub";
    private static final String DB_USER = "root"; // change if needed
    private static final String DB_PASSWORD = "rudra"; // change if needed

    protected void doPost(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {

        String adminId = request.getParameter("admin_id");
        String password = request.getParameter("password");

        try {
            // Load JDBC Driver
            Class.forName("com.mysql.cj.jdbc.Driver");

            // Create connection
            try (Connection conn = DriverManager.getConnection(JDBC_URL, DB_USER, DB_PASSWORD)) {
                String query = "SELECT * FROM admins WHERE admin_id=? AND password=?";
                PreparedStatement ps = conn.prepareStatement(query);
                ps.setString(1, adminId);
                ps.setString(2, password);

                ResultSet rs = ps.executeQuery();
                if (rs.next()) {
                    String adminName = rs.getString("name"); // get admin name from DB
                    HttpSession session = request.getSession();
                    session.setAttribute("adminName", adminName);
                   
                    session.setAttribute("adminId", rs.getString("admin_id"));

                    response.sendRedirect("admin_dashboard.jsp"); // redirect to dashboard
                } else {
                    request.setAttribute("errorMessage", "Invalid ID/Password");
                    request.getRequestDispatcher("admin_login.jsp").forward(request, response);
                }

            }
        } catch (Exception e) {
            throw new ServletException(e);
        }
    }
}
