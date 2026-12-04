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

import dao.QuestionDAO;


@WebServlet("/ResultServlet")
public class ResultServlet extends HttpServlet {
	private static final long serialVersionUID = 1L;
       
   
	protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		
	}

	
	protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		
		//　②パラメータから選択肢３つを取得
		request.setCharacterEncoding("UTF-8");
		String answer1 = request.getParameter("answer1");
		String answer2 = request.getParameter("answer2");
		String answer3 = request.getParameter("answer3");
		
		//　③セッションスコープからユーザー情報を取得
		HttpSession session = request.getSession();
		//session.setAttribute("user", user);
		
		//　④選択肢をリストにいれる
		List<String> answerList = new ArrayList<>();
		answerList.add(answer1);
		answerList.add(answer2);
		answerList.add(answer3);
		
		//　⑤
		QuestionDAO dao = new QuestionDAO();
		// どの選択肢がどの動物の配点か一覧（choice table）をdaoでデータベースからとってくる
		
		
	}

}
