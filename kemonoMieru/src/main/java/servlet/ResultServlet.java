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

import dao.DiagnosisDAO;
import model.Diagnosis;
import model.User;


@WebServlet("/ResultServlet")
public class ResultServlet extends HttpServlet {
	private static final long serialVersionUID = 1L;
       
   
	/*DiagnosisServletからリダイレクト*/
	protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		
		HttpSession session = request.getSession(false);
		User user = null;
		
		if (session != null) {
			user = (User) session.getAttribute("user");
		}

		// ログインしていなければログイン画面へ戻す
		if (user == null) {
			response.sendRedirect(request.getContextPath() + "/LoginServlet");
			return;
		}
		
		// 診断idをパラメーターから取得してString→Longに変換する
		String diagnosisId = request.getParameter("diagnosisId");
		long diaId;
		
		try {
			diaId = Long.parseLong(diagnosisId);
		} catch (NumberFormatException e) {
			response.sendRedirect(request.getContextPath() + "/LoginServlet");
			return;
		}
		
		DiagnosisDAO diagnosisdao = new DiagnosisDAO();
		
		//　診断結果を取得
		Diagnosis resultDiagnosis = diagnosisdao.findById(diaId);

		//　今回の結果をjspで呼び出せるようにリクエストスコープに保存する
		request.setAttribute("resultDiagnosis", resultDiagnosis);
				
		//　過去の結果履歴をDiagnosisDAOから取得してリクエストに保存する
		List<Diagnosis> historyList = diagnosisdao.
			findByUserIdOrderByDiagnosedAtDesc(user.getUserId());
		
		// 今回の診断結果（diaId）は「過去の診断結果」から除外して、それ以前だけ残す
		if (historyList != null) {
			historyList.removeIf(d -> d.getDiagnosisId() == diaId);
		}
		
		request.setAttribute("historyList", historyList);
				
		//　全体の統計結果をDiagnosisDAOから取得してリクエストに保存する
		List<DiagnosisDAO.AnimalTrend> animalStats = diagnosisdao.findAllAnimalTrends();
		
		// 回数が多い順に並び替え
		animalStats.sort((a, b) -> Integer.compare(b.getCount(), a.getCount()));
				
		request.setAttribute("animalStats", animalStats);
		/*animalStatsには全体の統計が入る*/
				
		//　結果画面へフォワード
		RequestDispatcher dispatcher = request.getRequestDispatcher("WEB-INF/jsp/result.jsp");
	    dispatcher.forward(request, response);
		}
	
}

