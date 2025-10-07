package CharmHub;

import java.io.IOException;
import java.sql.*;

import javax.servlet.ServletException;
import  javax.servlet.annotation.WebServlet;
import  javax.servlet.http.HttpServlet;
import  javax.servlet.http.HttpServletRequest;
import  javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

@WebServlet("/DeleteMakeupProductServlet")
public class DeleteMakeupProductServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;

    private static final String DB_URL = "jdbc:mysql://localhost:3306/charmhub";
    private static final String DB_USER = "root";
    private static final String DB_PASS = "rudra";

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String productIdStr = request.getParameter("productId");
        String message = null;
        String msgType = null;

        if (productIdStr == null || productIdStr.trim().isEmpty()) {
            message = "⚠️ No product selected for deletion.";
            msgType = "error";
        } else {
            int productId = Integer.parseInt(productIdStr);

            try (Connection conn = DriverManager.getConnection(DB_URL, DB_USER, DB_PASS)) {
                conn.setAutoCommit(false);

                // Automatically delete expired products & those with stock 0 first
              

                // Delete selected product by id
                String deleteSQL = "DELETE FROM makeup_products WHERE id = ?";
                try (PreparedStatement ps = conn.prepareStatement(deleteSQL)) {
                    ps.setInt(1, productId);
                    int rowsDeleted = ps.executeUpdate();

                    if (rowsDeleted > 0) {
                        conn.commit();
                        message = "✅ Product deleted successfully.";
                        msgType = "success";
                    } else {
                        conn.rollback();
                        message = "⚠️ Product not found or already deleted.";
                        msgType = "error";
                    }
                } catch (SQLException e) {
                    conn.rollback();
                    throw e;
                }

            } catch (SQLException e) {
                e.printStackTrace();
                message = "❌ Error occurred while deleting: " + e.getMessage();
                msgType = "error";
            }
        }

     // at end of doPost
        HttpSession session = request.getSession();
        session.setAttribute("message", message);
        session.setAttribute("msgType", msgType);

        String redirectURL = "delete_makeupproducts.jsp?brandSearch=" + 
        	    (request.getParameter("brandSearch") != null ? request.getParameter("brandSearch") : "") +
        	    "&filterGender=" + 
        	    (request.getParameter("filterGender") != null ? request.getParameter("filterGender") : "") +
        	    "&filterMakeupType=" + 
        	    (request.getParameter("filterMakeupType") != null ? request.getParameter("filterMakeupType") : "") +
        	    "&expiryDate=" + 
        	    (request.getParameter("expiryDate") != null ? request.getParameter("expiryDate") : "");

        response.sendRedirect(redirectURL);

    }
}
