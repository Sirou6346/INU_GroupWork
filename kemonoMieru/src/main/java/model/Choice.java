package model;

import java.io.Serializable;

public class Choice implements Serializable {
	private int choiceId;
	private int questionId;
	private String choiceCode; // "A"～"D"
	private String choiceText;
	private int score;
	
	public Choice() {}
	
	public Choice(int choiceId, int questionId, String choiceCode, String choiceText, int score) {
		this.choiceId = choiceId;
		this.questionId = questionId;
		this.choiceCode = choiceCode;
		this.choiceText = choiceText;
		this.score = score;
	}
	
	public int getChoiceId() { return choiceId; }
	public int getQestionId() { return questionId; }
	public String getChiceCode() { return choiceCode; }
	public String getChoiceText() { return choiceText; }
	public int getScore() { return score; }
	
	public void setChoiceId(int choiceId) { this.choiceId = choiceId; }
	public void setQuestionId(int questionId) { this.questionId = questionId; }
	public void setChoiceCode(String choiceCode) { this.choiceCode = choiceCode; }
	public void setChoiceText(String choiceText) { this.choiceText = choiceText; }
	public void setScore(int score) { this.score = score; }
}
