package miage.metier;

import java.util.Objects;
import javax.persistence.DiscriminatorValue;
import javax.persistence.Entity;


/**
 * Entité Technicien.
 */
@Entity
@DiscriminatorValue("Technicien")
public class Technicien extends Employe
	{
	/**
	 * Propriétés.
	 */
	private String specialiteE;
	private int niveauE;


	/**
	 * Constructeurs.
	 */
	public Technicien () { }

	public Technicien (String nomE, String prenomE, String specialiteE, int niveauE)
		{
		super (nomE, prenomE);
		this.specialiteE = specialiteE;
		this.niveauE = niveauE;
		}


	/**
	 * Setter / Getter.
	 */
	public String getSpecialiteE () { return specialiteE; }
	public void setSpecialiteE (String specialiteE) { this.specialiteE = specialiteE; }
	public int getNiveauE () { return niveauE; }
	public void setNiveauE (int niveauE) { this.niveauE = niveauE; }


	/**
	 * Rédéfinitions
	 */
	@Override
	public String toString()
		{
		return "Technicien{" + "codeE=" + this.getCodeE() + ", nomE=" + this.getNomE() +
			   ", prenomE=" + this.getPrenomE()  + ", specialiteE=" + specialiteE + ", niveauE=" + niveauE + '}';
		}

	@Override
	public int hashCode()
		{
		int hash = super.hashCode();
		hash = 29 * hash + Objects.hashCode (this.specialiteE);
		hash = 29 * hash + Objects.hashCode (this.niveauE);
		return hash;
		}

	@Override
	public boolean equals(Object obj) { return super.equals(obj); }

} /*----- Fin de la classe Technicien -----*/
