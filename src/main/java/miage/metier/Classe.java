package miage.metier;

import javax.persistence.Entity;
import javax.persistence.GeneratedValue;
import javax.persistence.GenerationType;
import javax.persistence.Id;
import javax.persistence.Table;

@Entity
@Table(name = "CLASSE")
public class Classe {

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private int idClasse;

    private String nomClasse;

    public Classe() {}

    public Classe(String nomClasse) {
        this.nomClasse = nomClasse;
    }

    public int getIdClasse() { return idClasse; }
    public void setIdClasse(int idClasse) { this.idClasse = idClasse; }

    public String getNomClasse() { return nomClasse; }
    public void setNomClasse(String nomClasse) { this.nomClasse = nomClasse; }

    @Override
    public String toString() {
        return "Classe{id=" + idClasse + ", nom='" + nomClasse + "'}";
    }
}
