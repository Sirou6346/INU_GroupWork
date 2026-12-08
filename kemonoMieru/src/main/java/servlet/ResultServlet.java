package servlet;

import java.io.IOException;
import java.util.ArrayList;
import java.util.List;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

import dao.AnimalDAO;
import dao.ChoiceDAO;
import dao.DiagnosisDAO;
import dao.QuestionDAO;
import model.Animal;
import model.Choice;
import model.Question;
import model.User;


@WebServlet("/ResultServlet")
public class ResultServlet extends HttpServlet {
	private static final long serialVersionUID = 1L;
       
   
	protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		
	}

	
	protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		
		//　パラメータから選択肢３つを取得
		request.setCharacterEncoding("UTF-8");
		String answer1 = request.getParameter("answer1");
		String answer2 = request.getParameter("answer2");
		String answer3 = request.getParameter("answer3");
						
		//　セッションスコープからユーザー情報を取得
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
						
		//　選択肢をリストにいれる
		List<String> answerList = new ArrayList<>();
		answerList.add(answer1);
		answerList.add(answer2);
		answerList.add(answer3);
					
		//　DBから質問一覧と選択肢を取得し、各問の点数と合計点を計算
		QuestionDAO questionDAO = new QuestionDAO();
		ChoiceDAO choiceDAO = new ChoiceDAO();

		List<Question> questionList = questionDAO.findAllQuestions();
		/*findAllQuestionsでDBから質問idと質問内容をもってきて
		 * questionListにいれる*/
		List<Integer> scoreList = new ArrayList<>();
		/*選択肢３つの配点をいれるリストをつくる*/
		int totalScore = 0;
		/*合計点の初期化*/

		for (int i = 0; i < questionList.size(); i++) {
			int questionId = questionList.get(i).getQuestionId();
			/*i番目の質問idを取得する*/
			String selectedCode = answerList.get(i);
			/*i番目の質問でユーザーが選んだ選択肢を取得する*/
			int score = 0;

			List<Choice> choices = choiceDAO.findByQuestionId(questionId);
			/*i番目の質問idの選択肢４つを取得する*/

			for (Choice c : choices) {
				/*DBの４つの選択肢の中から、ユーザーが選んだ選択肢が
				 * 一致するまでループで探す*/
				if (selectedCode.equals(c.getChoiceCode())) {
					/*一致したらその選択肢の配点をscoreにいれる*/
					score = c.getScore();
					break;
				}
			}

			scoreList.add(score);
			/*i番目の得点をリストにいれる*/
			totalScore += score;
			/*合計点をだす*/
		}

		//　合計点と一致する動物の情報を取得
		AnimalDAO animaldao = new AnimalDAO();
		Animal resultAnimal = animaldao.findByTotalScore(totalScore);

		//　今回の結果をjspで呼び出せるようにリクエストスコープに保存する
		request.setAttribute("resultAnimal", resultAnimal);
		request.setAttribute("totalScore", totalScore);

		
		//　過去の結果履歴をDiagnosisDAOから取得してリクエストに保存する
		DiagnosisDAO diagnosisdao = new DiagnosisDAO();
//		List<Diagnosis> historyList = diagnosisdao.findByUserId(user.getUserId());
		/*DiagnosisDAOのfindByUserIdでDBから過去の記録取得する*/
		
//		request.setAttribute("historyList", historyList);
		
		//　全体の統計結果をDiagnosisDAOから取得してリクエストに保存する
//		Map<String, Integer> animalStats = diagnosisdao.countByAnimal();
		/*countByAnimalで集計した、動物毎の件数(例：ラッコ＝２)を取得する*/
		
//		request.setAttribute("animalStats", animalStats);
		/*animalStatsには全体の統計が入る*/
		
		//　結果画面へフォワード
		request.getRequestDispatcher("/WEB-INF/jsp/result.jsp").forward(request, response);
	}	
}

