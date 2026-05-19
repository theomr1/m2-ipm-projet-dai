package miage.metier;

import java.time.LocalDateTime;
import java.util.HashSet;
import java.util.Set;
import javax.persistence.Entity;
import javax.persistence.FetchType;
import javax.persistence.GeneratedValue;
import javax.persistence.GenerationType;
import javax.persistence.Id;
import javax.persistence.JoinColumn;
import javax.persistence.JoinTable;
import javax.persistence.ManyToMany;
import javax.persistence.ManyToOne;
import javax.persistence.Table;

@Entity
@Table(name = "SEANCE")
public class Seance {

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private int idSeance;

    private String nomSeance;

    private boolean appelFait = false;

    private LocalDateTime heureDebut;

    private LocalDateTime heureFin;

    @ManyToOne(fetch = FetchType.EAGER)
    @JoinColumn(name = "idEnseignant")
    private User enseignant;
    
    @ManyToOne(fetch = FetchType.EAGER)
    @JoinColumn(name = "idCours")
    private Cours cours;

	@ManyToMany(fetch = FetchType.EAGER)
    @JoinTable(
        name = "SEANCE_CLASSE",
        joinColumns = @JoinColumn(name = "idSeance"),
        inverseJoinColumns = @JoinColumn(name = "idClasse")
    )
    private Set<Classe> classes = new HashSet<>();

    @ManyToMany(fetch = FetchType.EAGER)
    @JoinTable(
        name = "SEANCE_GROUPE",
        joinColumns = @JoinColumn(name = "idSeance"),
        inverseJoinColumns = @JoinColumn(name = "idGroupe")
    )
    private Set<Groupe> groupes = new HashSet<>();

    public Seance() {}

    public int getIdSeance() { return idSeance; }
    public void setIdSeance(int idSeance) { this.idSeance = idSeance; }

    public String getNomSeance() { return nomSeance; }
    
    public void setNomSeance(String nomSeance) { 
    	Cours c = this.getCours();
    	
        if (c != null && nomSeance.isEmpty()) {
        	this.setNomSeance(c.getNomCours());
        } else {        		
        	this.nomSeance = nomSeance; 
        }
        
    }

    public boolean isAppelFait() { return appelFait; }
    public void setAppelFait(boolean appelFait) { this.appelFait = appelFait; }

    public LocalDateTime getHeureDebut() { return heureDebut; }
    public void setHeureDebut(LocalDateTime heureDebut) { this.heureDebut = heureDebut; }

    public LocalDateTime getHeureFin() { return heureFin; }
    public void setHeureFin(LocalDateTime heureFin) { this.heureFin = heureFin; }

    public User getEnseignant() { return enseignant; }
    public void setEnseignant(User enseignant) { this.enseignant = enseignant; }

    public Set<Classe> getClasses() { return classes; }
    public void setClasses(Set<Classe> classes) { this.classes = classes; }

    public Set<Groupe> getGroupes() { return groupes; }
    public void setGroupes(Set<Groupe> groupes) { this.groupes = groupes; }

    public Cours getCours() {
		return cours;
	}

	public void setCours(Cours cours) {
		this.cours = cours;
	}

	
    @Override
    public String toString() {
        return "Seance{id=" + idSeance + ", nom='" + nomSeance + "', debut=" + heureDebut + "}";
    }
}
