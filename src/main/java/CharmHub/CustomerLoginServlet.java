package CharmHub;

import java.io.IOException;
import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;
import javax.servlet.http.HttpSessionEvent;

@WebServlet("/CustomerLoginServlet")
public class CustomerLoginServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;

    private static final String JDBC_URL = "jdbc:mysql://localhost:3306/charmhub";
    private static final String DB_USER = "root"; 
    private static final String DB_PASSWORD = "rudra";

    protected void doPost(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {

        String username = request.getParameter("username");
        String password = request.getParameter("password");

        try {
            // Load MySQL driver
            Class.forName("com.mysql.cj.jdbc.Driver");

            // Establish connection
            Connection conn = DriverManager.getConnection(JDBC_URL, DB_USER, DB_PASSWORD);

            String query = "SELECT * FROM users WHERE name=? AND password=?";
            PreparedStatement ps = conn.prepareStatement(query);
            ps.setString(1, username);
            ps.setString(2, password);

            ResultSet rs = ps.executeQuery();

            if (rs.next()) {
                int userId = rs.getInt("user_id");
                String name = rs.getString("name");

                HttpSession session = request.getSession();  // get current session or create one
                session.setAttribute("userId", rs.getInt("user_id"));
                session.setAttribute("customerName", rs.getString("name"));


                response.sendRedirect("customer_dashboard.jsp");
            } else {
                request.setAttribute("errorMessage", "Invalid Username/Password");
                request.getRequestDispatcher("customer_login.jsp").forward(request, response);
            }

            // cleanup
            rs.close();
            ps.close();
            conn.close();

        } catch (Exception e) {
            throw new ServletException(e);
        }
    }
}
