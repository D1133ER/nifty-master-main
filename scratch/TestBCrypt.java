import org.mindrot.jbcrypt.BCrypt;

public class TestBCrypt {
    public static void main(String[] args) {
        String password = "admin123";
        String hash = "$2a$12$N9qo8uLOickgx2ZMRZoMyeIjZAgNI9Xf99m284p866Wst6U/E9E8G";
        System.out.println("Match: " + BCrypt.checkpw(password, hash));
    }
}
