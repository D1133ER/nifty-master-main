# 🛍️ Nifty - Modern Premium E-commerce Platform

Nifty is a production-grade, Java-based e-commerce ecosystem designed with a focus on **security**, **scalability**, and **premium UI/UX**. Originally a legacy JSP application, it has been fully modernized into a robust platform leveraging modern architectural patterns and industry-standard security protocols.

---

## ✨ Key Features

### 🛡️ Advanced Security (OWASP Hardened)
*   **BCrypt Authentication**: State-of-the-art password hashing using `jbcrypt`.
*   **Global Security Headers**: Protection against Clickjacking (XFO), XSS (CSP), and MIME-sniffing.
*   **CSRF Protection**: Token-based defense for all state-changing operations (Login, Cart, Payments).
*   **Secure Session Management**: Hardened cookies with `HttpOnly` and `Secure` flags.

### 🏗️ Architectural Excellence
*   **Service Layer Pattern**: Decoupled business logic from controllers for improved maintainability.
*   **HikariCP Connection Pooling**: High-performance database throughput.
*   **Flyway Migrations**: Automated, versioned database schema management.
*   **Structured Logging**: Professional SLF4J + Logback logging system with file persistence.

### 🎨 Premium UI/UX
*   **Modern Design System**: Sleek glassmorphism aesthetic using Inter typography.
*   **NiftyToast Notifications**: Lightweight, real-time feedback system.
*   **AJAX-Powered Cart**: Seamless "Add to Cart" experience without page reloads.
*   **Responsive Design**: Fully optimized for mobile, tablet, and desktop viewing.

---

## 🚀 Getting Started

### Prerequisites
*   **Docker & Docker Compose**
*   **Maven 3.8+**
*   **JDK 11+**

### Deployment (Docker)
The easiest way to launch the entire stack is via Docker Compose:

1.  **Build the application**:
    ```bash
    mvn clean package
    ```
2.  **Start the containers**:
    ```bash
    docker compose up -d --build
    ```
3.  **Access Nifty**:
    Navigate to [http://localhost:8080](http://localhost:8080)

---

## 🛠 Tech Stack

| Layer | Technologies |
| :--- | :--- |
| **Core Backend** | Java Servlets, JSP, JSTL/EL |
| **Database** | MySQL 8.1, Flyway (Migrations) |
| **Performance** | HikariCP (Connection Pooling) |
| **Security** | BCrypt, CSRF Filters, Security Header Filters |
| **Logging** | SLF4J, Logback |
| **Frontend** | Vanilla JS, CSS3 (Custom Design System), Bootstrap 5 |
| **DevOps** | Docker, Docker Compose, Maven |

---

## 📂 Codebase Structure

```text
src/main/java/np/nifty/
├── controller/     # Slim Servlets (Request/Response mapping)
├── service/        # Business Logic & Validation
├── dao/            # Data Access Objects (JDBC)
├── model/          # Domain Entities (POJOs)
├── filter/         # Security, Auth, and File Upload Filters
└── utils/          # DB Connection, Security Utils, and Validations
```

---

## 📈 Monitoring & Maintenance

### Logs
The application uses structured logging. You can monitor logs in real-time or via the persistent log file:
*   **Console**: `docker logs -f nifty-master-main-app-1`
*   **File**: `logs/nifty.log` (mapped to the container volume)

### Database Migrations
Migrations are handled automatically on startup. To add a new schema change, create a versioned SQL file in:
`src/main/resources/db/migration/` (e.g., `V3__Add_Profile_Fields.sql`)

---

## 📄 License
This project is licensed under the MIT License - see the LICENSE file for details.

---
*Developed with ❤️ by the Nifty Engineering Team.*
