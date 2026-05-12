package miage.metier;

import java.util.*;
import javax.persistence.*;


/**
 * Entité Demande.
 */
@Entity
@Table(name = "Demande")
public class Demande implements java.io.Serializable
{
	/**
	 * Propriétés.
	 */
	@Id
	@GeneratedValue(strategy = GenerationType.IDENTITY)
	@Column(name = "CodeD")
	private Integer codeD;

	@Column(name = "DateD")
	@Temporal(javax.persistence.TemporalType.DATE)
	private Date dateD;

	@Column(name = "NbJours")
	private int nbJours;

	@Column(name = "DateDebut")
	@Temporal(javax.persistence.TemporalType.DATE)
	private Date dateDebut;


	/**
	 * Relations.
	 */

	/*----- Effectuer -----*/
	@ManyToOne(fetch = FetchType.EAGER)
	@JoinColumn(name = "CodeEmp")
	private Employe employe;

	/*----- Valider -----*/
	@OneToMany(mappedBy = "demande", cascade = CascadeType.ALL)
	@MapKeyJoinColumn(name = "CodeServ", updatable = false, insertable = false)
	private Map<Service,Valider> validers = new HashMap<>(0);


 	/**
	 * Constructeurs.
	 */
	public Demande () {}

	public Demande (Employe employe, Date dateD, int nbJours, Date dateDebut)
		{
		this.employe = employe;
		this.dateD = dateD;
		this.nbJours = nbJours;
		this.dateDebut = dateDebut;
		}


	/**
	 * Setter / Getter.
	 */
	public Integer getCodeD () { return this.codeD; }
	public void setCodeD (Integer codeD) { this.codeD = codeD; }
	public Date getDateD () { return this.dateD; }
	public void setDateD (Date dateD) { this.dateD = dateD;	}
	public int getNbJours () { return this.nbJours;	}
	public void setNbJours (int nbJours) { this.nbJours = nbJours; }
	public Date getDateDebut () { return this.dateDebut; }
	public void setDateDebut (Date dateDebut) { this.dateDebut = dateDebut; }
	public Employe getEmploye () { return this.employe; }
	public void setEmploye (Employe employe) { this.employe = employe; }
	public Map<Service,Valider> getValiders () { return this.validers; }
	public void setValiders (Map<Service,Valider> validers) { this.validers = validers; }


	/**
	 * Méthodes.
	 */
	public boolean isValide ()
		{
		/*----- Nombre de services dans lesquels l'employé demandeur travaille -----*/
		int nb_service = this.employe.getServices().size();

		/*----- Nombre de validations effectuées -----*/
		int nb_de_validation = this.validers.size();

		if (nb_service != nb_de_validation)
			return false;
		else
			{
			/*----- Réponses des services -----*/
			boolean b = true;
			for (Valider s1 : (Set<Valider>)this.validers.values())
				b &= s1.isAvis();

			return b;
			}
		}


	/**
	 * Redéfinition.
	 */
	@Override
	public String toString ()
		{
		return "Demande{" + "codeD=" + codeD + ", dateD=" + dateD + ", nbJours=" + nbJours + ", dateDebut=" + dateDebut + '}';
		}

	@Override
	public int hashCode ()
		{
		int hash = 5;
		hash = 97 * hash + Objects.hashCode(this.getCodeD());
		return hash;
		}

	@Override
	public boolean equals (Object obj)
		{
		if (!(obj instanceof Demande)) return false;
		return ((Demande) obj).codeD == this.codeD;
		}

} /*----- Fin de la classe Demande -----*/
