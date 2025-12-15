package controller;

import java.io.IOException;
import java.util.List;
import java.util.Map;
import javax.servlet.*;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import dao.QuestionDAO;
@WebServlet("/Quiz")
public class QuizServlet extends HttpServlet {
	
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        QuestionDAO dao = new QuestionDAO();
        List<Map<String, String>> questions = dao.getAllQuestions();
        request.setAttribute("questions", questions);
        
 
        RequestDispatcher rd = request.getRequestDispatcher("/Quiz.jsp");
        rd.forward(request, response);
    }
}
