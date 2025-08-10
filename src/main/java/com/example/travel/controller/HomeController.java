package com.example.travel.controller;

import com.example.travel.model.TourPackage;
import com.example.travel.service.TourPackageService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import java.util.List;

@Controller
public class HomeController {
    
    @Autowired
    private TourPackageService tourPackageService;
    
    @GetMapping("/")
    public String home(Model model) {
        List<TourPackage> packages = tourPackageService.getAvailablePackages();
        model.addAttribute("packages", packages);
        return "index";
    }
    
    @GetMapping("/destinations")
    public String destinations(Model model) {
        List<TourPackage> packages = tourPackageService.getAvailablePackages();
        model.addAttribute("packages", packages);
        return "destinations";
    }
}
