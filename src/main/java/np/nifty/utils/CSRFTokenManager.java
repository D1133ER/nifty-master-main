package np.nifty.utils;

import java.security.SecureRandom;
import java.util.Base64;
import javax.servlet.http.HttpSession;

/**
 * Utility for generating and managing CSRF tokens.
 */
public class CSRFTokenManager {

    private static final String CSRF_TOKEN_KEY = "csrfToken";
    private static final SecureRandom secureRandom = new SecureRandom();
    private static final Base64.Encoder base64Encoder = Base64.getUrlEncoder();

    /**
     * Generates a new random token.
     */
    private static String generateToken() {
        byte[] randomBytes = new byte[32];
        secureRandom.nextBytes(randomBytes);
        return base64Encoder.encodeToString(randomBytes);
    }

    /**
     * Gets the current CSRF token from the session, creating one if it doesn't exist.
     */
    public static String getTokenForSession(HttpSession session) {
        String token = (String) session.getAttribute(CSRF_TOKEN_KEY);
        if (token == null) {
            token = generateToken();
            session.setAttribute(CSRF_TOKEN_KEY, token);
        }
        return token;
    }

    /**
     * Validates if the provided token matches the one in the session.
     */
    public static boolean isValid(HttpSession session, String requestToken) {
        if (session == null || requestToken == null) {
            return false;
        }
        String sessionToken = (String) session.getAttribute(CSRF_TOKEN_KEY);
        return sessionToken != null && sessionToken.equals(requestToken);
    }
}
