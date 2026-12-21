package dao;

import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.List;

import model.Choice;

public class ChoiceDAO {
	// チームのDB環境に合わせて書き換え
	private static final String JDBC_URL = "jdbc:mysql://localhost/keg_db";
	// private static final String JDBC_URL = "jdbc:mysql://192.168.1.28/keg_db";
	private static final String DB_USER = "keg_user";
	private static final String DB_PASS = "keg_pass";

	public List<Choice> findByQuestionId(int questionId) {
		List<Choice> choiceList = new ArrayList<>();

		String sql = "SELECT CHOICE_ID, QUESTION_ID, CHOICE_CODE, CHOICE_TEXT, SCORE "
		           + "FROM choices "
		           + "WHERE QUESTION_ID = ? "
		           + "ORDER BY CHOICE_CODE ASC";

		try {
			Class.forName("com.mysql.cj.jdbc.Driver");
		} catch (ClassNotFoundException e) {
			throw new IllegalStateException("MySQL JDBCドライバが見つかりません", e);
		}

		try (Connection conn = DriverManager.getConnection(JDBC_URL, DB_USER, DB_PASS);
			 PreparedStatement stmt = conn.prepareStatement(sql)) {

			stmt.setInt(1, questionId);

			try (ResultSet rs = stmt.executeQuery()) {
				while (rs.next()) {
					Choice choice = new Choice();
					choice.setChoiceId(rs.getInt("CHOICE_ID"));
					choice.setQuestionId(rs.getInt("QUESTION_ID"));
					choice.setChoiceCode(rs.getString("CHOICE_CODE"));
					choice.setChoiceText(rs.getString("CHOICE_TEXT"));
					choice.setScore(rs.getInt("SCORE"));
					choiceList.add(choice);
				}
			}

		} catch (SQLException e) {
			e.printStackTrace();
		}

		return choiceList;
	}
}