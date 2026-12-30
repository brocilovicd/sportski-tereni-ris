package model;

import java.io.Serializable;
import jakarta.persistence.*;
import java.sql.Time;
import java.util.Date;


/**
 * Entitet za tabelu Blokada: jedan objekat ove klase je jedan red u tabeli.
 */
@Entity
@NamedQuery(name="Blokada.findAll", query="SELECT b FROM Blokada b")
public class Blokada implements Serializable {
	private static final long serialVersionUID = 1L;

	@Id
	@GeneratedValue(strategy=GenerationType.IDENTITY)
	private int idBlokada;

	@Temporal(TemporalType.DATE)
	private Date datum;

	private Time vremeOd;

	private Time vremeDo;

	private String razlog;

	//vise redova Blokada pripada jednom redu Teren
	@ManyToOne
	@JoinColumn(name="idTeren")
	private Teren teren;

	public Blokada() {
	}

	public int getIdBlokada() {
		return this.idBlokada;
	}

	public void setIdBlokada(int idBlokada) {
		this.idBlokada = idBlokada;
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

	public String getRazlog() {
		return this.razlog;
	}

	public void setRazlog(String razlog) {
		this.razlog = razlog;
	}

	public Teren getTeren() {
		return this.teren;
	}

	public void setTeren(Teren teren) {
		this.teren = teren;
	}

}
