package CharmHub;

import java.io.IOException;
import java.sql.*;
import java.util.regex.Pattern;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;

@WebServlet("/CustomerSignupServlet")
public class CustomerSignupServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;

    // Email regex (stricter with domain part)
    private static final Pattern EMAIL_REGEX =
            Pattern.compile("^[A-Za-z0-9+_.-]+@[A-Za-z0-9.-]+\\.[A-Za-z]{2,}$");

    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        String name = request.getParameter("name");
        String email = request.getParameter("email");
        String password = request.getParameter("password");

        // --------- VALIDATIONS ----------
        // Email format
        if (!EMAIL_REGEX.matcher(email).matches()) {
            request.setAttribute("errorMessage", "Invalid email entered!");
            request.getRequestDispatcher("customer_signup.jsp").forward(request, response);
            return;
        }

        // --------- DATABASE ----------
        String dbUrl = "jdbc:mysql://localhost:3306/charmhub";
        String dbUser = "root";
        String dbPass = "rudra";

        try (Connection conn = DriverManager.getConnection(dbUrl, dbUser, dbPass)) {
            // Duplicate email check
            String checkSql = "SELECT * FROM users WHERE email = ?";
            try (PreparedStatement psCheck = conn.prepareStatement(checkSql)) {
                psCheck.setString(1, email);
                try (ResultSet rs = psCheck.executeQuery()) {
                	if (rs.next()) {
                	    request.setAttribute("errorType", "duplicate");
                	    request.setAttribute("errorMessage", "User already exists with this email!");
                	    request.getRequestDispatcher("customer_signup.jsp").forward(request, response);
                	    return;
                	}

                }
            }

            // Insert new customer
            String insertSql = "INSERT INTO users (name, email, password) VALUES (?, ?, ?)";
            try (PreparedStatement psInsert = conn.prepareStatement(insertSql)) {
                psInsert.setString(1, name);
                psInsert.setString(2, email);
                psInsert.setString(3, password);
                psInsert.executeUpdate();
            }

           
         // Success message - forward to signup page
            request.setAttribute("successMessage", " signup successful! .");
            request.getRequestDispatcher("customer_signup.jsp").forward(request, response);


        } catch (SQLException ex) {
            ex.printStackTrace();
            request.setAttribute("errorMessage", "Internal error. Please try later.");
            request.getRequestDispatcher("customer_signup.jsp").forward(request, response);
        }
    }
}

