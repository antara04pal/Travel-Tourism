package com.example.travel.controller;

import com.example.travel.model.Booking;
import com.example.travel.model.TourPackage;
import com.example.travel.model.User;
import com.example.travel.service.BookingService;
import com.example.travel.service.TourPackageService;
import com.example.travel.service.UserService;
import jakarta.servlet.http.HttpSession;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.*;
import java.math.BigDecimal;
import java.util.List;
import org.slf4j.Logger;
import org.slf4j.LoggerFactory;

@Controller
@RequestMapping("/admin")
public class AdminController {
    
    private static final Logger logger = LoggerFactory.getLogger(AdminController.class);
    
    @Autowired
    private UserService userService;
    
    @Autowired
    private TourPackageService tourPackageService;
    
    @Autowired
    private BookingService bookingService;
    
    @GetMapping({"", "/"})
    public String adminRoot(HttpSession session) {
        logger.info("Admin root accessed");
        User user = (User) session.getAttribute("loggedInUser");
        if (user == null) {
            logger.warn("No user in session, redirecting to login");
            return "redirect:/login";
        }
        if (!"ADMIN".equals(user.getRole())) {
            logger.warn("User {} is not an admin, redirecting to login", user.getUsername());
            return "redirect:/login";
        }
        logger.info("Admin user {} accessing root, redirecting to dashboard", user.getUsername());
        return "redirect:/admin/dashboard";
    }
    
    @GetMapping("/dashboard")
    public String adminDashboard(HttpSession session, Model model) {
        logger.info("Admin dashboard accessed");
        User user = (User) session.getAttribute("loggedInUser");
        if (user == null) {
            logger.warn("No user in session, redirecting to login");
            return "redirect:/login";
        }
        if (!"ADMIN".equals(user.getRole())) {
            logger.warn("User {} is not an admin, redirecting to login", user.getUsername());
            return "redirect:/login";
        }
        
        try {
            List<User> users = userService.getAllUsers();
            List<TourPackage> packages = tourPackageService.getAllPackages();
            List<Booking> bookings = bookingService.getAllBookings();
            
            model.addAttribute("users", users);
            model.addAttribute("packages", packages);
            model.addAttribute("bookings", bookings);
            model.addAttribute("userCount", users.size());
            model.addAttribute("packageCount", packages.size());
            model.addAttribute("bookingCount", bookings.size());
            
            logger.info("Admin dashboard loaded with {} users, {} packages, {} bookings", 
                       users.size(), packages.size(), bookings.size());
            
            return "admin/dashboard";
        } catch (Exception e) {
            logger.error("Error loading admin dashboard", e);
            model.addAttribute("error", "Error loading dashboard data: " + e.getMessage());
            return "admin/dashboard";
        }
    }
    
    @GetMapping("/manage-users")
    public String manageUsers(HttpSession session, Model model) {
        logger.info("Manage users page accessed");
        User user = (User) session.getAttribute("loggedInUser");
        if (user == null || !"ADMIN".equals(user.getRole())) {
            return "redirect:/login";
        }
        
        try {
            List<User> users = userService.getAllUsers();
            model.addAttribute("users", users);
            logger.info("Loaded {} users for management", users.size());
            return "admin/manageUsers";
        } catch (Exception e) {
            logger.error("Error loading users", e);
            model.addAttribute("error", "Error loading users: " + e.getMessage());
            return "admin/manageUsers";
        }
    }
    
    @GetMapping("/manage-packages")
    public String managePackages(HttpSession session, Model model) {
        logger.info("Manage packages page accessed");
        User user = (User) session.getAttribute("loggedInUser");
        if (user == null || !"ADMIN".equals(user.getRole())) {
            return "redirect:/login";
        }
        
        try {
            List<TourPackage> packages = tourPackageService.getAllPackages();
            model.addAttribute("packages", packages);
            logger.info("Loaded {} packages for management", packages.size());
            return "admin/managePackages";
        } catch (Exception e) {
            logger.error("Error loading packages", e);
            model.addAttribute("error", "Error loading packages: " + e.getMessage());
            return "admin/managePackages";
        }
    }
    
    @PostMapping("/add-package")
    public String addPackage(@RequestParam String packageName,
                            @RequestParam String destination,
                            @RequestParam String description,
                            @RequestParam BigDecimal price,
                            @RequestParam Integer duration,
                            @RequestParam String imageUrl,
                            HttpSession session,
                            Model model) {
        logger.info("Add package request received");
        User user = (User) session.getAttribute("loggedInUser");
        if (user == null || !"ADMIN".equals(user.getRole())) {
            return "redirect:/login";
        }
        
        try {
            TourPackage tourPackage = new TourPackage(packageName, destination, description, price, duration, imageUrl);
            tourPackageService.savePackage(tourPackage);
            logger.info("Package {} added successfully", packageName);
            return "redirect:/admin/manage-packages";
        } catch (Exception e) {
            logger.error("Error adding package", e);
            model.addAttribute("error", "Error adding package: " + e.getMessage());
            return "redirect:/admin/manage-packages";
        }
    }
    
    @PostMapping("/delete-package")
    public String deletePackage(@RequestParam Long packageId, HttpSession session, Model model) {
        logger.info("Delete package request for ID: {}", packageId);
        User user = (User) session.getAttribute("loggedInUser");
        if (user == null || !"ADMIN".equals(user.getRole())) {
            return "redirect:/login";
        }
        
        try {
            tourPackageService.deletePackage(packageId);
            logger.info("Package with ID {} deleted successfully", packageId);
            return "redirect:/admin/manage-packages";
        } catch (Exception e) {
            logger.error("Error deleting package with ID {}", packageId, e);
            model.addAttribute("error", "Error deleting package: " + e.getMessage());
            return "redirect:/admin/manage-packages";
        }
    }
    
    @PostMapping("/delete-user")
    public String deleteUser(@RequestParam Long userId, HttpSession session, Model model) {
        logger.info("Delete user request for ID: {}", userId);
        User user = (User) session.getAttribute("loggedInUser");
        if (user == null || !"ADMIN".equals(user.getRole())) {
            return "redirect:/login";
        }
        
        try {
            userService.deleteUser(userId);
            logger.info("User with ID {} deleted successfully", userId);
            return "redirect:/admin/manage-users";
        } catch (Exception e) {
            logger.error("Error deleting user with ID {}", userId, e);
            model.addAttribute("error", "Error deleting user: " + e.getMessage());
            return "redirect:/admin/manage-users";
        }
    }
    
    // Test endpoint to bypass authentication for development
    @GetMapping("/test-access")
    public String testAdminAccess(HttpSession session) {
        logger.info("Test admin access - bypassing authentication for development");
        // Create a fake admin user for testing
        User testAdmin = new User();
        testAdmin.setId(1L);
        testAdmin.setUsername("admin");
        testAdmin.setRole("ADMIN");
        session.setAttribute("loggedInUser", testAdmin);
        logger.info("Test admin user created and stored in session");
        return "redirect:/admin/dashboard";
    }
}
