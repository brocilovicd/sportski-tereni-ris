package model;

import java.io.Serializable;
import jakarta.persistence.*;
import java.sql.Time;
import java.time.DayOfWeek;
import java.time.format.TextStyle;
import java.util.Locale;


/**
 * Entitet za tabelu Cenovnik: jedan objekat ove klase je jedan red u tabeli.
 */
@Entity
@NamedQuery(name="Cenovnik.findAll", query="SELECT c FROM Cenovnik c")
public class Cenovnik implements Serializable {
	private static final long serialVersionUID = 1L;

	@Id
	@GeneratedValue(strategy=GenerationType.IDENTITY)
	private int idCenovnik;

	private int dan;

	private Time vremeOd;

	private Time vremeDo;

	private double cena;

	//vise redova Cenovnik pripada jednom redu Teren
	@ManyToOne
	@JoinColumn(name="idTeren")
	private Teren teren;

	public Cenovnik() {
	}

	public int getIdCenovnik() {
		return this.idCenovnik;
	}

	public void setIdCenovnik(int idCenovnik) {
		this.idCenovnik = idCenovnik;
	}

	public int getDan() {
		return this.dan;
	}

	public void setDan(int dan) {
		this.dan = dan;
	}

	// 1 -> ponedeljak, 2 -> utorak... (nije kolona u bazi)
	public String getNazivDana() {
		return DayOfWeek.of(this.dan).getDisplayName(TextStyle.FULL, Locale.forLanguageTag("sr-Latn"));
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

	public Teren getTeren() {
		return this.teren;
	}

	public void setTeren(Teren teren) {
		this.teren = teren;
	}

}
