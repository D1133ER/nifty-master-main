package np.nifty.utils;

import com.zaxxer.hikari.HikariConfig;
import com.zaxxer.hikari.HikariDataSource;
import java.sql.Connection;
import java.sql.SQLException;
import org.flywaydb.core.Flyway;
import org.slf4j.Logger;
import org.slf4j.LoggerFactory;

/**
 * Singleton class for managing database connections using HikariCP.
 * Provides high-performance connection pooling.
 */
public class DatabaseConnection {

    private static final Logger logger = LoggerFactory.getLogger(DatabaseConnection.class);
    private static HikariDataSource dataSource;

    static {
        try {
            HikariConfig config = new HikariConfig();
            
            // Database credentials from environment variables or defaults
            String url = DatabaseCredential.getDatabaseURL();
            String username = DatabaseCredential.getUsername();
            String password = DatabaseCredential.getPassword();

            config.setJdbcUrl(url);
            config.setUsername(username);
            config.setPassword(password);
            config.setDriverClassName("com.mysql.cj.jdbc.Driver");

            // HikariCP Performance Settings
            config.addDataSourceProperty("cachePrepStmts", "true");
            config.addDataSourceProperty("prepStmtCacheSize", "250");
            config.addDataSourceProperty("prepStmtCacheSqlLimit", "2048");
            config.addDataSourceProperty("useServerPrepStmts", "true");
            
            // Connection Pool Settings
            config.setMaximumPoolSize(10);
            config.setMinimumIdle(2);
            config.setIdleTimeout(30000);
            config.setConnectionTimeout(20000);
            config.setLeakDetectionThreshold(60000);
            
            dataSource = new HikariDataSource(config);
            logger.info("HikariCP connection pool initialized successfully.");

            // Run Flyway Migrations
            Flyway flyway = Flyway.configure()
                .dataSource(dataSource)
                .locations("classpath:db/migration")
                .baselineOnMigrate(true)
                .load();
            flyway.migrate();
            logger.info("Flyway database migrations completed successfully.");
        } catch (Exception e) {
            logger.error("Failed to initialize HikariCP connection pool: ", e);
            throw new RuntimeException("Database connection pool initialization failed.");
        }
    }

    /**
     * Gets a connection from the pool.
     * @return A database connection.
     * @throws SQLException if a connection cannot be established.
     */
    public static Connection getConnection() throws SQLException {
        return dataSource.getConnection();
    }

    /**
     * Closes the data source. Should be called on application shutdown.
     */
    public static void closeDataSource() {
        if (dataSource != null) {
            dataSource.close();
        }
    }
}