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

import dao.ChoiceDAO;
import dao.QuestionDAO;
import model.Choice;
import model.Question;

@WebServlet("/QuestionServlet")
public class QuestionServlet extends HttpServlet {
	private static final long serialVersionUID = 1L;

	@Override
	protected void doGet(HttpServletRequest request, HttpServletResponse response)
			throws ServletException, IOException {

		// 1. ログインチェック（Login.java の session.setAttribute("user", user) に合わせる）
		HttpSession session = request.getSession(false);
		if (session == null || session.getAttribute("user") == null) {
			response.sendRedirect(request.getContextPath() + "/LoginServlet");
			return;
		}

		// 2. 質問3問と、それぞれの選択肢（A～D）を取得して紐づける
		QuestionDAO questionDAO = new QuestionDAO();
		ChoiceDAO choiceDAO = new ChoiceDAO();

		List<Question> questionList = questionDAO.findAllQuestions();
		for (Question question : questionList) {
			List<Choice> choices = choiceDAO.findByQuestionId(question.getQuestionId());
			question.setChoices(choices);
		}

		// 3. リクエストスコープに保存して Question.jsp へフォワード
		request.setAttribute("questionList", questionList);
		RequestDispatcher dispatcher = request.getRequestDispatcher("/WEB-INF/jsp/question.jsp");
		dispatcher.forward(request, response);
	}

	protected void doPost(HttpServletRequest request, HttpServletResponse response)
			throws ServletException, IOException {
		doGet(request, response);
	}
}