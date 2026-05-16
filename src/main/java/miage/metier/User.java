package miage.metier;

import java.sql.Date;

import javax.persistence.Entity;
import javax.persistence.GeneratedValue;
import javax.persistence.GenerationType;
import javax.persistence.Id;
import javax.persistence.Table;

import miage.utils.Hash;

@Entity
@Table(name = "User")
public class User {

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private int idUser;

    private String prenom;
    
    private String nom;
    
    private String mail;
    
    private Date dateNaissance;
    
    private String photo;
    
    private String pwd;

    
    private Role role = null;

    public User() {}

    public User(String prenom, String nom, String mail, String photo, String password, Date dateN) {
        this.prenom = prenom;
        this.nom = nom;
        this.mail = mail;
        this.photo = photo;
		this.pwd = Hash.hash(password);
		this.dateNaissance = dateN;
    }

    public int getId() { return idUser; }
    public void setId(int id) { this.idUser = id; }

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

	public String getPhoto() {
		return photo;
	}

	public void setPhoto(String photo) {
		this.photo = photo;
	}

	public String getPwd() {
		return pwd;
	}

	public void setPwd(String newPwd) {
		this.pwd = newPwd;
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
		return "User [id=" + idUser + ", prenom=" + prenom + ", nom=" + nom + ", mail=" + mail + ", dateNaissance="
				+ dateNaissance + ", photo=" + photo + ", mdp=" + pwd + ", role=" + role + "]";
	}
}
