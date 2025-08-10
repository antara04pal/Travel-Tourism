package com.example.travel.controller;

import com.example.travel.model.Contact;
import com.example.travel.service.ContactService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.*;

@Controller
public class ContactController {
    
    @Autowired
    private ContactService contactService;
    
    @GetMapping("/contact")
    public String contactPage() {
        return "contact";
    }
    
    @PostMapping("/contact")
    public String submitContact(@RequestParam String name,
                               @RequestParam String email,
                               @RequestParam String subject,
                               @RequestParam String message,
                               Model model) {
        Contact contact = new Contact(name, email, subject, message);
        contactService.saveContact(contact);
        
        model.addAttribute("success", "Thank you for contacting us! We will get back to you soon.");
        return "contact";
    }
}
