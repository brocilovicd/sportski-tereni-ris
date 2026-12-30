package com.example.demo.repositories;

import java.util.List;

import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.stereotype.Repository;

import model.Cenovnik;

@Repository
public interface CenovnikRepository extends JpaRepository<Cenovnik, Integer> {

	List<Cenovnik> findByTerenIdTerenOrderByDanAscVremeOdAsc(Integer idTeren);
}
