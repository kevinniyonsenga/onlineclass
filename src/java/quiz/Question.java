package quiz;

public class Question {
    private int id;
    private String text;
    private String[] options;
    private String correctAnswer;
    private int points;
    private String userAnswer;
    
    public String getUserAnswer() {
        String userAnswer = null;
    return userAnswer;
}

    
    
    
    
public void setUserAnswer(String userAnswer) {
    this.userAnswer = userAnswer;
}
    // Constructors
    public Question() {}
    
    public Question(int id, String text, String[] options, String correctAnswer, int points) {
        this.id = id;
        this.text = text;
        this.options = options;
        this.correctAnswer = correctAnswer;
        this.points = points;
    }
    
    // Getters and Setters
    public int getId() { return id; }
    public void setId(int id) { this.id = id; }
    
    public String getText() { return text; }
    public void setText(String text) { this.text = text; }
    
    public String[] getOptions() { return options; }
    public void setOptions(String[] options) { this.options = options; }
    
    public String getCorrectAnswer() { return correctAnswer; }
    public void setCorrectAnswer(String correctAnswer) { this.correctAnswer = correctAnswer; }
    
    public int getPoints() { return points; }
    public void setPoints(int points) { this.points = points; }
}