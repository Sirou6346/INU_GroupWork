package servlet;

import java.io.IOException;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

import dao.DiagnosisDAO;
import model.Diagnosis;

@WebServlet("/DiagnosisServlet")
public class DiagnosisServlet extends HttpServlet {
	private static final long serialVersionUID = 1L;

	public DiagnosisServlet() {
		super();
		// TODO Auto-generated constructor stub
	}

	protected void doGet(HttpServletRequest request, HttpServletResponse response)
			throws ServletException, IOException {
		HttpSession session = request.getSession(false);
		if (session == null || session.getAttribute("USER_ID") == null) {
			response.sendRedirect(request.getContextPath() + "/login.jsp");
			return;
		}
		response.sendRedirect(request.getContextPath() + "/QuestionServlet");
	}

	protected void doPost(HttpServletRequest request, HttpServletResponse response)
			throws ServletException, IOException {
		request.setCharacterEncoding("UTF-8");
		response.setContentType("text/html; charset=UTF-8");

		// 1. セッション確認
		HttpSession session = request.getSession(false);
		Object userIdObj = (session != null) ? session.getAttribute("USER_ID") : null;
		if (userIdObj == null) {
			response.sendRedirect(request.getContextPath() + "/login.jsp");
			return;
		}

		int userId;
		if (userIdObj instanceof Integer) {
			userId = (Integer) userIdObj;
		} else {
			try {
				userId = Integer.parseInt(userIdObj.toString());
			} catch (NumberFormatException e) {
				response.sendRedirect(request.getContextPath() + "/login.jsp");
				return;
			}
		}

		// 2. 回答パラメータの取得・入力チェック
		String answer1 = request.getParameter("answer1");
		String answer2 = request.getParameter("answer2");
		String answer3 = request.getParameter("answer3");

		if (isBlank(answer1) || isBlank(answer2) || isBlank(answer3)) {
			request.setAttribute("errorMessage", "すべての質問に回答してください。");
			request.getRequestDispatcher("/QuestionServlet").forward(request, response);
			return;
		}

		answer1 = answer1.trim().toUpperCase();
		answer2 = answer2.trim().toUpperCase();
		answer3 = answer3.trim().toUpperCase();

		int score1 = getScoreByChoiceCode(answer1);
		int score2 = getScoreByChoiceCode(answer2);
		int score3 = getScoreByChoiceCode(answer3);

		if (score1 == -1 || score2 == -1 || score3 == -1) {
			request.setAttribute("errorMessage", "不正な選択肢が含まれています。A〜Dから選択してください。");
			request.getRequestDispatcher("/QuestionServlet").forward(request, response);
			return;
		}

		// 3. 合計点算出・動物ID特定・DB保存
		int totalScore = score1 + score2 + score3;
		DiagnosisDAO dao = new DiagnosisDAO();

		int animalId = dao.findAnimalIdByTotalScore(totalScore);
		if (animalId <= 0) {
			request.setAttribute("errorMessage", "診断結果の判定処理に失敗しました。時間をおいて再度お試しください。");
			request.getRequestDispatcher("/QuestionServlet").forward(request, response);
			return;
		}

		Diagnosis diagnosis = new Diagnosis(
				userId, animalId,
				answer1, answer2, answer3,
				score1, score2, score3, totalScore);

		long diagnosisId = dao.insertDiagnosis(diagnosis);
		if (diagnosisId <= 0L) {
			request.setAttribute("errorMessage", "診断結果の保存に失敗しました。時間をおいて再度お試しください。");
			request.getRequestDispatcher("/QuestionServlet").forward(request, response);
			return;
		}

		// 4. 保存した diagnosisId を渡して ResultServlet へリダイレクト
		response.sendRedirect(request.getContextPath() + "/ResultServlet?diagnosisId=" + diagnosisId);
	}

	private boolean isBlank(String value) {
		return value == null || value.trim().isEmpty();
	}

	private int getScoreByChoiceCode(String code) {
		switch (code) {
		case "A":
			return 1;
		case "B":
			return 2;
		case "C":
			return 3;
		case "D":
			return 4;
		default:
			return -1;
		}
	}

}
