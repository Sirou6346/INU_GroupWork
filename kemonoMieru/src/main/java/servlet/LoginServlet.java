package servlet;

import java.io.IOException;

import jakarta.servlet.RequestDispatcher;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

import dao.UserDAO;
import model.User;


@WebServlet({"/LoginServlet", ""})
public class LoginServlet extends HttpServlet {
	private static final long serialVersionUID = 1L;
       
    
	protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		RequestDispatcher dispatcher = request.getRequestDispatcher("WEB-INF/jsp/login.jsp");
		dispatcher.forward(request, response);
	}

	//　Login.jspで「ログイン」をクリックすると飛んでくる
	protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		
		request.setCharacterEncoding("UTF-8");
		//　パラメーターからユーザー名、パスワードをもってくる
		String name = request.getParameter("name");
		String pass = request.getParameter("pass");
		
		//　Userインスタンスにユーザー名、パスワードを渡す
		User user = new User(name, pass);
		
		//　パスワードが一致してるかの確認
		if ("1234".equals(pass)) {
			HttpSession session = request.getSession();
			session.setAttribute("user", user);
			
			//　データベースにユーザー名を保存する
			UserDAO dao = new UserDAO();
			dao.insert(user);
			
<<<<<<< HEAD
			//　トップ画面へフォワード
			RequestDispatcher dispatcher = request.getRequestDispatcher("WEB-INF/jsp/Top.jsp");
=======
			//　⑧トップ画面へフォワード
			RequestDispatcher dispatcher = request.getRequestDispatcher("WEB-INF/jsp/top.jsp");
>>>>>>> branch 'main' of https://github.com/Okada0102/KEMONOMIERU.git
			dispatcher.forward(request, response);
			
		}else {
			//　パスワードが違ったらログイン画面に戻る
			request.setAttribute("errmsg", "パスワードが一致しません");
			RequestDispatcher dispatcher = request.getRequestDispatcher("WEB-INF/jsp/login.jsp");
			dispatcher.forward(request, response);
		}
		
	}

}
