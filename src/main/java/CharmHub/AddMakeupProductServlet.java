package CharmHub;

import java.io.File;
import java.io.IOException;
import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.PreparedStatement;
import java.sql.ResultSet;

import javax.servlet.ServletException;
import javax.servlet.annotation.MultipartConfig;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.Part;

@WebServlet("/AddMakeupProductServlet")
@MultipartConfig(
        fileSizeThreshold = 1024 * 1024 * 2,  // 2MB
        maxFileSize = 1024 * 1024 * 10,       // 10MB
        maxRequestSize = 1024 * 1024 * 50     // 50MB
)
public class AddMakeupProductServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;

    // ✅ Database configuration
    private static final String DB_URL = "jdbc:mysql://localhost:3306/charmhub";
    private static final String DB_USER = "root";
    private static final String DB_PASS = "rudra";

    // ✅ Directory for uploaded files
    private static final String UPLOAD_DIR = "uploads";

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        // 1. Collect form data
        String category = request.getParameter("category");
        String subcategory = request.getParameter("subcategory");
        String brand = request.getParameter("brand");
        String name = request.getParameter("name");
        String mfgDate = request.getParameter("mfg_date");
        String expiryDate = request.getParameter("expiry_date");
        double price = Double.parseDouble(request.getParameter("price"));
        int stock = Integer.parseInt(request.getParameter("stock"));
        String targetGroup = request.getParameter("target_group");
        String skinType = request.getParameter("skin_type");
        String shade = request.getParameter("color");
        String ingredients = request.getParameter("ingredients"); // optional
        String discount = request.getParameter("discount");       // optional

        // 2. Handle image upload
        String appPath = request.getServletContext().getRealPath("");
        String uploadPath = appPath + File.separator + UPLOAD_DIR;
        File uploadDir = new File(uploadPath);
        if (!uploadDir.exists()) uploadDir.mkdir();

        Part imagePart = request.getPart("image");
        String imageFileName = "";
        if (imagePart != null && imagePart.getSize() > 0) {
            imageFileName = System.currentTimeMillis() + "_" + imagePart.getSubmittedFileName();
            imagePart.write(uploadPath + File.separator + imageFileName);
        }

        // 3. Insert into database
        try {
            Class.forName("com.mysql.cj.jdbc.Driver");
            Connection conn = DriverManager.getConnection(DB_URL, DB_USER, DB_PASS);
            String checkSql = "SELECT COUNT(*) FROM makeup_products WHERE "
                    + "category = ? AND subcategory=? AND brand = ? AND name = ? AND mfg_date = ? AND expiry_date = ? AND "
                    + "price = ? AND stock = ? AND target_group = ? AND skin_type = ? AND "
                    + "shade = ? AND ingredients = ? AND discount = ?";

            PreparedStatement checkStmt = conn.prepareStatement(checkSql);
            checkStmt.setString(1, category);
            checkStmt.setString(2, subcategory);
            checkStmt.setString(3, brand);
            checkStmt.setString(4, name);
            checkStmt.setString(5, mfgDate);
            checkStmt.setString(6, expiryDate);
            checkStmt.setDouble(7, price);
            checkStmt.setInt(8, stock);
            checkStmt.setString(9, targetGroup);
            checkStmt.setString(10, skinType);
            checkStmt.setString(11, shade);
            checkStmt.setString(12, ingredients);
            checkStmt.setString(13, discount);

            ResultSet rs = checkStmt.executeQuery();

            if (rs.next() && rs.getInt(1) > 0) {
                request.setAttribute("duplicateMessage", "⚠️ Product already exists! Update stock or try again with a different entry.");
                request.getRequestDispatcher("/add_makeupproducts.jsp").forward(request, response);
                conn.close();
                return;
            }


            String sql = "INSERT INTO makeup_products(category, subcategory,brand, name, mfg_date, expiry_date, price, target_group, skin_type, ingredients, shade, stock, image, discount) "
                       + "VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?,?)";

            PreparedStatement ps = conn.prepareStatement(sql);
            ps.setString(1, category);
            ps.setString(2, subcategory);
            ps.setString(3, brand);
            ps.setString(4, name);
            ps.setString(5, mfgDate);
            ps.setString(6, expiryDate);
            ps.setDouble(7, price);
            ps.setString(8, targetGroup);
            ps.setString(9, skinType);
            ps.setString(10, ingredients);
            ps.setString(11, shade);
            ps.setInt(12, stock);
            ps.setString(13, imageFileName);
            ps.setString(14, discount);

            int row = ps.executeUpdate();

            if (row > 0) {
                // ✅ Redirect to makeup products list page
                response.sendRedirect("view_makeupproducts.jsp");
            } else {
                response.getWriter().println("<h3>❌ Error: Product Not Added</h3>");
            }

            conn.close();
        } catch (Exception e) {
            e.printStackTrace();
            response.getWriter().println("<h3>⚠️ Error: " + e.getMessage() + "</h3>");
        }
    }
}
