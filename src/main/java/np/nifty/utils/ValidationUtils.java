package np.nifty.utils;

import java.util.regex.Pattern;

/**
 * Utility for input validation across the application.
 */
public class ValidationUtils {

    private static final Pattern EMAIL_PATTERN = 
        Pattern.compile("^[A-Z0-9._%+-]+@[A-Z0-9.-]+\\.[A-Z]{2,6}$", Pattern.CASE_INSENSITIVE);

    /**
     * Checks if a string is null or empty (after trimming).
     */
    public static boolean isEmpty(String str) {
        return str == null || str.trim().isEmpty();
    }

    /**
     * Validates email format.
     */
    public static boolean isValidEmail(String email) {
        if (isEmpty(email)) return false;
        return EMAIL_PATTERN.matcher(email).matches();
    }

    /**
     * Validates password strength (minimum 8 chars).
     */
    public static boolean isStrongPassword(String password) {
        return !isEmpty(password) && password.length() >= 8;
    }

    /**
     * Validates price is positive.
     */
    public static boolean isValidPrice(double price) {
        return price >= 0;
    }

    /**
     * Sanitizes input for display (basic XSS prevention fallback).
     */
    public static String sanitize(String input) {
        if (input == null) return "";
        return input.replaceAll("<", "&lt;").replaceAll(">", "&gt;");
    }
}
