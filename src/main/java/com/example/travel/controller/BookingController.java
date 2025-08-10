package com.example.travel.controller;

import com.example.travel.model.Booking;
import com.example.travel.model.TourPackage;
import com.example.travel.model.User;
import com.example.travel.service.BookingService;
import com.example.travel.service.TourPackageService;
import jakarta.servlet.http.HttpSession;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.*;
import java.math.BigDecimal;
import java.time.LocalDate;
import java.util.List;

@Controller
public class BookingController {
    
    @Autowired
    private BookingService bookingService;
    
    @Autowired
    private TourPackageService tourPackageService;
    
    @GetMapping("/dashboard")
    public String dashboard(HttpSession session, Model model) {
        User user = (User) session.getAttribute("loggedInUser");
        if (user == null) {
            return "redirect:/login";
        }
        
        List<TourPackage> packages = tourPackageService.getAvailablePackages();
        List<Booking> userBookings = bookingService.getBookingsByUser(user);
        
        model.addAttribute("user", user);
        model.addAttribute("packages", packages);
        model.addAttribute("bookings", userBookings);
        return "dashboard";
    }
    
    @GetMapping("/bookings")
    public String bookings(HttpSession session, Model model) {
        User user = (User) session.getAttribute("loggedInUser");
        if (user == null) {
            return "redirect:/login";
        }
        
        List<Booking> userBookings = bookingService.getBookingsByUser(user);
        model.addAttribute("bookings", userBookings);
        return "bookings";
    }
    
    @PostMapping("/book-package")
    public String bookPackage(@RequestParam Long packageId,
                             @RequestParam String travelDate,
                             @RequestParam Integer numberOfPersons,
                             HttpSession session,
                             Model model) {
        User user = (User) session.getAttribute("loggedInUser");
        if (user == null) {
            return "redirect:/login";
        }
        
        TourPackage tourPackage = tourPackageService.findById(packageId);
        if (tourPackage == null) {
            model.addAttribute("error", "Package not found");
            return "dashboard";
        }
        
        BigDecimal totalAmount = tourPackage.getPrice().multiply(new BigDecimal(numberOfPersons));
        LocalDate travel = LocalDate.parse(travelDate);
        
        Booking booking = new Booking(user, tourPackage, travel, numberOfPersons, totalAmount);
        bookingService.saveBooking(booking);
        
        model.addAttribute("success", "Booking confirmed successfully!");
        return "redirect:/bookings";
    }
    
    @PostMapping("/cancel-booking")
    public String cancelBooking(@RequestParam Long bookingId, HttpSession session) {
        User user = (User) session.getAttribute("loggedInUser");
        if (user == null) {
            return "redirect:/login";
        }
        
        Booking booking = bookingService.findById(bookingId);
        if (booking != null && booking.getUser().getId().equals(user.getId())) {
            booking.setStatus("CANCELLED");
            bookingService.saveBooking(booking);
        }
        
        return "redirect:/bookings";
    }
}
