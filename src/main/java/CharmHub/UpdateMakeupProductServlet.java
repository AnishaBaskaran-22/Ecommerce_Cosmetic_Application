package CharmHub;

import java.io.IOException;
import java.sql.*;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;

@WebServlet("/UpdateMakeupProductServlet")
public class UpdateMakeupProductServlet extends HttpServlet {
    /**
	 * 
	 */
	private static final long serialVersionUID = 1L;

	protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        int productId = Integer.parseInt(request.getParameter("productId"));
        int addedStock = Integer.parseInt(request.getParameter("addedStock"));

        String dbURL = "jdbc:mysql://localhost:3306/charmhub";
        String dbUser = "root";
        String dbPass = "rudra";

        try {
            Class.forName("com.mysql.cj.jdbc.Driver");
            Connection conn = DriverManager.getConnection(dbURL, dbUser, dbPass);

            // Get current stock
            PreparedStatement getStmt = conn.prepareStatement("SELECT stock FROM makeup_products WHERE id=?");
            getStmt.setInt(1, productId);
            ResultSet rs = getStmt.executeQuery();

            if (rs.next()) {
                int currentStock = rs.getInt("stock");
                int newStock = currentStock + addedStock;

                // Update the stock
                PreparedStatement updateStmt = conn.prepareStatement("UPDATE makeup_products SET stock=? WHERE id=?");
                updateStmt.setInt(1, newStock);
                updateStmt.setInt(2, productId);
                updateStmt.executeUpdate();
            }

            conn.close();

            // Redirect back to the JSP with success message
            String msg = "Stock updated for Product ID: " + productId;
            response.sendRedirect("update_makeupproducts.jsp?msg=" + java.net.URLEncoder.encode(msg, "UTF-8"));


        } catch (Exception e) {
            e.printStackTrace();
            response.getWriter().println("Error: " + e.getMessage());
        }
    }
}
