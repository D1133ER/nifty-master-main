package np.nifty.utils;

import org.mindrot.jbcrypt.BCrypt;

/**
 * Utility class for secure password hashing using BCrypt.
 * BCrypt is a one-way hashing function that is resistant to brute-force and rainbow table attacks.
 */
public class PasswordHasher {

    /**
     * Hashes a plain text password using BCrypt.
     * @param plainTextPassword The password to hash.
     * @return The hashed password.
     */
    public static String hashPassword(String plainTextPassword) {
        return BCrypt.hashpw(plainTextPassword, BCrypt.gensalt(12));
    }

    /**
     * Checks if a plain text password matches a previously hashed password.
     * @param plainTextPassword The password to check.
     * @param hashedResult The previously hashed password.
     * @return true if the password matches, false otherwise.
     */
    public static boolean checkPassword(String plainTextPassword, String hashedResult) {
        if (hashedResult == null || !hashedResult.startsWith("$2a$")) {
            // Support for legacy plain text passwords or corrupted hashes
            return false;
        }
        try {
            return BCrypt.checkpw(plainTextPassword, hashedResult);
        } catch (Exception e) {
            return false;
        }
    }
}
