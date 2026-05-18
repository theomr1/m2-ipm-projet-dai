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
    @Column(nullable = false)
    private byte[] fichierPdf;

    private LocalDateTime dateDepot;

    @Enumerated(EnumType.STRING)
    @Column(nullable = false)
    private StatutValidation validation = StatutValidation.EN_COURS_DE_VALIDATION;

    @ManyToOne(fetch = FetchType.EAGER)
    @JoinColumn(name = "idEtudiant", nullable = false)
    private User etudiant;

    public Justificatif() {}

    public Justificatif(String nomFichier, byte[] fichierPdf, LocalDateTime dateDepot, User etudiant) {
        this.nomFichier = nomFichier;
        this.fichierPdf = fichierPdf;
        this.dateDepot = dateDepot;
        this.etudiant = etudiant;
        this.validation = StatutValidation.EN_COURS_DE_VALIDATION;
    }

    public int getIdJustificatif() { return idJustificatif; }
    public void setIdJustificatif(int idJustificatif) { this.idJustificatif = idJustificatif; }

    public String getNomFichier() { return nomFichier; }
    public void setNomFichier(String nomFichier) { this.nomFichier = nomFichier; }

    public byte[] getFichierPdf() { return fichierPdf; }
    public void setFichierPdf(byte[] fichierPdf) { this.fichierPdf = fichierPdf; }

    public LocalDateTime getDateDepot() { return dateDepot; }
    public void setDateDepot(LocalDateTime dateDepot) { this.dateDepot = dateDepot; }

    public StatutValidation getValidation() { return validation; }
    public void setValidation(StatutValidation validation) { this.validation = validation; }

    public User getEtudiant() { return etudiant; }
    public void setEtudiant(User etudiant) { this.etudiant = etudiant; }

    @Override
    public String toString() {
        return "Justificatif{id=" + idJustificatif + ", nom='" + nomFichier + "', validation=" + validation + "}";
    }
}
