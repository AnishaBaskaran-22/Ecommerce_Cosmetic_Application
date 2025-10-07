package CharmHub;

import java.io.*;
import java.sql.*;
import java.util.Random;
import java.util.regex.Pattern;
import javax.servlet.*;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
 // if you use JSON lib, else build manually

@WebServlet("/AdminSignupServlet")
public class AdminSignupServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;

    private static final Pattern EMAIL_REGEX =
            Pattern.compile("^[A-Za-z0-9+_.-]+@[A-Za-z0-9.-]+\\.[A-Za-z]{2,}$");

    private static String generateAdminId(Connection conn) throws SQLException {
        Random rand = new Random();
        String adminId;
        boolean exists;
        do {
            int number = 100000 + rand.nextInt(900000);
            adminId = "HUB-" + number;
            String checkSql = "SELECT 1 FROM admins WHERE admin_id = ?";
            try (PreparedStatement ps = conn.prepareStatement(checkSql)) {
                ps.setString(1, adminId);
                try (ResultSet rs = ps.executeQuery()) {
                    exists = rs.next();
                }
            }
        } while (exists);
        return adminId;
    }

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        response.setContentType("application/json");
        PrintWriter out = response.getWriter();

        String name = request.getParameter("name");
        String email = request.getParameter("email");
        String password = request.getParameter("password");
        String phone = request.getParameter("phonenumber");
        String location = request.getParameter("location");

        try (Connection conn = DriverManager.getConnection("jdbc:mysql://localhost:3306/charmhub","root","rudra")) {

            // Validate email
            if (!EMAIL_REGEX.matcher(email).matches()) {
                out.print("{\"status\":\"error\",\"message\":\"Invalid email format\"}");
                return;
            }
            // Validate phone
            if (phone == null || !phone.matches("\\d{10}")) {
                out.print("{\"status\":\"error\",\"message\":\"Invalid phone number\"}");
                return;
            }

            // Duplicate check
            String checkSql = "SELECT * FROM admins WHERE email = ?";
            try (PreparedStatement psCheck = conn.prepareStatement(checkSql)) {
                psCheck.setString(1, email);
                try (ResultSet rs = psCheck.executeQuery()) {
                    if (rs.next()) {
                        out.print("{\"status\":\"error\",\"message\":\"Email already registered!\"}");
                        return;
                    }
                }
            }

            // Generate ID and insert
            String adminId = generateAdminId(conn);
            String insertSql = "INSERT INTO admins (admin_id,name,email,password,phonenumber,location) VALUES (?,?,?,?,?,?)";
            try (PreparedStatement psInsert = conn.prepareStatement(insertSql)) {
                psInsert.setString(1, adminId);
                psInsert.setString(2, name);
                psInsert.setString(3, email);
                psInsert.setString(4, password);
                psInsert.setString(5, phone);
                psInsert.setString(6, location);
                psInsert.executeUpdate();
            }

            // Store in session
            HttpSession session = request.getSession();
            session.setAttribute("adminName", name);
            session.setAttribute("adminId", adminId);

            out.print("{\"status\":\"success\",\"message\":\"Signup successful! Your Admin ID is " + adminId + "\"}");

        } catch (SQLException e) {
            e.printStackTrace();
            out.print("{\"status\":\"error\",\"message\":\"Internal server error.\"}");
        }
    }
}
