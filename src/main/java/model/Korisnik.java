package model;

import java.io.Serializable;
import jakarta.persistence.*;
import java.util.Date;
import java.util.List;


/**
 * Entitet za tabelu Korisnik: jedan objekat ove klase je jedan red u tabeli.
 */
@Entity
@NamedQuery(name="Korisnik.findAll", query="SELECT k FROM Korisnik k")
public class Korisnik implements Serializable {
	private static final long serialVersionUID = 1L;

	@Id
	@GeneratedValue(strategy=GenerationType.IDENTITY)
	private int idKorisnik;

	private String ime;

	private String prezime;

	private String email;

	private String username;

	private String password;

	@Temporal(TemporalType.DATE)
	private Date zabranaDo;

	//vise redova Korisnik pripada jednom redu Uloga
	@ManyToOne
	@JoinColumn(name="idUloga")
	private Uloga uloga;

	//jedan Korisnik ima vise redova Teren
	@OneToMany(mappedBy="vlasnik")
	private List<Teren> terens;

	//jedan Korisnik ima vise redova Rezervacija
	@OneToMany(mappedBy="korisnik")
	private List<Rezervacija> rezervacijas;

	//jedan Korisnik ima vise redova Prijava
	@OneToMany(mappedBy="korisnik")
	private List<Prijava> prijavas;

	//jedan Korisnik ima vise redova Ocena
	@OneToMany(mappedBy="korisnik")
	private List<Ocena> ocenas;

	public Korisnik() {
	}

	public int getIdKorisnik() {
		return this.idKorisnik;
	}

	public void setIdKorisnik(int idKorisnik) {
		this.idKorisnik = idKorisnik;
	}

	public String getIme() {
		return this.ime;
	}

	public void setIme(String ime) {
		this.ime = ime;
	}

	public String getPrezime() {
		return this.prezime;
	}

	public void setPrezime(String prezime) {
		this.prezime = prezime;
	}

	public String getEmail() {
		return this.email;
	}

	public void setEmail(String email) {
		this.email = email;
	}

	public String getUsername() {
		return this.username;
	}

	public void setUsername(String username) {
		this.username = username;
	}

	public String getPassword() {
		return this.password;
	}

	public void setPassword(String password) {
		this.password = password;
	}

	public Date getZabranaDo() {
		return this.zabranaDo;
	}

	public void setZabranaDo(Date zabranaDo) {
		this.zabranaDo = zabranaDo;
	}

	public Uloga getUloga() {
		return this.uloga;
	}

	public void setUloga(Uloga uloga) {
		this.uloga = uloga;
	}

	public List<Teren> getTerens() {
		return this.terens;
	}

	public void setTerens(List<Teren> terens) {
		this.terens = terens;
	}

	public List<Rezervacija> getRezervacijas() {
		return this.rezervacijas;
	}

	public void setRezervacijas(List<Rezervacija> rezervacijas) {
		this.rezervacijas = rezervacijas;
	}

	public List<Prijava> getPrijavas() {
		return this.prijavas;
	}

	public void setPrijavas(List<Prijava> prijavas) {
		this.prijavas = prijavas;
	}

	public List<Ocena> getOcenas() {
		return this.ocenas;
	}

	public void setOcenas(List<Ocena> ocenas) {
		this.ocenas = ocenas;
	}

}
