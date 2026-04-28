package np.nifty.filter;

import java.io.File;
import java.io.IOException;
import java.util.Arrays;
import java.util.UUID;
import javax.servlet.Filter;
import javax.servlet.FilterChain;
import javax.servlet.FilterConfig;
import javax.servlet.ServletException;
import javax.servlet.ServletRequest;
import javax.servlet.ServletResponse;
import javax.servlet.annotation.WebFilter;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.Part;
import org.slf4j.Logger;
import org.slf4j.LoggerFactory;

/**
 * Filter to handle file uploads securely.
 * Sanitizes filenames, enforces size limits, and validates MIME types.
 */
@WebFilter("/upload/*")
public class FileUploadFilter implements Filter {

    private static final Logger logger = LoggerFactory.getLogger(FileUploadFilter.class);
    private static final String UPLOAD_DIR = "uploads";
    private static final long MAX_FILE_SIZE = 10 * 1024 * 1024; // 10MB
    private static final String[] ALLOWED_TYPES = {"image/jpeg", "image/png", "image/gif", "image/webp"};

    @Override
    public void init(FilterConfig filterConfig) throws ServletException {
        logger.info("FileUploadFilter initialized.");
    }

    @Override
    public void doFilter(ServletRequest request, ServletResponse response, FilterChain chain)
            throws IOException, ServletException {
        
        HttpServletRequest httpRequest = (HttpServletRequest) request;
        HttpServletResponse httpResponse = (HttpServletResponse) response;

        String contentType = httpRequest.getContentType();
        if (contentType == null || !contentType.startsWith("multipart/form-data")) {
            chain.doFilter(request, response);
            return;
        }

        try {
            // Note: Ensure the target Servlet has @MultipartConfig or web.xml equivalent
            Part filePart = httpRequest.getPart("file");
            if (filePart == null || filePart.getSize() == 0) {
                httpResponse.sendError(HttpServletResponse.SC_BAD_REQUEST, "No file provided or file is empty");
                return;
            }

            String fileMimeType = filePart.getContentType();
            if (!isAllowedType(fileMimeType)) {
                logger.warn("Blocked upload of invalid type: {}", fileMimeType);
                httpResponse.sendError(HttpServletResponse.SC_BAD_REQUEST, "Invalid file type. Allowed: JPEG, PNG, GIF, WebP");
                return;
            }

            if (filePart.getSize() > MAX_FILE_SIZE) {
                httpResponse.sendError(HttpServletResponse.SC_BAD_REQUEST, "File too large. Maximum size: 10MB");
                return;
            }

            String originalName = getFileName(filePart);
            String extension = getExtension(originalName);
            String safeName = UUID.randomUUID().toString() + extension;

            String uploadPath = httpRequest.getServletContext().getRealPath("/") + File.separator + UPLOAD_DIR;
            File uploadDir = new File(uploadPath);
            if (!uploadDir.exists() && !uploadDir.mkdirs()) {
                logger.error("Failed to create upload directory: {}", uploadPath);
                httpResponse.sendError(HttpServletResponse.SC_INTERNAL_SERVER_ERROR, "Server configuration error");
                return;
            }

            File storeFile = new File(uploadDir, safeName);
            filePart.write(storeFile.getAbsolutePath());

            logger.info("File uploaded successfully: {} -> {}", originalName, safeName);

            request.setAttribute("uploadedFile", UPLOAD_DIR + "/" + safeName);
            request.setAttribute("originalFileName", originalName);

            chain.doFilter(request, response);

        } catch (IllegalStateException e) {
            logger.error("Multipart configuration missing or file too large: {}", e.getMessage());
            httpResponse.sendError(HttpServletResponse.SC_BAD_REQUEST, "Invalid upload request");
        } catch (Exception e) {
            logger.error("File upload failed", e);
            httpResponse.sendError(HttpServletResponse.SC_INTERNAL_SERVER_ERROR, "Upload failed due to an internal error");
        }
    }

    private boolean isAllowedType(String contentType) {
        return contentType != null && Arrays.asList(ALLOWED_TYPES).contains(contentType);
    }

    private String getFileName(Part part) {
        for (String content : part.getHeader("content-disposition").split(";")) {
            if (content.trim().startsWith("filename")) {
                String name = content.substring(content.indexOf('=') + 1).trim().replace("\"", "");
                // Basic sanitization to prevent path traversal
                return new File(name).getName();
            }
        }
        return "unknown";
    }

    private String getExtension(String fileName) {
        int dotIndex = fileName.lastIndexOf('.');
        return (dotIndex >= 0) ? fileName.substring(dotIndex).toLowerCase() : "";
    }

    @Override
    public void destroy() {
    }
}