package model;

import java.io.Serializable;
import jakarta.persistence.*;
import java.util.List;


/**
 * Entitet za tabelu Sport: jedan objekat ove klase je jedan red u tabeli.
 */
@Entity
@NamedQuery(name="Sport.findAll", query="SELECT s FROM Sport s")
public class Sport implements Serializable {
	private static final long serialVersionUID = 1L;

	@Id
	@GeneratedValue(strategy=GenerationType.IDENTITY)
	private int idSport;

	private String naziv;

	//jedan Sport ima vise redova Teren
	@OneToMany(mappedBy="sport")
	private List<Teren> terens;

	public Sport() {
	}

	public int getIdSport() {
		return this.idSport;
	}

	public void setIdSport(int idSport) {
		this.idSport = idSport;
	}

	public String getNaziv() {
		return this.naziv;
	}

	public void setNaziv(String naziv) {
		this.naziv = naziv;
	}

	public List<Teren> getTerens() {
		return this.terens;
	}

	public void setTerens(List<Teren> terens) {
		this.terens = terens;
	}

}
