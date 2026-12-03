package dao;

import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.List;

import model.Choice;
import model.Question;

public class QuestionDAO {
    // チームのDB環境に合わせて書き換え
    private static final String JDBC_URL = "jdbc:mysql://localhost:3306/ケモノミエールDB名?useSSL=false&serverTimezone=Asia/Tokyo&characterEncoding=utf8mb4";
    private static final String DB_USER = "db_user";
    private static final String DB_PASS = "db_password";

    public List<Question> findActiveQuestions() {
        List<Question> questionList = new ArrayList<>();

        String questionSql =
                "SELECT QUESTION_ID, QUESTION_NO, QUESTION_TEXT, IS_ACTIVE " +
                "FROM QUESTIONS " +
                "WHERE IS_ACTIVE = 1 " +
                "ORDER BY QUESTION_NO ASC " +
                "LIMIT 3";

        String choiceSql =
                "SELECT CHOICE_ID, QUESTION_ID, CHOICE_CODE, CHOICE_TEXT, SCORE " +
                "FROM CHOICES " +
                "WHERE QUESTION_ID = ? " +
                "ORDER BY CHOICE_CODE ASC";

        try {
            Class.forName("com.mysql.cj.jdbc.Driver");
        } catch (ClassNotFoundException e) {
            throw new IllegalStateException("MySQL JDBCドライバが見つかりません", e);
        }

        try (Connection conn = DriverManager.getConnection(JDBC_URL, DB_USER, DB_PASS);
             PreparedStatement qStmt = conn.prepareStatement(questionSql);
             ResultSet qRs = qStmt.executeQuery()) {

            while (qRs.next()) {
                Question question = new Question();
                question.setQuestionId(qRs.getInt("QUESTION_ID"));
                question.setQuestionNo(qRs.getInt("QUESTION_NO"));
                question.setQuestionText(qRs.getString("QUESTION_TEXT"));
                question.setIsActive(qRs.getInt("IS_ACTIVE"));

                List<Choice> choices = new ArrayList<>();
                try (PreparedStatement cStmt = conn.prepareStatement(choiceSql)) {
                    cStmt.setInt(1, question.getQuestionId());
                    try (ResultSet cRs = cStmt.executeQuery()) {
                        while (cRs.next()) {
                            Choice choice = new Choice();
                            choice.setChoiceId(cRs.getInt("CHOICE_ID"));
                            choice.setQuestionId(cRs.getInt("QUESTION_ID"));
                            choice.setChoiceCode(cRs.getString("CHOICE_CODE"));
                            choice.setChoiceText(cRs.getString("CHOICE_TEXT"));
                            choice.setScore(cRs.getInt("SCORE"));
                            choices.add(choice);
                        }
                    }
                }

                question.setChoices(choices);
                questionList.add(question);
            }

        } catch (SQLException e) {
            e.printStackTrace();
        }

        return questionList;
    }
}