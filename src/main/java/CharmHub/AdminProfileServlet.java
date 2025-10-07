package CharmHub;



import java.io.IOException;
import java.sql.*;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;

@WebServlet("/AdminProfileServlet")
public class AdminProfileServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;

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
            Connection con = DriverManager.getConnection(
                "jdbc:mysql://localhost:3306/charmhub", "root", "rudra");

            String sql = "SELECT * FROM admins WHERE admin_id=?";
            PreparedStatement ps = con.prepareStatement(sql);
            ps.setString(1, adminId);
            ResultSet rs = ps.executeQuery();

            if (rs.next()) {
                request.setAttribute("adminId", rs.getString("admin_id"));
                request.setAttribute("adminName", rs.getString("name"));
                request.setAttribute("email", rs.getString("email"));
                request.setAttribute("phone", rs.getString("phonenumber"));
                request.setAttribute("location", rs.getString("location"));
                request.setAttribute("createdAt", rs.getTimestamp("created_at"));
            }

            rs.close();
            ps.close();
            con.close();

            // ✅ Forward to JSP with request attributes
            request.getRequestDispatcher("admin_profile.jsp").forward(request, response);

        } catch (Exception e) {
            e.printStackTrace();
            throw new ServletException("DB error in AdminProfileServlet", e);
        }
    }

    // if POST is ever called, just redirect to GET
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        doGet(request, response);
    }
}
