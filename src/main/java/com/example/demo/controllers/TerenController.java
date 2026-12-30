package com.example.demo.controllers;

import java.time.LocalDate;

import org.springframework.format.annotation.DateTimeFormat;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestParam;

import com.example.demo.services.TerenService;

import model.Teren;

@Controller
@RequestMapping("/tereni")
public class TerenController {

	private final TerenService terenService;

	public TerenController(TerenService terenService) {
		this.terenService = terenService;
	}

	// npr. /tereni/pretraga?sport=1&grad=1
	@GetMapping("/pretraga")
	public String pretraga(
			@RequestParam(value = "sport", required = false) Integer idSport,
			@RequestParam(value = "grad", required = false) Integer idGrad,
			@RequestParam(value = "datum", required = false) @DateTimeFormat(iso = DateTimeFormat.ISO.DATE) LocalDate datum,
			@RequestParam(value = "maxCena", required = false) Double maxCena,
			Model model) {
		model.addAttribute("sportovi", terenService.getSportovi());
		model.addAttribute("gradovi", terenService.getGradovi());
		model.addAttribute("tereni", terenService.pretrazi(idSport, idGrad, datum, maxCena));
		return "pretragaTerena";
	}

	// npr. /tereni/1
	@GetMapping("/{idTeren}")
	public String detalji(@PathVariable("idTeren") Integer idTeren, Model model) {
		Teren teren = terenService.getTeren(idTeren);
		model.addAttribute("teren", teren);
		model.addAttribute("cenovnik", terenService.getCenovnik(idTeren));
		model.addAttribute("ocene", terenService.getOcene(idTeren));
		return "detaljiTerena";
	}
}
