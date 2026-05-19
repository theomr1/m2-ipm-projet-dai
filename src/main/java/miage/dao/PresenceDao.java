package miage.dao;

import java.util.List;
import miage.metier.Presence;
import miage.metier.Seance;
import miage.metier.StatutPresence;
import miage.metier.User;
import org.hibernate.Session;
import org.hibernate.Transaction;

public class PresenceDao {

    public void create(Presence obj) {
        try (Session session = HibernateUtil.getSessionFactory().getCurrentSession()) {
            Transaction t = session.beginTransaction();
            session.save(obj);
            t.commit();
        }
    }

    public Presence read(int id) {
        try (Session session = HibernateUtil.getSessionFactory().getCurrentSession()) {
            session.beginTransaction();
            Presence obj = session.get(Presence.class, id);
            session.getTransaction().commit();
            return obj;
        }
    }

    public void update(Presence obj) {
        try (Session session = HibernateUtil.getSessionFactory().getCurrentSession()) {
            Transaction t = session.beginTransaction();
            session.merge(obj);
            t.commit();
        }
    }

    public void delete(int id) {
        try (Session session = HibernateUtil.getSessionFactory().getCurrentSession()) {
            Transaction t = session.beginTransaction();
            Presence obj = session.get(Presence.class, id);
            if (obj != null) session.delete(obj);
            t.commit();
        }
    }

    public List<Presence> list() {
        try (Session session = HibernateUtil.getSessionFactory().getCurrentSession()) {
            session.beginTransaction();
            List<Presence> result = session.createQuery(
                "SELECT DISTINCT p FROM Presence p LEFT JOIN FETCH p.etudiant LEFT JOIN FETCH p.seance LEFT JOIN FETCH p.justificatif",
                Presence.class
            ).list();
            session.getTransaction().commit();
            return result;
        }
    }

    public List<Presence> listBySeance(Seance seance) {
        try (Session session = HibernateUtil.getSessionFactory().getCurrentSession()) {
            session.beginTransaction();
            List<Presence> result = session.createQuery(
                "SELECT DISTINCT p FROM Presence p LEFT JOIN FETCH p.etudiant LEFT JOIN FETCH p.justificatif WHERE p.seance = :seance",
                Presence.class
            ).setParameter("seance", seance).list();
            session.getTransaction().commit();
            return result;
        }
    }

    public List<Presence> listByEtudiant(User etudiant) {
        try (Session session = HibernateUtil.getSessionFactory().getCurrentSession()) {
            session.beginTransaction();
            List<Presence> result = session.createQuery(
                "SELECT DISTINCT p FROM Presence p LEFT JOIN FETCH p.seance LEFT JOIN FETCH p.justificatif WHERE p.etudiant = :etudiant",
                Presence.class
            ).setParameter("etudiant", etudiant).list();
            session.getTransaction().commit();
            return result;
        }
    }
    
    
    public Presence findBySeanceAndEtudiant(int idSeance, int idEtudiant) {
        try (Session session = HibernateUtil.getSessionFactory().getCurrentSession()) {
            session.beginTransaction();
            Presence result = session.createQuery(
                "FROM Presence p WHERE p.seance.idSeance = :idSeance AND p.etudiant.idUtilisateur = :idEtudiant", 
                Presence.class
            )
            .setParameter("idSeance", idSeance)
            .setParameter("idEtudiant", idEtudiant)
            .uniqueResult();
            session.getTransaction().commit();
            return result;
        }
    }

    public void deleteBySeanceAndEtudiant(int idSeance, int idEtudiant) {
        try (Session session = HibernateUtil.getSessionFactory().getCurrentSession()) {
            Transaction t = session.beginTransaction();
            
            // 1. On récupère d'abord l'objet Presence avec un simple FROM (autorisé par Hibernate)
            Presence presenceASupprimer = session.createQuery(
                "FROM Presence p WHERE p.seance.idSeance = :idSeance AND p.etudiant.idUtilisateur = :idEtudiant", 
                Presence.class
            )
            .setParameter("idSeance", idSeance)
            .setParameter("idEtudiant", idEtudiant)
            .uniqueResult();
            
            // 2. Si on trouve bien l'étudiant dans la liste ponctuelle, on le supprime proprement
            if (presenceASupprimer != null) {
                session.delete(presenceASupprimer);
            }
            
            t.commit();
        }
    }
}
