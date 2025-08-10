package com.example.travel.service;

import com.example.travel.model.Contact;
import com.example.travel.repository.ContactRepository;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import java.util.List;

@Service
public class ContactService {
    
    @Autowired
    private ContactRepository contactRepository;
    
    public Contact saveContact(Contact contact) {
        return contactRepository.save(contact);
    }
    
    public List<Contact> getAllContacts() {
        return contactRepository.findAll();
    }
    
    public Contact findById(Long id) {
        return contactRepository.findById(id).orElse(null);
    }
    
    public void deleteContact(Long id) {
        contactRepository.deleteById(id);
    }
}
