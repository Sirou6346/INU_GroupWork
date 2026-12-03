package dao;

import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.PreparedStatement;
import java.sql.SQLException;

import model.User;

public class UserDAO {

	//データベースにアクセスするための情報
	private final String JDBC_URL = "jdbc:mysql://localhost/keg_db";
	private final String DB_USER = "keg_user";
	private final String DB_PASS = "keg_pass";
	
	//　⑦データベースにユーザー名を追加する
	public void insert(User user) {
		String sql = "insert into users (name) values( ? )";
		try (Connection conn = DriverManager.getConnection(JDBC_URL, DB_USER, DB_PASS);
		        PreparedStatement stmt = conn.prepareStatement(sql)) {
			stmt.setString(1, user.getName());
			stmt.executeUpdate();
			
		} catch (SQLException e) {
		     e.printStackTrace();
		}
	}
}
