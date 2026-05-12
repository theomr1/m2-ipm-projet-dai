package miage.metier;

import java.util.*;
import javax.persistence.*;

/**
 * Entité Service.
 */
@Entity(name = "Service")
public class Service implements java.io.Serializable
{
	/**
	 * Propriétés.
	 */
	@Id
	@GeneratedValue(strategy = GenerationType.IDENTITY)
	@Column(name = "CodeS")
	private Integer codeS;

	@Column(name = "LibelleS")
	private String libelleS;

	/**
	 * Relations.
	 */

	/*----- Travailler -----*/
	@ManyToMany(mappedBy = "services")
	private Set<Employe> employes = new HashSet<>(0);

	/*----- Valider -----*/
	@OneToMany(mappedBy = "service", cascade = CascadeType.ALL)
	@MapKeyJoinColumn(name = "CodeDde", updatable = false, insertable = false)
	private Map<Demande,Valider> validers = new HashMap<>(0);


	/**
	 * Constructeurs.
	 */
	public Service () {}

	public Service (String libelleS) { this.libelleS = libelleS; }


	/**
	 * Setter / Getter.
	 */
	public Integer getCodeS () { return this.codeS; }
	public void setCodeS (Integer codeS) { this.codeS = codeS; }
	public String getLibelleS () { return this.libelleS; }
	public void setLibelleS (String libelleS) { this.libelleS = libelleS; }
	public Set<Employe> getEmployes () { return this.employes; }
	public void setEmployes (Set<Employe> employes) { this.employes = employes; }
	public Map<Demande,Valider> getValiders () { return this.validers; }
	public void setValiders (Map<Demande,Valider> validers) { this.validers = validers; }


	/**
	 * Méthodes.
	 */
	public void ajouteEmploye (Employe e)
		{
		this.employes.add(e);
		e.getServices().add(this);
		}

	public void decide (Demande d, boolean avis, Date date)
		{
		Valider val = (Valider)this.validers.get(d);

		if (val == null)
			{
			/*----- La décision est créée et ajoutée -----*/
			Valider v = new Valider(new ValiderId(d.getCodeD(), this.codeS), d, this, avis, date);

			this.validers.put(d,v);
			d.getValiders().put(this,v);
			}
		else
			{
			/*----- Mise à jour de la décision -----*/
			val.setAvis(avis);
			val.setDateAvis(date);
			}
		}

	public Valider supprDecision (Demande d)
		{
		Valider val = (Valider)this.validers.remove(d);

		if (val != null)
			d.getValiders().remove(this);

		return val;
		}


	/**
	 * Redéfinition.
	 */
	@Override
	public String toString ()
		{
		return "Service{" + "codeS=" + codeS + ", libelleS=" + libelleS + '}';
		}

	@Override
	public int hashCode ()
		{
		int hash = 7;
		hash = 73 * hash + Objects.hashCode(this.getCodeS());
		return hash;
		}

	@Override
	public boolean equals (Object obj)
		{
		if (!(obj instanceof Service)) return false;
		return ((Service) obj).codeS == this.codeS;
		}

} /*----- Fin de la classe Service -----*/
