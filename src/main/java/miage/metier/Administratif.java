package miage.metier;

import java.util.Objects;
import javax.persistence.DiscriminatorValue;
import javax.persistence.Entity;


/**
 * Entité Administratif.
 */
@Entity
@DiscriminatorValue("Administratif")
public class Administratif extends Employe
	{
	/**
	 * Propriétés.
	 */
	private String fonctionE;
	private String gradeE;


	/**
	 * Constructeurs.
	 */
	public Administratif () { }

	public Administratif (String nomE, String prenomE, String fonctionE, String gradeE)
		{
		super (nomE, prenomE);
		this.fonctionE = fonctionE;
		this.gradeE = gradeE;
		}


	/**
	 * Setter / Getter.
	 */
	public String getFonctionE () { return fonctionE; }
	public void setFonctionE (String fonctionE) { this.fonctionE = fonctionE; }
	public String getGradeE () { return gradeE; }
	public void setGradeE (String gradeE) { this.gradeE = gradeE; }


	/**
	 * Rédéfinitions
	 */
	@Override
	public String toString()
		{
		return "Administratif{" + "codeE=" + this.getCodeE() + ", nomE=" + this.getNomE() +
			   ", prenomE=" + this.getPrenomE()  + ", fonctionE=" + fonctionE + ", gradeE=" + gradeE + '}';
		}

	@Override
	public int hashCode()
		{
		int hash = super.hashCode();
		hash = 29 * hash + Objects.hashCode (this.fonctionE);
		hash = 29 * hash + Objects.hashCode (this.gradeE);
		return hash;
		}

	@Override
	public boolean equals(Object obj) { return super.equals(obj); }

} /*----- Fin de la classe Administratif -----*/
