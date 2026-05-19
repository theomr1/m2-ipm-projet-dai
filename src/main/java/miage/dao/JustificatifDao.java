package miage.dao;

import java.util.List;
import miage.metier.Justificatif;
import miage.metier.StatutValidation;
import miage.metier.User;
import org.hibernate.Session;
import org.hibernate.Transaction;

public class JustificatifDao {

    public void create(Justificatif obj) {
        try (Session session = HibernateUtil.getSessionFactory().getCurrentSession()) {
            Transaction t = session.beginTransaction();
            session.save(obj);
            t.commit();
        }
    }

    public Justificatif read(int id) {
        try (Session session = HibernateUtil.getSessionFactory().getCurrentSession()) {
            session.beginTransaction();
            Justificatif obj = session.get(Justificatif.class, id);
            session.getTransaction().commit();
            return obj;
        }
    }

    public void update(Justificatif obj) {
        try (Session session = HibernateUtil.getSessionFactory().getCurrentSession()) {
            Transaction t = session.beginTransaction();
            session.merge(obj);
            t.commit();
        }
    }

    public void delete(int id) {
        try (Session session = HibernateUtil.getSessionFactory().getCurrentSession()) {
            Transaction t = session.beginTransaction();
            Justificatif obj = session.get(Justificatif.class, id);
            if (obj != null) session.delete(obj);
            t.commit();
        }
    }

    public List<Justificatif> list() {
        try (Session session = HibernateUtil.getSessionFactory().getCurrentSession()) {
            session.beginTransaction();
            List<Justificatif> result = session.createQuery(
                "SELECT j FROM Justificatif j LEFT JOIN FETCH j.etudiant",
                Justificatif.class
            ).list();
            session.getTransaction().commit();
            return result;
        }
    }

    public List<Justificatif> listByEtudiant(User etudiant) {
        try (Session session = HibernateUtil.getSessionFactory().getCurrentSession()) {
            session.beginTransaction();
            List<Justificatif> result = session.createQuery(
                "SELECT j FROM Justificatif j WHERE j.etudiant = :etudiant",
                Justificatif.class
            ).setParameter("etudiant", etudiant).list();
            session.getTransaction().commit();
            return result;
        }
    }

    public List<Justificatif> listByValidation(StatutValidation statut) {
        try (Session session = HibernateUtil.getSessionFactory().getCurrentSession()) {
            session.beginTransaction();
            List<Justificatif> result = session.createQuery(
                "SELECT j FROM Justificatif j LEFT JOIN FETCH j.etudiant WHERE j.validation = :statut",
                Justificatif.class
            ).setParameter("statut", statut).list();
            session.getTransaction().commit();
            return result;
        }
    }

    /** Declarations (date-range) for a specific student. */
    public List<Justificatif> listDeclarationsByEtudiant(User etudiant) {
        try (Session session = HibernateUtil.getSessionFactory().getCurrentSession()) {
            session.beginTransaction();
            List<Justificatif> result = session.createQuery(
                "SELECT j FROM Justificatif j WHERE j.etudiant = :etudiant AND j.dateDebut IS NOT NULL ORDER BY j.dateDebut DESC",
                Justificatif.class
            ).setParameter("etudiant", etudiant).list();
            session.getTransaction().commit();
            return result;
        }
    }

    /** All declarations (date-range), regardless of student or status. */
    public List<Justificatif> listAllDeclarations() {
        try (Session session = HibernateUtil.getSessionFactory().getCurrentSession()) {
            session.beginTransaction();
            List<Justificatif> result = session.createQuery(
                "SELECT j FROM Justificatif j LEFT JOIN FETCH j.etudiant WHERE j.dateDebut IS NOT NULL ORDER BY j.dateDepot DESC",
                Justificatif.class
            ).list();
            session.getTransaction().commit();
            return result;
        }
    }
}
