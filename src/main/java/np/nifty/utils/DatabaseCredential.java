package np.nifty.utils;

public class DatabaseCredential {
    private static final String DEFAULT_USERNAME = "root";
    private static final String DEFAULT_PASSWORD = "";
    private static final String DEFAULT_HOST = "localhost";
    private static final String DEFAULT_PORT = "3306";
    private static final String DEFAULT_DATABASE = "nifty";

    public static String getUsername() {
        return System.getenv().getOrDefault("DATABASE_USER", DEFAULT_USERNAME);
    }

    public static String getPassword() {
        return System.getenv().getOrDefault("DATABASE_PASSWORD", DEFAULT_PASSWORD);
    }

    public static String getDatabaseHost() {
        return System.getenv().getOrDefault("DATABASE_HOST", DEFAULT_HOST);
    }

    public static String getDatabasePort() {
        return System.getenv().getOrDefault("DATABASE_PORT", DEFAULT_PORT);
    }

    public static String getDatabaseName() {
        return System.getenv().getOrDefault("DATABASE_NAME", DEFAULT_DATABASE);
    }

    public static String getDatabaseURL() {
        return String.format(
            "jdbc:mysql://%s:%s/%s?allowPublicKeyRetrieval=true&useSSL=false&serverTimezone=UTC",
            getDatabaseHost(), getDatabasePort(), getDatabaseName());
    }
}
