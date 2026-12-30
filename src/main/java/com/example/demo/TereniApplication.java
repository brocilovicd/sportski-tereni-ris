package com.example.demo;

import org.springframework.boot.SpringApplication;
import org.springframework.boot.autoconfigure.SpringBootApplication;
import org.springframework.boot.autoconfigure.domain.EntityScan;

@SpringBootApplication
@EntityScan("model") // entiteti su u paketu model
public class TereniApplication {

	public static void main(String[] args) {
		SpringApplication.run(TereniApplication.class, args);
	}

}
