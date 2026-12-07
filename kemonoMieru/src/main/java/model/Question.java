package model;

import java.io.Serializable;
import java.util.ArrayList;
import java.util.List;

public class Question implements Serializable {
	private int questionId;                            // 質問ID
	private String questionText;                       // 質問内容
	private List<Choice> choices = new ArrayList<>();  // 選択肢一覧（各問4択）

	public Question() {}

	public Question(int questionId, String questionText, List<Choice> choices) {
		this.questionId = questionId;
		this.questionText = questionText;
		if (choices != null) {
			this.choices = choices;
		}
	}

	public int getQuestionId() { return questionId; }
	public String getQuestionText() { return questionText; }
	public List<Choice> getChoices() { return choices; }

	public void setQuestionId(int questionId) { this.questionId = questionId; }
	public void setQuestionText(String questionText) { this.questionText = questionText; }
	public void setChoices(List<Choice> choices) { this.choices = choices; }
}