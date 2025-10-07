package CharmHub;

import java.io.*;
import javax.servlet.*;
import javax.servlet.http.*;
import java.sql.*;
import java.util.*;
import CharmHub.model.Product;

public class ProductServlet extends HttpServlet {
    /**
	 * 
	 */
	private static final long serialVersionUID = 1L;

	protected void doGet(HttpServletRequest request, HttpServletResponse response)
    throws ServletException, IOException {
        List<Product> productList = new ArrayList<>();

        String url = "jdbc:mysql://localhost:3306/charmhub";
        String user = "root";
        String pass = "";

        String[] tables = {"skin_products", "hair_products", "makeup_products"};

        String search = request.getParameter("search");
        String category = request.getParameter("category");
        String subcategory = request.getParameter("subcategory");
        String target = request.getParameter("target_group");
        String skinType = request.getParameter("skin_type");
        String hairType = request.getParameter("hair_type");

        try {
            Class.forName("com.mysql.jdbc.Driver");
            Connection con = DriverManager.getConnection(url, user, pass);

            for (String table : tables) {
            	if (category != null && !category.equals("")) {
            	    if (category.equalsIgnoreCase("skin care") && !table.equals("skin_products")) continue;
            	    if (category.equalsIgnoreCase("hair care") && !table.equals("hair_products")) continue;
            	    if (category.equalsIgnoreCase("makeup") && !table.equals("makeup_products")) continue;
            	}


                String query = "SELECT * FROM " + table + " WHERE 1=1";

                if (search != null && !search.equals("")) {
                    query += " AND (brand LIKE '%" + search + "%' OR name LIKE '%" + search + "%')";
                }
                if (subcategory != null && !subcategory.equals("")) {
                    query += " AND subcategory LIKE '%" + subcategory + "%'";
                }
                if (target != null && !target.equals("")) {
                    query += " AND target_group = '" + target + "'";
                }
                if (skinType != null && !skinType.equals("") && !table.equals("hair_products")) {
                    query += " AND skin_type = '" + skinType + "'";
                }
                if (hairType != null && !hairType.equals("") && !table.equals("skin_products")) {
                    query += " AND hair_type = '" + hairType + "'";
                }

                Statement st = con.createStatement();
                ResultSet rs = st.executeQuery(query);

                while (rs.next()) {
                    Product p = new Product();
                    p.setId(rs.getInt("id"));
                    p.setBrand(rs.getString("brand"));
                    p.setName(rs.getString("name"));
                    p.setPrice(rs.getDouble("price"));
                    p.setDiscount(Double.parseDouble(rs.getString("discount").replace("%", "")));
                    p.setImage(rs.getString("image"));
                    p.setTable(table);
                    productList.add(p);
                }
            }

            con.close();
        } catch (Exception e) {
            e.printStackTrace();
        }

        request.setAttribute("productList", productList);
        request.getRequestDispatcher("index.jsp").forward(request, response);
    }
}
