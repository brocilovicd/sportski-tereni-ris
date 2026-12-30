package model;

import java.io.Serializable;
import jakarta.persistence.*;
import java.util.List;


/**
 * Entitet za tabelu Teren: jedan objekat ove klase je jedan red u tabeli.
 */
@Entity
@NamedQuery(name="Teren.findAll", query="SELECT t FROM Teren t")
public class Teren implements Serializable {
	private static final long serialVersionUID = 1L;

	@Id
	@GeneratedValue(strategy=GenerationType.IDENTITY)
	private int idTeren;

	private String naziv;

	private String adresa;

	private String opis;

	//vise redova Teren pripada jednom redu Sport
	@ManyToOne
	@JoinColumn(name="idSport")
	private Sport sport;

	//vise redova Teren pripada jednom redu Grad
	@ManyToOne
	@JoinColumn(name="idGrad")
	private Grad grad;

	//vise redova Teren pripada jednom redu Korisnik
	@ManyToOne
	@JoinColumn(name="idVlasnik")
	private Korisnik vlasnik;

	//jedan Teren ima vise redova Slika
	@OneToMany(mappedBy="teren")
	private List<Slika> slikas;

	//jedan Teren ima vise redova Cenovnik
	@OneToMany(mappedBy="teren")
	private List<Cenovnik> cenovniks;

	//jedan Teren ima vise redova Blokada
	@OneToMany(mappedBy="teren")
	private List<Blokada> blokadas;

	//jedan Teren ima vise redova Rezervacija
	@OneToMany(mappedBy="teren")
	private List<Rezervacija> rezervacijas;

	public Teren() {
	}

	public int getIdTeren() {
		return this.idTeren;
	}

	public void setIdTeren(int idTeren) {
		this.idTeren = idTeren;
	}

	public String getNaziv() {
		return this.naziv;
	}

	public void setNaziv(String naziv) {
		this.naziv = naziv;
	}

	public String getAdresa() {
		return this.adresa;
	}

	public void setAdresa(String adresa) {
		this.adresa = adresa;
	}

	public String getOpis() {
		return this.opis;
	}

	public void setOpis(String opis) {
		this.opis = opis;
	}

	public Sport getSport() {
		return this.sport;
	}

	public void setSport(Sport sport) {
		this.sport = sport;
	}

	public Grad getGrad() {
		return this.grad;
	}

	public void setGrad(Grad grad) {
		this.grad = grad;
	}

	public Korisnik getVlasnik() {
		return this.vlasnik;
	}

	public void setVlasnik(Korisnik vlasnik) {
		this.vlasnik = vlasnik;
	}

	public List<Slika> getSlikas() {
		return this.slikas;
	}

	public void setSlikas(List<Slika> slikas) {
		this.slikas = slikas;
	}

	public List<Cenovnik> getCenovniks() {
		return this.cenovniks;
	}

	public void setCenovniks(List<Cenovnik> cenovniks) {
		this.cenovniks = cenovniks;
	}

	public List<Blokada> getBlokadas() {
		return this.blokadas;
	}

	public void setBlokadas(List<Blokada> blokadas) {
		this.blokadas = blokadas;
	}

	public List<Rezervacija> getRezervacijas() {
		return this.rezervacijas;
	}

	public void setRezervacijas(List<Rezervacija> rezervacijas) {
		this.rezervacijas = rezervacijas;
	}

}
