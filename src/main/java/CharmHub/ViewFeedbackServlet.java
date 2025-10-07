package CharmHub;


import java.io.*;
import javax.servlet.*;
import javax.servlet.http.*;
import javax.xml.parsers.*;
import org.w3c.dom.*;
import java.util.*;

public class ViewFeedbackServlet extends HttpServlet {
   
	private static final long serialVersionUID = 1L;

	protected void doGet(HttpServletRequest req, HttpServletResponse res)
            throws ServletException, IOException {

        File file = new File(getServletContext().getRealPath("/") + "feedback.xml");
        List<String[]> feedbackList = new ArrayList<>();

        try {
            if (file.exists()) {
                DocumentBuilderFactory factory = DocumentBuilderFactory.newInstance();
                DocumentBuilder builder = factory.newDocumentBuilder();
                Document doc = builder.parse(file);

                NodeList feedbacks = doc.getElementsByTagName("feedback");

                for (int i = 0; i < feedbacks.getLength(); i++) {
                    Element fb = (Element) feedbacks.item(i);

                    String name = fb.getElementsByTagName("name").item(0).getTextContent();
                    String email = fb.getElementsByTagName("email").item(0).getTextContent();
                    String rating = fb.getElementsByTagName("rating").item(0).getTextContent();
                    String comment = fb.getElementsByTagName("comment").item(0).getTextContent();

                    feedbackList.add(new String[]{name, email, rating, comment});
                }
            }
        } catch (Exception e) {
            e.printStackTrace();
        }

        req.setAttribute("feedbackList", feedbackList);
        RequestDispatcher rd = req.getRequestDispatcher("viewfeedback.jsp");
        rd.forward(req, res);
    }
}