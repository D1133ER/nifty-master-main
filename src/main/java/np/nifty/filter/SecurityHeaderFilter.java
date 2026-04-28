package np.nifty.filter;

import java.io.IOException;
import javax.servlet.Filter;
import javax.servlet.FilterChain;
import javax.servlet.FilterConfig;
import javax.servlet.ServletException;
import javax.servlet.ServletRequest;
import javax.servlet.ServletResponse;
import javax.servlet.annotation.WebFilter;
import javax.servlet.http.HttpServletResponse;

/**
 * Filter to add security headers to every HTTP response.
 * Protects against Clickjacking, MIME sniffing, and cross-site scripting.
 */
@WebFilter("/*")
public class SecurityHeaderFilter implements Filter {

    @Override
    public void init(FilterConfig filterConfig) throws ServletException {
    }

    @Override
    public void doFilter(ServletRequest request, ServletResponse response, FilterChain chain)
            throws IOException, ServletException {
        
        if (response instanceof HttpServletResponse) {
            HttpServletResponse httpResponse = (HttpServletResponse) response;

            // Prevent the browser from rendering the page in a frame (Clickjacking protection)
            httpResponse.setHeader("X-Frame-Options", "DENY");

            // Prevent the browser from sniffing the MIME type
            httpResponse.setHeader("X-Content-Type-Options", "nosniff");

            // Enable XSS protection in modern browsers (legacy fallback)
            httpResponse.setHeader("X-XSS-Protection", "1; mode=block");

            // Content Security Policy (Basic restrictive policy)
            // Allows scripts from same origin and some trusted CDNs (FontAwesome, Google Fonts)
            httpResponse.setHeader("Content-Security-Policy", 
                "default-src 'self'; " +
                "script-src 'self' 'unsafe-inline' https://kit.fontawesome.com; " +
                "style-src 'self' 'unsafe-inline' https://fonts.googleapis.com https://use.fontawesome.com; " +
                "font-src 'self' https://fonts.gstatic.com https://use.fontawesome.com; " +
                "img-src 'self' data: https://images.unsplash.com;");

            // Referrer Policy
            httpResponse.setHeader("Referrer-Policy", "strict-origin-when-cross-origin");
        }

        chain.doFilter(request, response);
    }

    @Override
    public void destroy() {
    }
}
