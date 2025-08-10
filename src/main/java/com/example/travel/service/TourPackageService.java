package com.example.travel.service;

import com.example.travel.model.TourPackage;
import com.example.travel.repository.TourPackageRepository;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import java.util.List;

@Service
public class TourPackageService {
    
    @Autowired
    private TourPackageRepository tourPackageRepository;
    
    public TourPackage savePackage(TourPackage tourPackage) {
        return tourPackageRepository.save(tourPackage);
    }
    
    public List<TourPackage> getAllPackages() {
        return tourPackageRepository.findAll();
    }
    
    public List<TourPackage> getAvailablePackages() {
        return tourPackageRepository.findByAvailableTrue();
    }
    
    public TourPackage findById(Long id) {
        return tourPackageRepository.findById(id).orElse(null);
    }
    
    public void deletePackage(Long id) {
        tourPackageRepository.deleteById(id);
    }
    
    public List<TourPackage> searchByDestination(String destination) {
        return tourPackageRepository.findByDestinationContainingIgnoreCase(destination);
    }
}
