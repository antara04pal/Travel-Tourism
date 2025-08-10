package com.example.travel.service;

import com.example.travel.model.TourPackage;
import com.example.travel.model.User;
import com.example.travel.repository.TourPackageRepository;
import com.example.travel.repository.UserRepository;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.boot.CommandLineRunner;
import org.springframework.stereotype.Component;
import java.math.BigDecimal;

@Component
public class DataLoader implements CommandLineRunner {
    
    @Autowired
    private TourPackageRepository tourPackageRepository;
    
    @Autowired
    private UserRepository userRepository;
    
    @Override
    public void run(String... args) throws Exception {
        // Create admin user if not exists
        if (!userRepository.existsByUsername("admin")) {
            User admin = new User("admin", "admin123", "admin@travelhub.com", "Administrator", "ADMIN");
            userRepository.save(admin);
        }
        
        // Create sample tour packages if none exist
        if (tourPackageRepository.count() == 0) {
            TourPackage package1 = new TourPackage(
                "Goa Beach Paradise", 
                "Goa", 
                "Experience the beautiful beaches, vibrant nightlife, and rich culture of Goa. Perfect for couples and families looking for a tropical getaway.",
                new BigDecimal("15000"), 
                5, 
                "https://images.unsplash.com/photo-1512343879784-a960bf40e7f2?ixlib=rb-4.0.3&auto=format&fit=crop&w=500&q=80"
            );
            
            TourPackage package2 = new TourPackage(
                "Kashmir Valley Adventure", 
                "Kashmir", 
                "Discover the breathtaking beauty of Kashmir with snow-capped mountains, serene lakes, and lush valleys. An unforgettable Himalayan experience.",
                new BigDecimal("25000"), 
                7, 
                "https://images.unsplash.com/photo-1506905925346-21bda4d32df4?ixlib=rb-4.0.3&auto=format&fit=crop&w=500&q=80"
            );
            
            TourPackage package3 = new TourPackage(
                "Rajasthan Royal Heritage", 
                "Rajasthan", 
                "Explore the royal palaces, magnificent forts, and vibrant culture of Rajasthan. Experience the land of kings and queens.",
                new BigDecimal("20000"), 
                6, 
                "https://images.unsplash.com/photo-1577717903315-1691ae25ab3f?ixlib=rb-4.0.3&auto=format&fit=crop&w=500&q=80"
            );
            
            TourPackage package4 = new TourPackage(
                "Kerala Backwaters Cruise", 
                "Kerala", 
                "Sail through the tranquil backwaters of Kerala, experience Ayurvedic treatments, and enjoy the God's Own Country.",
                new BigDecimal("18000"), 
                4, 
                "https://images.unsplash.com/photo-1602216056096-3b40cc0c9944?ixlib=rb-4.0.3&auto=format&fit=crop&w=500&q=80"
            );
            
            TourPackage package5 = new TourPackage(
                "Himachal Mountain Escape", 
                "Himachal Pradesh", 
                "Experience the pristine beauty of Himachal Pradesh with adventure activities, scenic landscapes, and peaceful hill stations.",
                new BigDecimal("22000"), 
                8, 
                "https://images.unsplash.com/photo-1506905925346-21bda4d32df4?ixlib=rb-4.0.3&auto=format&fit=crop&w=500&q=80"
            );
            
            tourPackageRepository.save(package1);
            tourPackageRepository.save(package2);
            tourPackageRepository.save(package3);
            tourPackageRepository.save(package4);
            tourPackageRepository.save(package5);
        }
    }
}
