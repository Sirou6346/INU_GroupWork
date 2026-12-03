package model;

import java.io.Serializable;

public class Animal implements Serializable {
    private int animalId;       // ANIMAL_ID
    private String animalName;  // ANIMAL_NAME
    private String description; // DESCRIPTION
    private String imagePath;   // IMAGE_PATH
    private int totalScore;     // TOTAL_SCORE（3～12）

    // 結果画面の全体傾向（円グラフ）集計用フィールド
    private int count;          // 診断件数
    private double percentage;  // 診断割合（％）

    public Animal() {}

    public Animal(int animalId, String animalName, String description, String imagePath, int totalScore) {
        this.animalId = animalId;
        this.animalName = animalName;
        this.description = description;
        this.imagePath = imagePath;
        this.totalScore = totalScore;
    }

    public int getAnimalId() { return animalId; }
    public String getAnimalName() { return animalName; }
    public String getDescription() { return description; }
    public String getImagePath() { return imagePath; }
    public int getTotalScore() { return totalScore; }
    public int getCount() { return count; }
    public double getPercentage() { return percentage; }
    
    
    public void setAnimalId(int animalId) { this.animalId = animalId; }
    public void setAnimalName(String animalName) { this.animalName = animalName; }
    public void setDescription(String description) { this.description = description; }
    public void setImagePath(String imagePath) { this.imagePath = imagePath; }
    public void setTotalScore(int totalScore) { this.totalScore = totalScore; }
    public void setCount(int count) { this.count = count; }
    public void setPercentage(double percentage) { this.percentage = percentage; }
}