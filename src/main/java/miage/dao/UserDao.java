package miage.dao;

import java.util.List;
import miage.metier.User;

import org.hibernate.Session;
import org.hibernate.Transaction;

public class UserDao {

    /*----- CREATE -----*/
    public void create(User obj) {
        try (Session session = HibernateUtil.getSessionFactory().getCurrentSession()) {
            Transaction t = session.beginTransaction();
            session.save(obj);
            t.commit();
        }
    }

    /*----- READ -----*/
    public User read(int id) {
        try (Session session = HibernateUtil.getSessionFactory().getCurrentSession()) {
            session.beginTransaction();
            User obj = session.get(User.class, id);
            session.getTransaction().commit();
            return obj;
        }
    }

    /*----- UPDATE -----*/
    public void update(User obj) {
        try (Session session = HibernateUtil.getSessionFactory().getCurrentSession()) {
            Transaction t = session.beginTransaction();
            session.update(obj);
            t.commit();
        }
    }

    /*----- DELETE -----*/
    public void delete(int id) {
        try (Session session = HibernateUtil.getSessionFactory().getCurrentSession()) {
            Transaction t = session.beginTransaction();
            // Presences reference User (idEtudiant) and Justificatif — delete first
            session.createQuery("DELETE FROM Presence WHERE etudiant.id = :id")
                   .setParameter("id", id).executeUpdate();
            // Justificatifs reference User (idEtudiant)
            session.createQuery("DELETE FROM Justificatif WHERE etudiant.id = :id")
                   .setParameter("id", id).executeUpdate();
            // Seances may reference User as enseignant — nullify
            session.createQuery("UPDATE Seance SET enseignant = null WHERE enseignant.id = :id")
                   .setParameter("id", id).executeUpdate();
            // Remove from junction tables (not manageable via HQL)
            session.createNativeQuery("DELETE FROM CLASSE_ELEVE WHERE idUser = :id")
                   .setParameter("id", id).executeUpdate();
            session.createNativeQuery("DELETE FROM GROUPE_ELEVE WHERE idUser = :id")
                   .setParameter("id", id).executeUpdate();
            // Clear L1 cache after bulk ops, then delete
            session.clear();
            User obj = session.get(User.class, id);
            if (obj != null) session.delete(obj);
            t.commit();
        }
    }

    /*----- LIST ALL -----*/
    public List<User> list() {
        try (Session session = HibernateUtil.getSessionFactory().getCurrentSession()) {
            session.beginTransaction();
            List<User> result = session.createQuery("FROM User", User.class).list();
            session.getTransaction().commit();
            return result;
        }
    }
    
    public User getByEmail(String email) {
        try (Session session = HibernateUtil.getSessionFactory().getCurrentSession()) {
            session.beginTransaction();
            List<User> results = session.createQuery("FROM User WHERE mail = :email", User.class)
                                        .setParameter("email", email)
                                        .setMaxResults(1)
                                        .list();
            session.getTransaction().commit();
            return results.isEmpty() ? null : results.get(0);
        }
    }

	public User getUser(int userId) {
        try (Session session = HibernateUtil.getSessionFactory().getCurrentSession()) {
            session.beginTransaction();
            List<User> results = session.createQuery("FROM User WHERE idUtilisateur = :userId", User.class)
                                        .setParameter("userId", userId)
                                        .setMaxResults(1)
                                        .list();
            session.getTransaction().commit();
            return results.isEmpty() ? null : results.get(0);
        }
	}
}
