package miage.metier;

import java.util.HashSet;
import java.util.Objects;
import java.util.Set;
import javax.persistence.*;


/**
 * Entité Employe.
 */
@Entity(name = "Employe")
@Inheritance(strategy = InheritanceType.SINGLE_TABLE)
@DiscriminatorColumn(name = "TypeE", discriminatorType = DiscriminatorType.STRING)
@DiscriminatorValue("Employe")
public class Employe implements java.io.Serializable
{
	/**
	 * Propriétés.
	 */
	@Id
	@GeneratedValue(strategy = GenerationType.IDENTITY)
	@Column(name = "CodeE")
	private Integer codeE;

	@Column(name = "NomE")
	private String nomE;

	@Column(name = "PrenomE")
	private String prenomE;


	/**
	 * Relations.
	 */

	/*----- Effectuer -----*/
	@OneToMany(mappedBy = "employe", cascade = CascadeType.ALL, fetch = FetchType.LAZY)
	private Set<Demande> demandes = new HashSet<>(0);

	/*----- Travailler -----*/
	@ManyToMany
	@JoinTable(name = "Travailler",
			   joinColumns = @JoinColumn(name = "CodeEmp"),
		inverseJoinColumns = @JoinColumn(name = "CodeServ"))
	private Set<Service> services = new HashSet<>(0);


	/**
	 * Constructeurs.
	 */
	public Employe () {}

	public Employe (String nomE, String prenomE)
		{
		this.nomE = nomE;
		this.prenomE = prenomE;
		}


	/**
	 * Setter / Getter.
	 */
	public Integer getCodeE () { return this.codeE; }
	public void setCodeE (Integer codeE) { this.codeE = codeE; }
	public String getNomE () { return this.nomE; }
	public void setNomE (String nomE) { this.nomE = nomE; }
	public String getPrenomE () { return this.prenomE; }
	public void setPrenomE (String prenomE) { this.prenomE = prenomE; }
	public Set<Demande> getDemandes () { return this.demandes; }
	public void setDemandes (Set<Demande> demandes) { this.demandes = demandes; }
	public Set<Service> getServices () { return this.services; }
	public void setServices (Set<Service> services) { this.services = services; }


	/**
	 * Méthodes.
	 */
	public void addDemande (Demande d)
		{
		this.demandes.add(d);
		}


	/**
	 * Redéfinition.
	 */
	@Override
	public String toString ()
		{
		return "Employe{" + "codeE=" + codeE + ", nomE=" + nomE + ", prenomE=" + prenomE + '}';
		}

	@Override
	public int hashCode ()
		{
		int hash = 3;
		hash = 83 * hash + Objects.hashCode(this.getCodeE());
		return hash;
		}

	@Override
	public boolean equals (Object obj)
		{
		if (!(obj instanceof Employe)) return false;
		return ((Employe) obj).codeE == this.codeE;
		}

} /*----- Fin de la classe Employe -----*/
