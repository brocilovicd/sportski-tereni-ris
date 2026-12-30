package com.example.demo.services;

import java.time.LocalDate;
import java.util.List;

import org.springframework.stereotype.Service;

import com.example.demo.exceptions.TerenNotFoundException;
import com.example.demo.repositories.CenovnikRepository;
import com.example.demo.repositories.GradRepository;
import com.example.demo.repositories.OcenaRepository;
import com.example.demo.repositories.SportRepository;
import com.example.demo.repositories.TerenRepository;

import model.Cenovnik;
import model.Grad;
import model.Ocena;
import model.Sport;
import model.Teren;

@Service
public class TerenService {

	private final TerenRepository terenRepository;
	private final SportRepository sportRepository;
	private final GradRepository gradRepository;
	private final CenovnikRepository cenovnikRepository;
	private final OcenaRepository ocenaRepository;

	public TerenService(TerenRepository terenRepository, SportRepository sportRepository,
			GradRepository gradRepository, CenovnikRepository cenovnikRepository,
			OcenaRepository ocenaRepository) {
		this.terenRepository = terenRepository;
		this.sportRepository = sportRepository;
		this.gradRepository = gradRepository;
		this.cenovnikRepository = cenovnikRepository;
		this.ocenaRepository = ocenaRepository;
	}

	public List<Sport> getSportovi() {
		return sportRepository.findAllByOrderByNaziv();
	}

	public List<Grad> getGradovi() {
		return gradRepository.findAllByOrderByNaziv();
	}

	public List<Teren> pretrazi(Integer idSport, Integer idGrad, LocalDate datum, Double maxCena) {
		Integer dan = datum == null ? null : datum.getDayOfWeek().getValue();
		return terenRepository.pretrazi(idSport, idGrad, dan, maxCena);
	}

	public Teren getTeren(Integer idTeren) {
		return terenRepository.findById(idTeren)
				.orElseThrow(() -> new TerenNotFoundException(idTeren));
	}

	public List<Cenovnik> getCenovnik(Integer idTeren) {
		return cenovnikRepository.findByTerenIdTerenOrderByDanAscVremeOdAsc(idTeren);
	}

	public List<Ocena> getOcene(Integer idTeren) {
		return ocenaRepository.findByRezervacijaTerenIdTerenOrderByDatumDesc(idTeren);
	}
}
