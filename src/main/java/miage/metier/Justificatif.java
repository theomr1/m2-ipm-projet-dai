package miage.metier;

import java.time.LocalDateTime;
import javax.persistence.Column;
import javax.persistence.Entity;
import javax.persistence.EnumType;
import javax.persistence.Enumerated;
import javax.persistence.FetchType;
import javax.persistence.GeneratedValue;
import javax.persistence.GenerationType;
import javax.persistence.Id;
import javax.persistence.JoinColumn;
import javax.persistence.Lob;
import javax.persistence.ManyToOne;
import javax.persistence.Table;

@Entity
@Table(name = "JUSTIFICATIF")
public class Justificatif {

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private int idJustificatif;

    private String nomFichier;

    @Lob
    @Column(nullable = true)
    private byte[] fichierPdf;

    private LocalDateTime dateDepot;

    // When set, this is a date-range declaration (not tied to a specific Presence)
    private LocalDateTime dateDebut;
    private LocalDateTime dateFin;

    @Enumerated(EnumType.STRING)
    @Column(nullable = false)
    private StatutValidation validation = StatutValidation.EN_COURS_DE_VALIDATION;

    @Column(length = 1000)
    private String commentaire;

    @ManyToOne(fetch = FetchType.EAGER)
    @JoinColumn(name = "idEtudiant", nullable = false)
    private User etudiant;

    public Justificatif() {}

    /** For student uploading a justificatif for an existing absence. */
    public Justificatif(String nomFichier, byte[] fichierPdf, LocalDateTime dateDepot, User etudiant) {
        this.nomFichier = nomFichier;
        this.fichierPdf = fichierPdf;
        this.dateDepot = dateDepot;
        this.etudiant = etudiant;
        this.validation = StatutValidation.EN_COURS_DE_VALIDATION;
    }

    /** For a date-range declaration (by student or scolarité). */
    public Justificatif(User etudiant, LocalDateTime dateDebut, LocalDateTime dateFin,
                        String motif, byte[] fichierPdf, String nomFichier) {
        this.etudiant = etudiant;
        this.dateDebut = dateDebut;
        this.dateFin = dateFin;
        this.commentaire = motif;
        this.fichierPdf = fichierPdf;
        this.nomFichier = nomFichier;
        this.dateDepot = LocalDateTime.now();
        this.validation = StatutValidation.EN_COURS_DE_VALIDATION;
    }

    /** Returns true if this is a date-range declaration (not tied to a specific Presence). */
    public boolean isDeclaration() {
        return dateDebut != null;
    }

    /** Returns true if this declaration covers the given point in time. */
    public boolean coversDate(LocalDateTime date) {
        if (dateDebut == null || dateFin == null || date == null) return false;
        return !date.isBefore(dateDebut) && !date.isAfter(dateFin);
    }

    public int getIdJustificatif() { return idJustificatif; }
    public void setIdJustificatif(int idJustificatif) { this.idJustificatif = idJustificatif; }

    public String getNomFichier() { return nomFichier; }
    public void setNomFichier(String nomFichier) { this.nomFichier = nomFichier; }

    public byte[] getFichierPdf() { return fichierPdf; }
    public void setFichierPdf(byte[] fichierPdf) { this.fichierPdf = fichierPdf; }

    public LocalDateTime getDateDepot() { return dateDepot; }
    public void setDateDepot(LocalDateTime dateDepot) { this.dateDepot = dateDepot; }

    public LocalDateTime getDateDebut() { return dateDebut; }
    public void setDateDebut(LocalDateTime dateDebut) { this.dateDebut = dateDebut; }

    public LocalDateTime getDateFin() { return dateFin; }
    public void setDateFin(LocalDateTime dateFin) { this.dateFin = dateFin; }

    public StatutValidation getValidation() { return validation; }
    public void setValidation(StatutValidation validation) { this.validation = validation; }

    public String getCommentaire() { return commentaire; }
    public void setCommentaire(String commentaire) { this.commentaire = commentaire; }

    public User getEtudiant() { return etudiant; }
    public void setEtudiant(User etudiant) { this.etudiant = etudiant; }

    @Override
    public String toString() {
        return "Justificatif{id=" + idJustificatif + ", nom='" + nomFichier + "', validation=" + validation + "}";
    }
}
