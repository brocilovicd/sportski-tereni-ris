package com.example.demo.repositories;

import java.util.List;

import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.stereotype.Repository;

import model.Grad;

@Repository
public interface GradRepository extends JpaRepository<Grad, Integer> {

	List<Grad> findAllByOrderByNaziv();
}
