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
import javax.persistence.ManyToOne;
import javax.persistence.Table;

@Entity
@Table(name = "GROUPE")
public class Groupe {

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private int idGroupe;

    private String nomGroupe;

    @ManyToOne(fetch = FetchType.EAGER)
    @JoinColumn(name = "idClasse")
    private Classe classe;

    @ManyToMany(fetch = FetchType.EAGER)
    @JoinTable(
        name = "GROUPE_ELEVE",
        joinColumns = @JoinColumn(name = "idGroupe"),
        inverseJoinColumns = @JoinColumn(name = "idUser")
    )
    private Set<User> eleves = new HashSet<>();

    public Groupe() {}

    public Groupe(String nomGroupe, Classe classe) {
        this.nomGroupe = nomGroupe;
        this.classe = classe;
    }

    public int getIdGroupe() { return idGroupe; }
    public void setIdGroupe(int idGroupe) { this.idGroupe = idGroupe; }

    public String getNomGroupe() { return nomGroupe; }
    public void setNomGroupe(String nomGroupe) { this.nomGroupe = nomGroupe; }

    public Classe getClasse() { return classe; }
    public void setClasse(Classe classe) { this.classe = classe; }

    public Set<User> getEleves() { return eleves; }
    public void setEleves(Set<User> eleves) { this.eleves = eleves; }

    @Override
    public boolean equals(Object o) {
        if (this == o) return true;
        if (!(o instanceof Groupe)) return false;
        return idGroupe != 0 && idGroupe == ((Groupe) o).idGroupe;
    }

    @Override
    public int hashCode() { return Integer.hashCode(idGroupe); }

    @Override
    public String toString() {
        return "Groupe{id=" + idGroupe + ", nom='" + nomGroupe + "', classe=" + (classe != null ? classe.getNomClasse() : "null") + "}";
    }
}
