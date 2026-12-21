package dao;

import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.List;

import model.Animal;

public class AnimalDAO {
	// チームのDB環境に合わせて統一
	private static final String JDBC_URL = "jdbc:mysql://localhost/keg_db";
	// private static final String JDBC_URL = "jdbc:mysql://192.168.1.28/keg_db";
	private static final String DB_USER = "keg_user";
	private static final String DB_PASS = "keg_pass";

	// 合計点（3～12点）に一致する動物マスター情報を1件取得
	public Animal findByTotalScore(int totalScore) {
		Animal animal = null;

		String sql = "SELECT ANIMAL_ID, ANIMAL_NAME, DESCRIPTION, IMAGE_PATH, TOTAL_SCORE "
		           + "FROM animals "
		           + "WHERE TOTAL_SCORE = ?";

		try {
			Class.forName("com.mysql.cj.jdbc.Driver");
		} catch (ClassNotFoundException e) {
			throw new IllegalStateException("MySQL JDBCドライバが見つかりません", e);
		}

		try (Connection conn = DriverManager.getConnection(JDBC_URL, DB_USER, DB_PASS);
			 PreparedStatement stmt = conn.prepareStatement(sql)) {

			stmt.setInt(1, totalScore);

			try (ResultSet rs = stmt.executeQuery()) {
				if (rs.next()) {
					animal = new Animal();
					animal.setAnimalId(rs.getInt("ANIMAL_ID"));
					animal.setAnimalName(rs.getString("ANIMAL_NAME"));
					animal.setDescription(rs.getString("DESCRIPTION"));
					animal.setImagePath(rs.getString("IMAGE_PATH"));
					animal.setTotalScore(rs.getInt("TOTAL_SCORE"));
				}
			}

		} catch (SQLException e) {
			e.printStackTrace();
		}

		return animal;
	}

	// 全10種類の動物マスターを取得（合計点昇順：3～12点）
	public List<Animal> findAll() {
		List<Animal> animalList = new ArrayList<>();

		String sql = "SELECT ANIMAL_ID, ANIMAL_NAME, DESCRIPTION, IMAGE_PATH, TOTAL_SCORE "
		           + "FROM animals "
		           + "ORDER BY TOTAL_SCORE ASC";

		try {
			Class.forName("com.mysql.cj.jdbc.Driver");
		} catch (ClassNotFoundException e) {
			throw new IllegalStateException("MySQL JDBCドライバが見つかりません", e);
		}

		try (Connection conn = DriverManager.getConnection(JDBC_URL, DB_USER, DB_PASS);
			 PreparedStatement stmt = conn.prepareStatement(sql);
			 ResultSet rs = stmt.executeQuery()) {

			while (rs.next()) {
				Animal animal = new Animal();
				animal.setAnimalId(rs.getInt("ANIMAL_ID"));
				animal.setAnimalName(rs.getString("ANIMAL_NAME"));
				animal.setDescription(rs.getString("DESCRIPTION"));
				animal.setImagePath(rs.getString("IMAGE_PATH"));
				animal.setTotalScore(rs.getInt("TOTAL_SCORE"));
				animalList.add(animal);
			}

		} catch (SQLException e) {
			e.printStackTrace();
		}

		return animalList;
	}
}