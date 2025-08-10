package com.example.travel.repository;

import com.example.travel.model.TourPackage;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.stereotype.Repository;
import java.util.List;

@Repository
public interface TourPackageRepository extends JpaRepository<TourPackage, Long> {
    List<TourPackage> findByAvailableTrue();
    List<TourPackage> findByDestinationContainingIgnoreCase(String destination);
}
