package model;

import java.io.Serializable;

public class Animal implements Serializable {
    private int animalId;       // 動物ID
    private String animalName;  // 動物名
    private String description; // 説明
    private String imagePath;   // 画像
    private int totalScore;     // 合計点（3～12）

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
    
    // Getter（値の取得）
    public int getAnimalId() { return animalId; }
    public String getAnimalName() { return animalName; }
    public String getDescription() { return description; }
    public String getImagePath() { return imagePath; }
    public int getTotalScore() { return totalScore; }
    public int getCount() { return count; }
    public double getPercentage() { return percentage; }
    
    // Setter（値の設定）
    public void setAnimalId(int animalId) { this.animalId = animalId; }
    public void setAnimalName(String animalName) { this.animalName = animalName; }
    public void setDescription(String description) { this.description = description; }
    public void setImagePath(String imagePath) { this.imagePath = imagePath; }
    public void setTotalScore(int totalScore) { this.totalScore = totalScore; }
    public void setCount(int count) { this.count = count; }
    public void setPercentage(double percentage) { this.percentage = percentage; }
}