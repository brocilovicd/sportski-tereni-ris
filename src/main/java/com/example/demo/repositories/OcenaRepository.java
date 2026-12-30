package com.example.demo.repositories;

import java.util.List;

import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.stereotype.Repository;

import model.Ocena;

@Repository
public interface OcenaRepository extends JpaRepository<Ocena, Integer> {

	List<Ocena> findByRezervacijaTerenIdTerenOrderByDatumDesc(Integer idTeren);
}
