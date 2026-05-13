package miage.metier;

import java.time.LocalDateTime;
import javax.persistence.Entity;
import javax.persistence.FetchType;
import javax.persistence.GeneratedValue;
import javax.persistence.GenerationType;
import javax.persistence.Id;
import javax.persistence.JoinColumn;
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
    @JoinColumn(name = "idClasse")
    private Classe classe;

    public Seance() {}

    public int getIdSeance() { return idSeance; }
    public void setIdSeance(int idSeance) { this.idSeance = idSeance; }

    public String getNomSeance() { return nomSeance; }
    public void setNomSeance(String nomSeance) { this.nomSeance = nomSeance; }

    public boolean isAppelFait() { return appelFait; }
    public void setAppelFait(boolean appelFait) { this.appelFait = appelFait; }

    public LocalDateTime getHeureDebut() { return heureDebut; }
    public void setHeureDebut(LocalDateTime heureDebut) { this.heureDebut = heureDebut; }

    public LocalDateTime getHeureFin() { return heureFin; }
    public void setHeureFin(LocalDateTime heureFin) { this.heureFin = heureFin; }

    public User getEnseignant() { return enseignant; }
    public void setEnseignant(User enseignant) { this.enseignant = enseignant; }

    public Classe getClasse() { return classe; }
    public void setClasse(Classe classe) { this.classe = classe; }

    @Override
    public String toString() {
        return "Seance{id=" + idSeance + ", nom='" + nomSeance + "', debut=" + heureDebut + "}";
    }
}
