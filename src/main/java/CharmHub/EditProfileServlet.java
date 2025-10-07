package CharmHub;

import java.io.IOException;
import java.sql.*;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;

@WebServlet("/EditProfileServlet")
public class EditProfileServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;

    private static final String JDBC_URL = "jdbc:mysql://localhost:3306/charmhub";
    private static final String DB_USER = "root";
    private static final String DB_PASSWORD = "rudra";
    
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession(false);
        if (session == null || session.getAttribute("adminId") == null) {
            response.sendRedirect("admin_login.jsp");
            return;
        }

        String adminId = (String) session.getAttribute("adminId");

        try {
            Class.forName("com.mysql.cj.jdbc.Driver");
            try (Connection conn = DriverManager.getConnection(JDBC_URL, DB_USER, DB_PASSWORD)) {
                String sql = "SELECT name, email, phonenumber, location FROM admins WHERE admin_id=?";
                try (PreparedStatement ps = conn.prepareStatement(sql)) {
                    ps.setString(1, adminId);
                    try (ResultSet rs = ps.executeQuery()) {
                        if (rs.next()) {
                            request.setAttribute("name", rs.getString("name"));
                            request.setAttribute("email", rs.getString("email"));
                            request.setAttribute("phone", rs.getString("phonenumber"));
                            request.setAttribute("location", rs.getString("location"));
                        }
                    }
                }
            }
            // forward to JSP
            request.getRequestDispatcher("edit_profile.jsp").forward(request, response);

        } catch (Exception e) {
            e.printStackTrace();
            response.sendRedirect("admin_dashboard.jsp");
        }
    }


    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession(false);
        if (session == null || session.getAttribute("adminId") == null) {
            response.sendRedirect("admin_login.jsp");
            return;
        }

        String adminId = (String) session.getAttribute("adminId");
        String name = request.getParameter("name");
        String phone = request.getParameter("phone");
        String location = request.getParameter("location");
        String password = request.getParameter("password");

        try {
            Class.forName("com.mysql.cj.jdbc.Driver");
            try (Connection conn = DriverManager.getConnection(JDBC_URL, DB_USER, DB_PASSWORD)) {

                // 🔹 If password is empty, fetch the old one
                if (password == null || password.trim().isEmpty()) {
                    String fetchSql = "SELECT password FROM admins WHERE admin_id=?";
                    try (PreparedStatement fetchPs = conn.prepareStatement(fetchSql)) {
                        fetchPs.setString(1, adminId);
                        try (ResultSet rs = fetchPs.executeQuery()) {
                            if (rs.next()) {
                                password = rs.getString("password"); // keep old password
                            }
                        }
                    }
                }

                String sql = "UPDATE admins SET name=?, phonenumber=?, location=?, password=? WHERE admin_id=?";
                try (PreparedStatement ps = conn.prepareStatement(sql)) {
                    ps.setString(1, name);
                    ps.setString(2, phone);
                    ps.setString(3, location);
                    ps.setString(4, password);
                    ps.setString(5, adminId);
                    ps.executeUpdate();
                }
            }

            // Update session name if changed
            session.setAttribute("adminName", name);

            response.sendRedirect("AdminProfileServlet"); // redirect to profile page
        } catch (Exception e) {
            e.printStackTrace();
            response.sendRedirect("admin_dashboard.jsp");
        }
    }}
