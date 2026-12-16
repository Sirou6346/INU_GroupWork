package dao;

import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.sql.Statement;

import model.User;

public class UserDAO {

	//データベースにアクセスするための情報
	// private final String JDBC_URL = "jdbc:mysql://localhost/keg_db";
	private static final String JDBC_URL = "jdbc:mysql://192.168.1.28/keg_db";
	private final String DB_USER = "keg_user";
	private final String DB_PASS = "keg_pass";

	// A. データベースにユーザー名を追加する
	public void insert(User user) {
		try {
			Class.forName("com.mysql.cj.jdbc.Driver");
		} catch (ClassNotFoundException e) {
			throw new IllegalStateException("JDBCドライバを読み込めませんでした");
		}

		String sql = "insert into users (user_name) values( ? )";
		try (Connection conn = DriverManager.getConnection(JDBC_URL, DB_USER, DB_PASS);
		        PreparedStatement stmt = conn.prepareStatement(sql, Statement.RETURN_GENERATED_KEYS)) {

			stmt.setString(1, user.getName());
			stmt.executeUpdate();


			//　データベースで自動で付けられたuser_idを取得してuserにセットする
			try (ResultSet keys = stmt.getGeneratedKeys()) {
				if (keys.next()) {
					int userId = keys.getInt(1);
					user.setUserId(userId);
				}
			}
			
		} catch (SQLException e) {
			e.printStackTrace();
			throw new RuntimeException(e); // DBエラーをLoginServletに知らせる
		}
	}

	// B. 既存ユーザーがいればその user_id を使い、なければユーザー名を追加して user_id をセットする
	public void findOrInsert(User user) {
		try {
			Class.forName("com.mysql.cj.jdbc.Driver");
		} catch (ClassNotFoundException e) {
			throw new IllegalStateException("JDBCドライバを読み込めませんでした");
		}

		String selectSql = "select user_id from users where user_name = ? limit 1";
		String insertSql = "insert into users (user_name) values( ? )";

		try (Connection conn = DriverManager.getConnection(JDBC_URL, DB_USER, DB_PASS)) {

			// 1. 同じユーザー名がすでにあるか探す
			try (PreparedStatement stmt = conn.prepareStatement(selectSql)) {
				stmt.setString(1, user.getName());
				try (ResultSet rs = stmt.executeQuery()) {
					if (rs.next()) {
						user.setUserId(rs.getInt("user_id"));
						return;
					}
				}
			}

			// 2. なければ新規登録して、採番された user_id を受け取る
			try (PreparedStatement stmt = conn.prepareStatement(insertSql, Statement.RETURN_GENERATED_KEYS)) {
				stmt.setString(1, user.getName());
				stmt.executeUpdate();
				try (ResultSet rs = stmt.getGeneratedKeys()) {
					if (rs.next()) {
						user.setUserId(rs.getInt(1));
					}
				}
			}

		} catch (SQLException e) {
			e.printStackTrace();
			throw new RuntimeException(e); // DBエラーをLoginServletに知らせる
		}
	}
}
