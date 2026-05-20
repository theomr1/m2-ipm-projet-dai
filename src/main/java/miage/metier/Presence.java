package miage.metier;

import javax.persistence.Column;
import javax.persistence.Entity;
import javax.persistence.EnumType;
import javax.persistence.Enumerated;
import javax.persistence.FetchType;
import javax.persistence.GeneratedValue;
import javax.persistence.GenerationType;
import javax.persistence.Id;
import javax.persistence.JoinColumn;
import javax.persistence.ManyToOne;
import javax.persistence.Table;
import miage.metier.Justificatif;

@Entity
@Table(name = "PRESENCE")
public class Presence {

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private int idPresence;

    @ManyToOne(fetch = FetchType.EAGER)
    @JoinColumn(name = "idEtudiant", nullable = false)
    private User etudiant;

    @ManyToOne(fetch = FetchType.EAGER)
    @JoinColumn(name = "idSeance", nullable = false)
    private Seance seance;

    @ManyToOne(fetch = FetchType.EAGER)
    @JoinColumn(name = "idJustificatif", nullable = true)
    private Justificatif justificatif;

    @Enumerated(EnumType.STRING)
    @Column(nullable = false)
    private StatutPresence statut;

    @Column(length = 512)
    private String annotation;

    public Presence() {}

    public Presence(User etudiant, Seance seance, StatutPresence statut, String annotation, Justificatif justificatif) {
        this.etudiant = etudiant;
        this.seance = seance;
        this.statut = statut;
        this.annotation = annotation;
        this.justificatif = justificatif;
    }

    public int getIdPresence() { return idPresence; }
    public void setIdPresence(int idPresence) { this.idPresence = idPresence; }

    public User getEtudiant() { return etudiant; }
    public void setEtudiant(User etudiant) { this.etudiant = etudiant; }

    public Seance getSeance() { return seance; }
    public void setSeance(Seance seance) { this.seance = seance; }

    public Justificatif getJustificatif() { return justificatif; }
    public void setJustificatif(Justificatif justificatif) { this.justificatif = justificatif; }

    public StatutPresence getStatut() { return statut; }
    public void setStatut(StatutPresence statut) { this.statut = statut; }

    public String getAnnotation() { return annotation; }
    public void setAnnotation(String annotation) { this.annotation = annotation; }

    @Override
    public String toString() {
        return "Presence{id=" + idPresence + ", etudiant=" + (etudiant != null ? etudiant.getPrenom() : "?")
                + ", seance=" + (seance != null ? (seance.getCours() == null ? "" : seance.getCours().getNomCours()) : "?")
                + ", statut=" + statut
                + ", justificatif=" + (justificatif != null ? justificatif.getNomFichier() : "aucun") + "}";
    }
}
