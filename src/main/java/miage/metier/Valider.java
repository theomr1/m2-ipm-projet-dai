package miage.metier;

import java.util.Date;
import java.util.Objects;
import javax.persistence.*;


/**
 * Entité Valider.
 */
@Entity
public class Valider implements java.io.Serializable
{
	/**
	 * Propriétés.
	 */
	@EmbeddedId
	private ValiderId id;

	@Column(name = "Avis")
	private boolean avis;

	@Column(name = "DateAvis")
	@Temporal(javax.persistence.TemporalType.DATE)
	private Date dateAvis;


	/**
	 * Relations.
	 */

	/*----- Valider vers Demande -----*/
	@ManyToOne
	@JoinColumn(name = "CodeDde", insertable = false, updatable = false)	// "insertable" et "updatable" sont à "false" pour éviter la persistance.
	private Demande demande;												// Dans ce cas, le propriétaire de la relation est la collection côté @OneToMany.

	/*----- Valider vers Service -----*/
	@ManyToOne
    @JoinColumn(name = "CodeServ", insertable = false, updatable = false)
	private Service service;


	/**
	 * Constructeurs.
	 */
	public Valider () {}

	public Valider (ValiderId id, Demande demande, Service service, boolean avis, Date dateAvis)
		{
		this.id = id;
		this.demande = demande;
		this.service = service;
		this.avis = avis;
		this.dateAvis = dateAvis;
		}


	/**
	 * Setter / Getter.
	 */
	public ValiderId getId () { return this.id; }
	public void setId (ValiderId id) { this.id = id; }
	public boolean isAvis () { return this.avis; }
	public void setAvis (boolean avis) { this.avis = avis; }
	public Date getDateAvis () { return this.dateAvis; }
	public void setDateAvis (Date dateAvis) { this.dateAvis = dateAvis; }
	public Demande getDemande () { return this.demande; }
	public void setDemande (Demande demande) { this.demande = demande; }
	public Service getService () { return this.service; }
	public void setService (Service service) { this.service = service; }


	/**
	 * Redéfinition.
	 */
	@Override
	public String toString ()
		{
		return "Valider{" + "id=" + id + ", avis=" + avis + ", dateAvis=" + dateAvis + '}';
		}

	@Override
	public int hashCode ()
		{
		int hash = 5;
		hash = 43 * hash + Objects.hashCode(this.getId());
		return hash;
		}

	@Override
	public boolean equals (Object obj)
		{
		if (!(obj instanceof Valider)) return false;
		return ((Valider) obj).id.equals(this.id);
		}

} /*----- Fin de la classe Valide -----*/
