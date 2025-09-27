package example;

public class user {
    private int id;
    private String fullname;
    private String email;
    private String username;
    private int regnumber;

    // Constructor for existing user (with ID)
    public user(int id, String fullname, String email, String username, int regnumber) {
        this.id = id;
        this.fullname = fullname;
        this.email = email;
        this.username = username;
        this.regnumber = regnumber;
    }

    // Constructor for new user (without ID)
    public user(String fullname, String email, String username, int regnumber) {
        this.fullname = fullname;
        this.email = email;
        this.username = username;
        this.regnumber = regnumber;
    }

    // Getters
    public int getId() { return id; }
    public String getFullname() { return fullname; }
    public String getEmail() { return email; }
    public String getUsername() { return username; }
    public int getRegnumber() { return regnumber; }

    // Optionally: Setters (if you need to modify fields later)
    public void setId(int id) { this.id = id; }
    public void setFullname(String fullname) { this.fullname = fullname; }
    public void setEmail(String email) { this.email = email; }
    public void setUsername(String username) { this.username = username; }
    public void setRegnumber(int regnumber) { this.regnumber = regnumber; }
}
