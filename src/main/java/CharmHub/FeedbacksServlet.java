package CharmHub;

import java.io.IOException;
import java.io.File;
import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.PreparedStatement;
import java.sql.SQLException;

import org.w3c.dom.Document;
import org.w3c.dom.Element;

import javax.xml.parsers.DocumentBuilder;
import javax.xml.parsers.DocumentBuilderFactory;
import javax.xml.parsers.ParserConfigurationException;

import javax.xml.transform.Transformer;
import javax.xml.transform.TransformerFactory;
import javax.xml.transform.TransformerException;
import javax.xml.transform.dom.DOMSource;
import javax.xml.transform.stream.StreamResult;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

@WebServlet("/FeedbacksServlet")
public class FeedbacksServlet extends HttpServlet {

    private static final long serialVersionUID = 1L;

    // ✅ Database connection details
    private static final String JDBC_URL = "jdbc:mysql://localhost:3306/charmhub";
    private static final String JDBC_USER = "root";
    private static final String JDBC_PASSWORD = "rudra"; // change to your MySQL password

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String name = request.getParameter("name");
        String email = request.getParameter("email");
        String product = request.getParameter("product");
        String rating = request.getParameter("rating");
        String comment = request.getParameter("comment");

        // ---------------- SAVE TO XML ----------------
        try {
            String filePath = getServletContext().getRealPath("/") + "feedback.xml";
            File file = new File(filePath);

            DocumentBuilderFactory factory = DocumentBuilderFactory.newInstance();
            DocumentBuilder builder = factory.newDocumentBuilder();
            Document doc;

            if (file.exists()) {
                doc = builder.parse(file);
            } else {
                doc = builder.newDocument();
                Element root = doc.createElement("feedbacks");
                doc.appendChild(root);
            }

            Element root = doc.getDocumentElement();

            Element feedback = doc.createElement("feedback");

            Element customer = doc.createElement("customer");
            Element nameEl = doc.createElement("name");
            nameEl.appendChild(doc.createTextNode(name));
            Element emailEl = doc.createElement("email");
            emailEl.appendChild(doc.createTextNode(email));
            customer.appendChild(nameEl);
            customer.appendChild(emailEl);

            if (product != null && !product.trim().isEmpty()) {
                Element productEl = doc.createElement("product");
                productEl.appendChild(doc.createTextNode(product));
                feedback.appendChild(productEl);
            }

            Element ratingEl = doc.createElement("rating");
            ratingEl.appendChild(doc.createTextNode(rating));

            Element commentEl = doc.createElement("comment");
            commentEl.appendChild(doc.createTextNode(comment));

            feedback.appendChild(customer);
            feedback.appendChild(ratingEl);
            feedback.appendChild(commentEl);

            root.appendChild(feedback);

            TransformerFactory tf = TransformerFactory.newInstance();
            Transformer transformer = tf.newTransformer();
            DOMSource source = new DOMSource(doc);
            StreamResult result = new StreamResult(file);
            transformer.transform(source, result);

        } catch (ParserConfigurationException | TransformerException e) {
            e.printStackTrace();
            response.getWriter().println("Error saving feedback to XML: " + e.getMessage());
            return; // stop execution if XML fails
        } catch (Exception e) {
            e.printStackTrace();
            response.getWriter().println("Unexpected error (XML): " + e.getMessage());
            return;
        }

        // ---------------- SAVE TO MYSQL ----------------
        Connection conn = null;
        PreparedStatement stmt = null;
        try {
            Class.forName("com.mysql.cj.jdbc.Driver");
            conn = DriverManager.getConnection(JDBC_URL, JDBC_USER, JDBC_PASSWORD);

            String sql = "INSERT INTO feedback (name, email, product, rating, comment) VALUES (?, ?, ?, ?, ?)";
            stmt = conn.prepareStatement(sql);

            stmt.setString(1, name);
            stmt.setString(2, email);
            stmt.setString(3, product != null && !product.trim().isEmpty() ? product : null);
            stmt.setInt(4, Integer.parseInt(rating));
            stmt.setString(5, comment);

            stmt.executeUpdate();

        } catch (ClassNotFoundException e) {
            e.printStackTrace();
            response.getWriter().println("MySQL Driver not found: " + e.getMessage());
            return;
        } catch (SQLException e) {
            e.printStackTrace();
            response.getWriter().println("Database error: " + e.getMessage());
            return;
        } finally {
            try {
                if (stmt != null) stmt.close();
                if (conn != null) conn.close();
            } catch (SQLException ignored) {}
        }

        // ✅ Redirect after success
        response.sendRedirect("thankyou.jsp");
    }
}
