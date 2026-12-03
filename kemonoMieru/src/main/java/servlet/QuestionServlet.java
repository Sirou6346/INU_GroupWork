package servlet;

import java.io.IOException;
import java.util.List;

import jakarta.servlet.RequestDispatcher;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

import dao.QuestionDAO;
import model.Question;

@WebServlet("/QuestionServlet")
public class QuestionServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        // 1. ログインチェック（ログイン画面担当とセッション属性名を揃える）
        HttpSession session = request.getSession(false);
        if (session == null || session.getAttribute("userId") == null) {
            response.sendRedirect(request.getContextPath() + "/LoginServlet");
            return;
        }

        // 2. DAOから有効な質問3問（各4択付き）を取得
        QuestionDAO dao = new QuestionDAO();
        List<Question> questionList = dao.findActiveQuestions();

        // 3. リクエストスコープに保存して question.jsp へフォワード
        request.setAttribute("questionList", questionList);
        RequestDispatcher dispatcher = request.getRequestDispatcher("/Question.jsp");
        dispatcher.forward(request, response);
    }
}

