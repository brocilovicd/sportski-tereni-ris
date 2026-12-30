package model;

import java.io.Serializable;
import jakarta.persistence.*;
import java.sql.Time;
import java.util.Date;
import java.util.List;


/**
 * Entitet za tabelu Rezervacija: jedan objekat ove klase je jedan red u tabeli.
 */
@Entity
@NamedQuery(name="Rezervacija.findAll", query="SELECT r FROM Rezervacija r")
public class Rezervacija implements Serializable {
	private static final long serialVersionUID = 1L;

	@Id
	@GeneratedValue(strategy=GenerationType.IDENTITY)
	private int idRezervacija;

	@Temporal(TemporalType.DATE)
	private Date datum;

	private Time vremeOd;

	private Time vremeDo;

	private double cena;

	private String status;

	private int brojMesta;

	private boolean podsetnikPoslat;

	//vise redova Rezervacija pripada jednom redu Teren
	@ManyToOne
	@JoinColumn(name="idTeren")
	private Teren teren;

	//vise redova Rezervacija pripada jednom redu Korisnik
	@ManyToOne
	@JoinColumn(name="idKorisnik")
	private Korisnik korisnik;

	//jedan Rezervacija ima vise redova Prijava
	@OneToMany(mappedBy="rezervacija")
	private List<Prijava> prijavas;

	//jedan Rezervacija ima vise redova Ocena
	@OneToMany(mappedBy="rezervacija")
	private List<Ocena> ocenas;

	public Rezervacija() {
	}

	public int getIdRezervacija() {
		return this.idRezervacija;
	}

	public void setIdRezervacija(int idRezervacija) {
		this.idRezervacija = idRezervacija;
	}

	public Date getDatum() {
		return this.datum;
	}

	public void setDatum(Date datum) {
		this.datum = datum;
	}

	public Time getVremeOd() {
		return this.vremeOd;
	}

	public void setVremeOd(Time vremeOd) {
		this.vremeOd = vremeOd;
	}

	public Time getVremeDo() {
		return this.vremeDo;
	}

	public void setVremeDo(Time vremeDo) {
		this.vremeDo = vremeDo;
	}

	public double getCena() {
		return this.cena;
	}

	public void setCena(double cena) {
		this.cena = cena;
	}

	public String getStatus() {
		return this.status;
	}

	public void setStatus(String status) {
		this.status = status;
	}

	public int getBrojMesta() {
		return this.brojMesta;
	}

	public void setBrojMesta(int brojMesta) {
		this.brojMesta = brojMesta;
	}

	public boolean isPodsetnikPoslat() {
		return this.podsetnikPoslat;
	}

	public void setPodsetnikPoslat(boolean podsetnikPoslat) {
		this.podsetnikPoslat = podsetnikPoslat;
	}

	public Teren getTeren() {
		return this.teren;
	}

	public void setTeren(Teren teren) {
		this.teren = teren;
	}

	public Korisnik getKorisnik() {
		return this.korisnik;
	}

	public void setKorisnik(Korisnik korisnik) {
		this.korisnik = korisnik;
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
