package np.nifty.filter;

import java.io.IOException;
import java.util.Arrays;
import java.util.List;
import javax.servlet.Filter;
import javax.servlet.FilterChain;
import javax.servlet.FilterConfig;
import javax.servlet.ServletException;
import javax.servlet.ServletRequest;
import javax.servlet.ServletResponse;
import javax.servlet.annotation.WebFilter;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;
import np.nifty.utils.CSRFTokenManager;
import org.slf4j.Logger;
import org.slf4j.LoggerFactory;

/**
 * Filter to protect against Cross-Site Request Forgery (CSRF).
 * Validates the CSRF token on all state-changing HTTP methods.
 */
@WebFilter("/*")
public class CSRFFilter implements Filter {

    private static final Logger logger = LoggerFactory.getLogger(CSRFFilter.class);
    private static final List<String> PROTECTED_METHODS = Arrays.asList("POST", "PUT", "DELETE");

    @Override
    public void init(FilterConfig filterConfig) throws ServletException {
    }

    @Override
    public void doFilter(ServletRequest request, ServletResponse response, FilterChain chain)
            throws IOException, ServletException {
        
        HttpServletRequest httpRequest = (HttpServletRequest) request;
        HttpServletResponse httpResponse = (HttpServletResponse) response;
        String method = httpRequest.getMethod();

        // Always ensure a token exists in the session for any GET request (to be used in forms)
        HttpSession session = httpRequest.getSession(true);
        String token = CSRFTokenManager.getTokenForSession(session);
        httpRequest.setAttribute("csrfToken", token);

        if (PROTECTED_METHODS.contains(method.toUpperCase())) {
            String requestToken = httpRequest.getParameter("csrfToken");

            if (!CSRFTokenManager.isValid(session, requestToken)) {
                logger.warn("Potential CSRF attack detected from IP: {}. Method: {}, URI: {}", 
                    httpRequest.getRemoteAddr(), method, httpRequest.getRequestURI());
                httpResponse.sendError(HttpServletResponse.SC_FORBIDDEN, "CSRF token validation failed.");
                return;
            }
        }

        chain.doFilter(request, response);
    }

    @Override
    public void destroy() {
    }
}
