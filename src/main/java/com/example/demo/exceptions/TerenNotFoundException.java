package com.example.demo.exceptions;

import org.springframework.http.HttpStatus;
import org.springframework.web.bind.annotation.ResponseStatus;

@ResponseStatus(HttpStatus.NOT_FOUND) // korisnik dobija status 404
public class TerenNotFoundException extends RuntimeException {

	private static final long serialVersionUID = 1L;

	public TerenNotFoundException(Integer idTeren) {
		super("Ne postoji teren sa id-jem " + idTeren);
	}
}
