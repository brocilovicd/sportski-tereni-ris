package com.example.demo.repositories;

import java.util.List;

import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.stereotype.Repository;

import model.Sport;

@Repository
public interface SportRepository extends JpaRepository<Sport, Integer> {

	List<Sport> findAllByOrderByNaziv();
}
