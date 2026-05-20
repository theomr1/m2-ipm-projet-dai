package miage.dao;

import java.util.List;

import miage.metier.Cours;
import miage.metier.Seance;
import org.hibernate.Session;
import org.hibernate.Transaction;

public class SeanceDao {

    public void create(Seance obj) {
        try (Session session = HibernateUtil.getSessionFactory().getCurrentSession()) {
        	Transaction t = session.beginTransaction();
            session.save(obj);
            t.commit();
        }
    }

    public Seance read(int id) {
        try (Session session = HibernateUtil.getSessionFactory().getCurrentSession()) {
            session.beginTransaction();
            Seance obj = session.get(Seance.class, id);
            session.getTransaction().commit();
            return obj;
        }
    }

    public void update(Seance obj) {
        try (Session session = HibernateUtil.getSessionFactory().getCurrentSession()) {
            Transaction t = session.beginTransaction();
            
            session.merge(obj);
            t.commit();
        }
    }

    public void setAppelFait(int idSeance, boolean value) {
        try (Session session = HibernateUtil.getSessionFactory().getCurrentSession()) {
            Transaction t = session.beginTransaction();
            Seance s = session.get(Seance.class, idSeance);
            if (s != null) s.setAppelFait(value);
            t.commit();
        }
    }

    public void delete(int id) {
        try (Session session = HibernateUtil.getSessionFactory().getCurrentSession()) {
            Transaction t = session.beginTransaction();
            // Presences reference Seance (idSeance) — delete them first
            session.createQuery("DELETE FROM Presence WHERE seance.idSeance = :id")
                   .setParameter("id", id).executeUpdate();
            // Clear L1 cache after bulk op, then delete seance (Hibernate cleans SEANCE_CLASSE/SEANCE_GROUPE)
            session.clear();
            Seance obj = session.get(Seance.class, id);
            if (obj != null) {
                obj.getClasses().clear();
                obj.getGroupes().clear();
                session.delete(obj);
            }
            t.commit();
        }
    }

    /** Returns all seances in which the given student is enrolled (via their classes). */
    public List<Seance> listForEtudiant(miage.metier.User etudiant) {
        List<Seance> all = list();
        List<Seance> result = new java.util.ArrayList<>();
        for (Seance s : all) {
            outer:
            for (miage.metier.Classe c : s.getClasses()) {
                for (miage.metier.User e : c.getEleves()) {
                    if (e.getId() == etudiant.getId()) {
                        result.add(s);
                        break outer;
                    }
                }
            }
        }
        result.sort((a, b) -> {
            if (a.getHeureDebut() == null) return 1;
            if (b.getHeureDebut() == null) return -1;
            return a.getHeureDebut().compareTo(b.getHeureDebut());
        });
        return result;
    }

    public List<Seance> list() {
        try (Session session = HibernateUtil.getSessionFactory().getCurrentSession()) {
            session.beginTransaction();
            // DISTINCT avoids duplicate rows from the EAGER join on enseignant.
            // classes and groupes (ManyToMany EAGER) are loaded via secondary selects.
            List<Seance> result = session.createQuery(
                "SELECT DISTINCT s FROM Seance s LEFT JOIN FETCH s.enseignant",
                Seance.class
            ).list();
            session.getTransaction().commit();
            return result;
        }
    }
}
