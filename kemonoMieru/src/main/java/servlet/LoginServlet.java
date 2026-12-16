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

@WebServlet({ "/LoginServlet", "" })
public class LoginServlet extends HttpServlet {
	private static final long serialVersionUID = 1L;

	protected void doGet(HttpServletRequest request, HttpServletResponse response)
			throws ServletException, IOException {
		RequestDispatcher dispatcher = request.getRequestDispatcher("/login.jsp");
		dispatcher.forward(request, response);
	}

	//　Login.jspで「ログイン」をクリックすると飛んでくる
	protected void doPost(HttpServletRequest request, HttpServletResponse response)
			throws ServletException, IOException {

		request.setCharacterEncoding("UTF-8");
		//　パラメーターからユーザー名、パスワードをもってくる
		String name = request.getParameter("name");
		String pass = request.getParameter("pass");

		// 名前が未入力の場合はエラーメッセージを出して /login.jsp へ戻す
		if (name == null || name.isBlank()) {
			request.setAttribute("errormsg", "ログインIDが入力されていません");
			RequestDispatcher dispatcher = request.getRequestDispatcher("/login.jsp");
			dispatcher.forward(request, response);
			return;
		}

		//　パスワードが一致してるかの確認
		if ("1234".equals(pass)) {
			try {

				//　Userインスタンスにユーザー名、パスワードを渡す
				User user = new User(name, pass);

				//　データベースにログインIDを保存する
				UserDAO dao = new UserDAO();
				dao.findOrInsert(user);

				HttpSession session = request.getSession();
				session.setAttribute("user", user);
				session.setAttribute("User_Id", user.getUserId());

				//　トップ画面へフォワード
				RequestDispatcher dispatcher = request.getRequestDispatcher("/WEB-INF/jsp/top.jsp");
				dispatcher.forward(request, response);

			} catch (Exception e) {
				// ★ データベースが繋がっていない場合はトップ画面へ行かず /login.jsp へ戻す
				e.printStackTrace();
				request.setAttribute("errormsg", "メンテナンス中のため、ログインできません");
				RequestDispatcher dispatcher = request.getRequestDispatcher("/login.jsp");
				dispatcher.forward(request, response);
			}

		} else {
			//　パスワードが違ったらログイン画面に戻る
			request.setAttribute("errmsg", "パスワードが一致しません");
			RequestDispatcher dispatcher = request.getRequestDispatcher("/login.jsp");
			dispatcher.forward(request, response);
		}

	}

}
