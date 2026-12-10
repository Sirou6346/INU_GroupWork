package dao;

import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.List;

import model.Question;

public class QuestionDAO {
	// チームのDB環境に合わせて書き換え
	// private static final String JDBC_URL = "jdbc:mysql://localhost/keg_db";
	private static final String JDBC_URL = "jdbc:mysql://192.168.1.28/keg_db";
	private static final String DB_USER = "keg_user";
	private static final String DB_PASS = "keg_pass";

	public List<Question> findAllQuestions() {
		List<Question> questionList = new ArrayList<>();

		String sql = "SELECT QUESTION_ID, QUESTION_TEXT FROM QUESTIONS ORDER BY QUESTION_ID ASC LIMIT 3";

		try {
			Class.forName("com.mysql.cj.jdbc.Driver");
		} catch (ClassNotFoundException e) {
			throw new IllegalStateException("MySQL JDBCドライバが見つかりません", e);
		}

		try (Connection conn = DriverManager.getConnection(JDBC_URL, DB_USER, DB_PASS);
			 PreparedStatement stmt = conn.prepareStatement(sql);
			 ResultSet rs = stmt.executeQuery()) {

			while (rs.next()) {
				Question question = new Question();
				question.setQuestionId(rs.getInt("QUESTION_ID"));
				question.setQuestionText(rs.getString("QUESTION_TEXT"));
				questionList.add(question);
			}

		} catch (SQLException e) {
			e.printStackTrace();
		}

		return questionList;
	}
}