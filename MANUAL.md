# Nifty - Manual Deployment Guide

## Prerequisites

- Java 21
- Apache Maven 3.6+
- Apache Tomcat 9
- MySQL 8.x (or Docker for MySQL)

---

## 1. Database Setup

### Option A: Using Docker MySQL
```bash
docker run -d \
  --name nifty-mysql \
  -e MYSQL_ROOT_PASSWORD= \
  -e MYSQL_DATABASE=nifty \
  -p 3306:3306 \
  mysql:8.1
```

### Option B: Local MySQL
Create a MySQL instance running on `localhost:3306`.

### Initialize Database
```bash
mysql -u root -p < schema.sql
```

This creates:
- Database `nifty`
- All required tables (admin, category, customer, product, order, orderItem, payment, cartItem)
- Sample data (1 admin, 4 categories, 6 products)

---

## 2. Build the Application

```bash
mvn clean package
```

The WAR file will be created at: `target/nifty.war`

---

## 3. Deploy to Tomcat

### Option A: Copy WAR File
```bash
cp target/nifty.war $CATALINA_HOME/webapps/
```

### Option B: Tomcat Manager
1. Open `http://localhost:8080/manager/html`
2. Login with Tomcat credentials
3. Upload `target/nifty.war`

### Option C: IDE (IntelliJ/Eclipse)
1. Add Tomcat server configuration
2. Deploy the project
3. Run/Debug

---

## 4. Environment Variables

Configure these if your database setup differs from defaults:

| Variable | Default | Description |
|----------|---------|-------------|
| DATABASE_HOST | localhost | MySQL host |
| DATABASE_PORT | 3306 | MySQL port |
| DATABASE_NAME | nifty | Database name |
| DATABASE_USER | root | Database user |
| DATABASE_PASSWORD | (empty) | Database password |

For IDE deployment, set these in Run Configuration.

---

## 5. Verify Deployment

Access the application at: `http://localhost:8080/nifty`

---

## 6. Default Credentials

### Admin Account
- URL: `http://localhost:8080/nifty/admin/login.jsp`
- Username: `admin`
- Password: `admin123`

### Customer (create your own via registration)

---

## Project Structure

```
src/main/
├── java/np/nifty/
│   ├── bean/          # Data transfer objects
│   ├── controller/    # Servlets
│   ├── dao/           # Database access
│   ├── filter/        # Servlet filters
│   ├── model/         # Domain models
│   └── utils/         # Utilities
└── webapp/            # JSP pages and assets
```

---

## Common Issues

**MySQL connection refused**: Ensure MySQL is running and port 3306 is accessible.

**Database not found**: Run `schema.sql` to create the database and tables.

**Environment variable errors**: Check that environment variables are set correctly or use defaults.

**Tomcat not starting**: Check logs at `$CATALINA_HOME/logs/catalina.out`