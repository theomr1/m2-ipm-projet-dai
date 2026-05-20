package miage.dao;

import java.util.List;
import miage.metier.Groupe;
import miage.metier.User;
import org.hibernate.Session;
import org.hibernate.Transaction;

public class GroupeDao {

    public void create(Groupe obj) {
        try (Session session = HibernateUtil.getSessionFactory().getCurrentSession()) {
            Transaction t = session.beginTransaction();
            session.save(obj);
            t.commit();
        }
    }

    public Groupe read(int id) {
        try (Session session = HibernateUtil.getSessionFactory().getCurrentSession()) {
            session.beginTransaction();
            Groupe obj = session.get(Groupe.class, id);
            session.getTransaction().commit();
            return obj;
        }
    }

    public void update(Groupe obj) {
        try (Session session = HibernateUtil.getSessionFactory().getCurrentSession()) {
            Transaction t = session.beginTransaction();
            session.update(obj);
            t.commit();
        }
    }

    public void delete(int id) {
        try (Session session = HibernateUtil.getSessionFactory().getCurrentSession()) {
            Transaction t = session.beginTransaction();
            // Remove groupe from seance-groupe junction table (owned by Seance)
            session.createNativeQuery("DELETE FROM SEANCE_GROUPE WHERE idGroupe = :id")
                   .setParameter("id", id).executeUpdate();
            // Clear L1 cache after bulk op, then delete groupe (Hibernate cleans GROUPE_ELEVE)
            session.clear();
            Groupe obj = session.get(Groupe.class, id);
            if (obj != null) {
                obj.getEleves().clear();
                session.delete(obj);
            }
            t.commit();
        }
    }

    public List<Groupe> list() {
        try (Session session = HibernateUtil.getSessionFactory().getCurrentSession()) {
            session.beginTransaction();
            List<Groupe> result = session.createQuery(
                "SELECT g FROM Groupe g LEFT JOIN FETCH g.classe LEFT JOIN FETCH g.eleves",
                Groupe.class
            ).list();
            session.getTransaction().commit();
            return result;
        }
    }

    public List<Groupe> listByClasse(int idClasse) {
        try (Session session = HibernateUtil.getSessionFactory().getCurrentSession()) {
            session.beginTransaction();
            List<Groupe> result = session.createQuery(
                "SELECT g FROM Groupe g LEFT JOIN FETCH g.classe LEFT JOIN FETCH g.eleves WHERE g.classe.idClasse = :idClasse",
                Groupe.class
            ).setParameter("idClasse", idClasse).list();
            session.getTransaction().commit();
            return result;
        }
    }

    public void addEleve(int idGroupe, int idUser) {
        try (Session session = HibernateUtil.getSessionFactory().getCurrentSession()) {
            Transaction t = session.beginTransaction();
            Groupe groupe = session.get(Groupe.class, idGroupe);
            User user = session.get(User.class, idUser);
            if (groupe != null && user != null) {
                groupe.getEleves().add(user);
            }
            t.commit();
        }
    }

    public void removeEleve(int idGroupe, int idUser) {
        try (Session session = HibernateUtil.getSessionFactory().getCurrentSession()) {
            Transaction t = session.beginTransaction();
            Groupe groupe = session.get(Groupe.class, idGroupe);
            User user = session.get(User.class, idUser);
            if (groupe != null && user != null) {
                groupe.getEleves().removeIf(u -> u.getId() == idUser);
            }
            t.commit();
        }
    }
}
