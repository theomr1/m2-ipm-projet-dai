package miage.dao;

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

    public Seance read(int id) {
        try (Session session = HibernateUtil.getSessionFactory().getCurrentSession()) {
            session.beginTransaction();
            Seance obj = session.get(Seance.class, id);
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
            Cours obj = session.get(Cours.class, id);
            if (obj != null) session.delete(obj);
            t.commit();
        }
    }

    public List<Cours> list() {
        try (Session session = HibernateUtil.getSessionFactory().getCurrentSession()) {
            session.beginTransaction();
            
            List<Cours> result = session.createQuery(
                "SELECT DISTINCT c FROM Cours c",
                Cours.class
            ).list();
            session.getTransaction().commit();
            return result;
        }
    }
}
