package servlet;

import java.io.IOException;

import jakarta.servlet.RequestDispatcher;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

import model.User;


@WebServlet({"/Login", ""})
public class Login extends HttpServlet {
	private static final long serialVersionUID = 1L;
       
    
	protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		RequestDispatcher dispatcher = request.getRequestDispatcher("WEB-INF/jsp/Login.jsp");
		dispatcher.forward(request, response);
	}

	//　①Login.jspで「ログイン」をクリックすると飛んでくる
	protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		
		request.setCharacterEncoding("UTF-8");
		//　②パラメーターからユーザー名、パスワードをもってくる
		String name = request.getParameter("name");
		String pass = request.getParameter("pass");
		
		//　③Userインスタンスにユーザー名、パスワードを渡す
		User user = new User(name, pass);
		
		//　⑤パスワードが一致してるかの確認
		if ("1234".equals(pass)) {
			HttpSession session = request.getSession();
			session.setAttribute("user", user);
			
			//　⑥トップ画面へフォワード
			RequestDispatcher dispatcher = request.getRequestDispatcher("WEB-INF/jsp/Top.jsp");
			dispatcher.forward(request, response);
			
		}else {
			//　⑥パスワードが違ったらログイン画面に戻る
			RequestDispatcher dispatcher = request.getRequestDispatcher("WEB-INF/jsp/Login.jsp");
			dispatcher.forward(request, response);
		}
		
	}

}
