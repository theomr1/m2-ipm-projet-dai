package miage.metier;

import java.sql.Date;

import javax.persistence.Entity;
import javax.persistence.GeneratedValue;
import javax.persistence.GenerationType;
import javax.persistence.Id;
import javax.persistence.Lob;
import javax.persistence.Table;

import miage.utils.Hash;

@Entity
@Table(name = "User")
public class User {

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private int idUtilisateur;

    private String prenom;
    
    private String nom;
    
    private String mail;
    
    private Date dateNaissance;
    
    @Lob
    private byte[] photo;
    
    private String mdp;

    private Role role = null;

    public User() {}

    public User(String prenom, String nom, String mail, byte[] photo, String motDePasse, Date dateN) {
        this.prenom = prenom;
        this.nom = nom;
        this.mail = mail;
        this.photo = photo;
		this.mdp = Hash.hash(motDePasse);
		this.dateNaissance = dateN;
    }

    public int getId() { return idUtilisateur; }
    public void setId(int id) { this.idUtilisateur = id; }

    public String getPrenom() {
		return prenom;
	}

	public void setPrenom(String prenom) {
		this.prenom = prenom;
	}

	public String getNom() {
		return nom;
	}

	public void setNom(String nom) {
		this.nom = nom;
	}

	public String getMail() {
		return mail;
	}

	public void setMail(String mail) {
		this.mail = mail;
	}

	public byte[] getPhoto() {
		return photo;
	}

	public void setPhoto(byte[] photo) {
		this.photo = photo;
	}

	public String getMdp() {
		return mdp;
	}

	public void setMdp(String newMdp) {
		this.mdp = newMdp;
	}

	public Role getRole() {
		return role;
	}

	public void setRole(Role role) {
		this.role = role;
	}

	public Date getDateNaissance() {
		return dateNaissance;
	}

	public void setDateNaissance(Date dateNaissance) {
		this.dateNaissance = dateNaissance;
	}

	@Override
	public String toString() {
		return "User [id=" + idUtilisateur + ", prenom=" + prenom + ", nom=" + nom + ", mail=" + mail + ", dateNaissance="
				+ dateNaissance + ", photo=" + photo + ", mdp=" + mdp + ", role=" + role + "]";
	}
}
