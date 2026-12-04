package model;

import java.io.Serializable;
import java.time.LocalDateTime;

public class Diagnosis implements Serializable {
	private static final long serialVersionUID = 1l;
	
	// --- DIAGNOSIS テーブル基本項目 ---
    private long diagnosisId;
    private int userId;
    private int animalId;
    private String answer1;
    private String answer2;
    private String answer3;
    private int score1;
    private int score2;
    private int score3;
    private int totalScore;
    private LocalDateTime diagnosedAt;
    
    // --- ANIMALS テーブル結合・画面表示用項目（結果・履歴一覧表示用） ---
    private String animalName;
    private String description;
    private String imagePath;
    
    public Diagnosis() {
    }
    
    // 新規保存用コンストラクタ
    public Diagnosis(int userId, int animalId,
    		String answer1, String answer2, String answer3,
    		int score1, int score2, int score3, int totalScore) {
    	this.userId = userId;
    	this.animalId = animalId;
    	this.answer1 = answer1;
        this.answer2 = answer2;
        this.answer3 = answer3;
        this.score1 = score1;
        this.score2 = score2;
        this.score3 = score3;
        this.totalScore = totalScore;
    }

	public long getDiagnosisId() {
		return diagnosisId;
	}

	public void setDiagnosisId(long diagnosisId) {
		this.diagnosisId = diagnosisId;
	}

	public int getUserId() {
		return userId;
	}

	public void setUserId(int userId) {
		this.userId = userId;
	}

	public int getAnimalId() {
		return animalId;
	}

	public void setAnimalId(int animalId) {
		this.animalId = animalId;
	}

	public String getAnswer1() {
		return answer1;
	}

	public void setAnswer1(String answer1) {
		this.answer1 = answer1;
	}

	public String getAnswer2() {
		return answer2;
	}

	public void setAnswer2(String answer2) {
		this.answer2 = answer2;
	}

	public String getAnswer3() {
		return answer3;
	}

	public void setAnswer3(String answer3) {
		this.answer3 = answer3;
	}

	public int getScore1() {
		return score1;
	}

	public void setScore1(int score1) {
		this.score1 = score1;
	}

	public int getScore2() {
		return score2;
	}

	public void setScore2(int score2) {
		this.score2 = score2;
	}

	public int getScore3() {
		return score3;
	}

	public void setScore3(int score3) {
		this.score3 = score3;
	}

	public int getTotalScore() {
		return totalScore;
	}

	public void setTotalScore(int totalScore) {
		this.totalScore = totalScore;
	}

	public LocalDateTime getDiagnosedAt() {
		return diagnosedAt;
	}

	public void setDiagnosedAt(LocalDateTime diagnosedAt) {
		this.diagnosedAt = diagnosedAt;
	}

	public String getAnimalName() {
		return animalName;
	}

	public void setAnimalName(String animalName) {
		this.animalName = animalName;
	}

	public String getDescription() {
		return description;
	}

	public void setDescription(String description) {
		this.description = description;
	}

	public String getImagePath() {
		return imagePath;
	}

	public void setImagePath(String imagePath) {
		this.imagePath = imagePath;
	}
    
}
