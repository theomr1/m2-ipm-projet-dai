package miage.dao;

import java.util.List;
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
            Seance obj = session.get(Seance.class, id);
            if (obj != null) session.delete(obj);
            t.commit();
        }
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
