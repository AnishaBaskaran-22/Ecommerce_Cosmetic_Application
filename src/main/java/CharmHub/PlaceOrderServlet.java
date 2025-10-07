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

import java.sql.Statement;
import java.util.ArrayList;
import java.util.List;

@WebServlet("/PlaceOrderServlet")
public class PlaceOrderServlet extends HttpServlet {
    /**
	 * 
	 */
	private static final long serialVersionUID = 1L;

	protected void doPost(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        
        HttpSession session = request.getSession();
        List<CartItem> cart = (List<CartItem>) session.getAttribute("cart");
        
        Integer userObj = (Integer) session.getAttribute("userId");
        if (userObj == null) {
            response.sendRedirect("login.jsp?error=Please login first");
            return;
        }
        int userId = userObj;  // safe conversion
        String customerName = (String) session.getAttribute("customerName");


        String location = request.getParameter("location");
        String paymentMethod = request.getParameter("payment");

        if (cart == null || cart.isEmpty() || userId == 0) {
            response.sendRedirect("cart.jsp?msg=Cart is empty or not logged in");
            return;
        }

        Connection con = null;
        PreparedStatement psOrder = null, psOrderItems = null;
        ResultSet rs = null;
        int orderId = 0;

        try {
            Class.forName("com.mysql.cj.jdbc.Driver");
            con = DriverManager.getConnection(
                "jdbc:mysql://localhost:3306/charmhub", "root", "rudra");

            // Insert into orders table
            String sqlOrder = "INSERT INTO orders (user_id, customer_name, order_date, location, payment_method, status) " +
                    "VALUES (?, ?, NOW(), ?, ?, 'Placed')";
  psOrder = con.prepareStatement(sqlOrder, Statement.RETURN_GENERATED_KEYS);
  psOrder.setInt(1, userId);
  psOrder.setString(2, customerName); // << add this line!
  psOrder.setString(3, location);
  psOrder.setString(4, paymentMethod);

            psOrder.executeUpdate();

            rs = psOrder.getGeneratedKeys();
            if (rs.next()) {
                orderId = rs.getInt(1);
            }

            // Insert into order_items table
            String sqlOrderItems = "INSERT INTO order_items " +
                "(order_id, product_id, product_name, brand, quantity, price, image) " +
                "VALUES (?, ?, ?, ?, ?, ?, ?)";
            psOrderItems = con.prepareStatement(sqlOrderItems);

            for (CartItem item : cart) {
                psOrderItems.setInt(1, orderId);
                psOrderItems.setInt(2, item.getId());
                psOrderItems.setString(3, item.getName());
                psOrderItems.setString(4, item.getBrand());
                psOrderItems.setInt(5, item.getQuantity());
                psOrderItems.setDouble(6, item.getNewPrice()); // store final discounted price
                psOrderItems.setString(7, item.getImage());
                psOrderItems.addBatch();
            }
            psOrderItems.executeBatch();

            // ✅ Clear the cart permanently after order
            session.setAttribute("cart", new ArrayList<CartItem>());

            // ✅ Redirect to orderspage.jsp (correct name)
            response.sendRedirect("myorderspage.jsp?success=1");

        } catch (Exception e) {
            e.printStackTrace();
            response.sendRedirect("payment.jsp?error=Order failed");
        } finally {
            try { if (psOrder != null) psOrder.close(); } catch (Exception ignored) {}
            try { if (psOrderItems != null) psOrderItems.close(); } catch (Exception ignored) {}
            try { if (rs != null) rs.close(); } catch (Exception ignored) {}
            try { if (con != null) con.close(); } catch (Exception ignored) {}
        }
    }
}
