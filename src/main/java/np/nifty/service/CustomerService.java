package np.nifty.service;

import np.nifty.dao.CustomerDAO;
import np.nifty.model.Customer;
import np.nifty.utils.ValidationUtils;
import org.slf4j.Logger;
import org.slf4j.LoggerFactory;

/**
 * Service layer for Customer-related business logic.
 * Decouples Controllers from DAOs.
 */
public class CustomerService {

    private static final Logger logger = LoggerFactory.getLogger(CustomerService.class);
    private final CustomerDAO customerDAO;

    public CustomerService() {
        this.customerDAO = new CustomerDAO();
    }

    /**
     * Authenticates a customer.
     */
    public Customer login(String email, String password) {
        if (ValidationUtils.isEmpty(email) || ValidationUtils.isEmpty(password)) {
            return null;
        }
        return customerDAO.login(email, password);
    }

    /**
     * Registers a new customer with validation.
     */
    public String register(Customer customer) {
        if (!ValidationUtils.isValidEmail(customer.getEmail())) {
            return "Invalid email format.";
        }
        if (!ValidationUtils.isStrongPassword(customer.getPassword())) {
            return "Password must be at least 8 characters long.";
        }
        if (ValidationUtils.isEmpty(customer.getFirst_name()) || ValidationUtils.isEmpty(customer.getLast_name())) {
            return "First and last name are required.";
        }

        Customer existing = customerDAO.getCustomerByEmail(customer.getEmail());
        if (existing != null) {
            return "Email already exists.";
        }

        if (customerDAO.register(customer)) {
            logger.info("Successfully registered new customer: {}", customer.getEmail());
            return "SUCCESS";
        } else {
            return "Registration failed due to a system error.";
        }
    }

    public Customer getCustomerById(String id) {
        return customerDAO.getCustomerById(id);
    }
}
