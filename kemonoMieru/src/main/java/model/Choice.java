package model;

import java.io.Serializable;

public class Choice implements Serializable {
	private int choiceId; // 選択肢ID
	private int questionId; // 質問ID
	private String choiceCode; // 選択肢コード（A～D）選択されたA～Dがanswer1,2,3に振り分けられる
	private String choiceText; // 選択肢テキスト
	private int score; // 配点

	public Choice() {
	}

	public Choice(int choiceId, int questionId, String choiceCode, String choiceText, int score) {
		this.choiceId = choiceId;
		this.questionId = questionId;
		this.choiceCode = choiceCode;
		this.choiceText = choiceText;
		this.score = score;
	}

	public int getChoiceId() {
		return choiceId;
	}

	public int getQuestionId() {
		return questionId;
	}

	public String getChoiceCode() {
		return choiceCode;
	}

	public String getChoiceText() {
		return choiceText;
	}

	public int getScore() {
		return score;
	}

	public void setChoiceId(int choiceId) {
		this.choiceId = choiceId;
	}

	public void setQuestionId(int questionId) {
		this.questionId = questionId;
	}

	public void setChoiceCode(String choiceCode) {
		this.choiceCode = choiceCode;
	}

	public void setChoiceText(String choiceText) {
		this.choiceText = choiceText;
	}

	public void setScore(int score) {
		this.score = score;
	}
}