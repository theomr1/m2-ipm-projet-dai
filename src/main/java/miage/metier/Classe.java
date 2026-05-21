package miage.metier;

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
import javax.persistence.OneToMany;
import javax.persistence.Table;

@Entity
@Table(name = "CLASSE")
public class Classe {

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private int idClasse;

    private String nomClasse;

    @ManyToMany(fetch = FetchType.EAGER)
    @JoinTable(
        name = "CLASSE_ELEVE",
        joinColumns = @JoinColumn(name = "idClasse"),
        inverseJoinColumns = @JoinColumn(name = "idUser")
    )
    private Set<User> eleves = new HashSet<>();
    
    @OneToMany(mappedBy = "classe", fetch = FetchType.EAGER)
    private Set<Groupe> groupes = new HashSet<>();

    public Classe() {}

    public Classe(String nomClasse) {
        this.nomClasse = nomClasse;
    }

    public int getIdClasse() { return idClasse; }
    public void setIdClasse(int idClasse) { this.idClasse = idClasse; }

    public String getNomClasse() { return nomClasse; }
    public void setNomClasse(String nomClasse) { this.nomClasse = nomClasse; }

    public Set<User> getEleves() { return eleves; }
    public void setEleves(Set<User> eleves) { this.eleves = eleves; }

    @Override
    public boolean equals(Object o) {
        if (this == o) return true;
        if (!(o instanceof Classe)) return false;
        return idClasse != 0 && idClasse == ((Classe) o).idClasse;
    }

    @Override
    public int hashCode() { return Integer.hashCode(idClasse); }

    @Override
    public String toString() {
        return "Classe{id=" + idClasse + ", nom='" + nomClasse + "'}";
    }

	public Set<Groupe> getGroupes() {
		return groupes;
	}

	public void setGroupes(Set<Groupe> groupes) {
		this.groupes = groupes;
	}
    
}
