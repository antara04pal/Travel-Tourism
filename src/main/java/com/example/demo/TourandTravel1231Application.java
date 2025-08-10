package com.example.demo;

import org.springframework.boot.SpringApplication;
import org.springframework.boot.autoconfigure.SpringBootApplication;
import org.springframework.boot.autoconfigure.domain.EntityScan;
import org.springframework.data.jpa.repository.config.EnableJpaRepositories;

@SpringBootApplication(scanBasePackages = {"com.example.demo", "com.example.travel"})
@EntityScan("com.example.travel.model")
@EnableJpaRepositories("com.example.travel.repository")
public class TourandTravel1231Application {

	public static void main(String[] args) {
		SpringApplication.run(TourandTravel1231Application.class, args);
	}

}
