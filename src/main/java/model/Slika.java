package model;

import java.io.Serializable;
import jakarta.persistence.*;


/**
 * Entitet za tabelu Slika: jedan objekat ove klase je jedan red u tabeli.
 */
@Entity
@NamedQuery(name="Slika.findAll", query="SELECT s FROM Slika s")
public class Slika implements Serializable {
	private static final long serialVersionUID = 1L;

	@Id
	@GeneratedValue(strategy=GenerationType.IDENTITY)
	private int idSlika;

	private String putanja;

	//vise redova Slika pripada jednom redu Teren
	@ManyToOne
	@JoinColumn(name="idTeren")
	private Teren teren;

	public Slika() {
	}

	public int getIdSlika() {
		return this.idSlika;
	}

	public void setIdSlika(int idSlika) {
		this.idSlika = idSlika;
	}

	public String getPutanja() {
		return this.putanja;
	}

	public void setPutanja(String putanja) {
		this.putanja = putanja;
	}

	public Teren getTeren() {
		return this.teren;
	}

	public void setTeren(Teren teren) {
		this.teren = teren;
	}

}
