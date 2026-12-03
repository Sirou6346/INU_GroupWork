package model;

import java.io.Serializable;
import java.util.ArrayList;
import java.util.List;

public class Question implements Serializable {
	private int questionId;
	private int questionNo; // 1～3
	private String questionText;
	private int isActive; // 1：有効, 0：無効
	private List<Choice> choices = new ArrayList<>();
	
	public Question() {}
	
	public Question(int questionId, int questionNo, String questionText, int isActive, List<Choice> choices) {
		this.questionId = questionId;
		this.questionNo = questionNo;
		this.questionText = questionText;
		this.isActive = isActive;
		if (choices != null) {
			this.choices = choices;
		}
	}
	
	public int getQuestionId() { return questionId; }
	public int getQuestionNo() { return questionNo; }
	public String getQuestionText() { return questionText; }
	public int getIsActive() { return isActive; }
	public List<Choice> getChoice() { return choices; }
	
	public void setQuestionId(int questionId) { this.questionId = questionId; }
	public void setQuestionNo(int questionNo) { this.questionNo = questionNo; }
	public void setQuestionText(String questionText) { this.questionText = questionText; }
	public void setIsActive(int isActive) { this.isActive = isActive; }
	public void setChoices(List<Choice> choices) { this.choices = choices; }
}
