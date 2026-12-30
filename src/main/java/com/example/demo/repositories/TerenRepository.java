package com.example.demo.repositories;

import java.util.List;

import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.Query;
import org.springframework.data.repository.query.Param;
import org.springframework.stereotype.Repository;

import model.Teren;

@Repository
public interface TerenRepository extends JpaRepository<Teren, Integer> {

	@Query("""
			select t from Teren t
			where (:idSport is null or t.sport.idSport = :idSport)
			and (:idGrad is null or t.grad.idGrad = :idGrad)
			and ((:dan is null and :maxCena is null) or exists (
				select c from Cenovnik c
				where c.teren = t
				and (:dan is null or c.dan = :dan)
				and (:maxCena is null or c.cena <= :maxCena)))
			order by t.naziv
			""")
	List<Teren> pretrazi(@Param("idSport") Integer idSport, @Param("idGrad") Integer idGrad,
			@Param("dan") Integer dan, @Param("maxCena") Double maxCena);
}
