package model;

import java.io.Serializable;
import jakarta.persistence.*;
import java.util.List;


/**
 * Entitet za tabelu Grad: jedan objekat ove klase je jedan red u tabeli.
 */
@Entity
@NamedQuery(name="Grad.findAll", query="SELECT g FROM Grad g")
public class Grad implements Serializable {
	private static final long serialVersionUID = 1L;

	@Id
	@GeneratedValue(strategy=GenerationType.IDENTITY)
	private int idGrad;

	private String naziv;

	//jedan Grad ima vise redova Teren
	@OneToMany(mappedBy="grad")
	private List<Teren> terens;

	public Grad() {
	}

	public int getIdGrad() {
		return this.idGrad;
	}

	public void setIdGrad(int idGrad) {
		this.idGrad = idGrad;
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
