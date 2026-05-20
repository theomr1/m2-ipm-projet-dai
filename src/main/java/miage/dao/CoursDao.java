package miage.dao;

import java.util.ArrayList;
import java.util.List;

import miage.metier.Cours;
import miage.metier.Seance;
import org.hibernate.Session;
import org.hibernate.Transaction;

public class CoursDao {

    public void create(Cours c) {
        try (Session session = HibernateUtil.getSessionFactory().getCurrentSession()) {
            Transaction t = session.beginTransaction();
            session.save(c);
            t.commit();
        }
    }

    public Cours read(int id) {
        try (Session session = HibernateUtil.getSessionFactory().getCurrentSession()) {
            session.beginTransaction();
            Cours obj = session.get(Cours.class, id);
            session.getTransaction().commit();
            return obj;
        }
    }

    public void update(Cours obj) {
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
            
            Cours cours = session.get(Cours.class, id);
            if (cours != null) {
                // 1. Pour chaque séance du cours, supprimer les présences d'abord
                for (Seance seance : cours.getSeances()) {
                    session.createQuery(
                        "DELETE FROM Presence p WHERE p.seance.idSeance = :idSeance"
                    ).setParameter("idSeance", seance.getIdSeance())
                     .executeUpdate();
                }
                
                // 2. Supprimer les séances du cours
                session.createQuery(
                    "DELETE FROM Seance s WHERE s.cours.idCours = :idCours"
                ).setParameter("idCours", id)
                 .executeUpdate();
                
                // 3. Supprimer le cours
                session.delete(cours);
            }
            
            t.commit();
        }
    }

    public List<Cours> list() {
        Session session = HibernateUtil.getSessionFactory().getCurrentSession();
        try {
            session.beginTransaction();

            List<Cours> ids = session.createQuery(
                "SELECT c FROM Cours c WHERE c.actif = true",
                Cours.class
            ).list();

            if (ids.isEmpty()) {
                session.getTransaction().commit();
                return new ArrayList<>();
            }

            List<Cours> result = session.createQuery(
                "SELECT DISTINCT c FROM Cours c LEFT JOIN FETCH c.seances WHERE c.idCours IN (:ids)",
                Cours.class
            )
            .setHint("hibernate.query.passDistinctThrough", false)
            .setParameter("ids", ids)
            .list();

            session.getTransaction().commit();
            return ids;
        } catch (Exception e) {
            if (session.getTransaction() != null && session.getTransaction().isActive()) {
                session.getTransaction().rollback();
            }
            throw e;
        }
    }   
    
    public List<Cours> listAll() {
        Session session = HibernateUtil.getSessionFactory().getCurrentSession();
        try {
            session.beginTransaction();

            List<Cours> ids = session.createQuery(
                "SELECT c FROM Cours c",
                Cours.class
            ).list();

            if (ids.isEmpty()) {
                session.getTransaction().commit();
                return new ArrayList<>();
            }

            List<Cours> result = session.createQuery(
                "SELECT DISTINCT c FROM Cours c LEFT JOIN FETCH c.seances WHERE c.idCours IN (:ids)",
                Cours.class
            )
            .setHint("hibernate.query.passDistinctThrough", false)
            .setParameter("ids", ids)
            .list();

            session.getTransaction().commit();
            return ids;
        } catch (Exception e) {
            if (session.getTransaction() != null && session.getTransaction().isActive()) {
                session.getTransaction().rollback();
            }
            throw e;
        }
    }    

    public void setActif(int id, boolean actif) {
        try (Session session = HibernateUtil.getSessionFactory().getCurrentSession()) {
            Transaction t = session.beginTransaction();
            Cours c = session.get(Cours.class, id);
            if (c != null) c.setActif(actif);
            t.commit();
        }
    }
}
