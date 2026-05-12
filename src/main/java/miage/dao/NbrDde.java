package miage.dao;


/**
 * Classe qui associe un nom avec un nombre.
 */
public class NbrDde
{
	private String nom;
	private long nb;

	public NbrDde () {}

	public NbrDde (String nom, long nb)
		{
		this.nb = nb;
		this.nom = nom;
		}

	public long getNb () { return nb; }
	public void setNb (long nb) { this.nb = nb; }
	public String getNom () { return nom; }
	public void setNom (String nom) { this.nom = nom; }

	@Override
	public String toString () { return "NbDde {nom=" + nom + ", nb=" + nb + '}'; }

} /*----- Fin de la classe NbrDde -----*/
