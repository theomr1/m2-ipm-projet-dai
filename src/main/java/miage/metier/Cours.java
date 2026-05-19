package miage.metier;

import javax.persistence.*;
import java.util.List;

@Entity
@Table(name = "COURS")
public class Cours {

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private int idCours;

    private String nomCours;

    @OneToMany(mappedBy = "cours", cascade = CascadeType.ALL)
    private List<Seance> seances;

    public Cours() {}

    public Cours(String nomCours) {
        this.nomCours = nomCours;
    }

    public int getIdCours() {
        return idCours;
    }

    public void setIdCours(int idCours) {
        this.idCours = idCours;
    }

    public String getNomCours() {
        return nomCours;
    }

    public void setNomCours(String nomCours) {
        this.nomCours = nomCours;
    }

    public List<Seance> getSeances() {
        return seances;
    }

    public void setSeances(List<Seance> seances) {
        this.seances = seances;
    }
}