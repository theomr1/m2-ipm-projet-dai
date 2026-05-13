package miage.dao;

import java.util.List;
import miage.metier.Classe;
import miage.metier.User;
import org.hibernate.Session;
import org.hibernate.Transaction;

public class ClasseDao {

    public void create(Classe obj) {
        try (Session session = HibernateUtil.getSessionFactory().getCurrentSession()) {
            Transaction t = session.beginTransaction();
            session.save(obj);
            t.commit();
        }
    }

    public Classe read(int id) {
        try (Session session = HibernateUtil.getSessionFactory().getCurrentSession()) {
            session.beginTransaction();
            Classe obj = session.get(Classe.class, id);
            session.getTransaction().commit();
            return obj;
        }
    }

    public void update(Classe obj) {
        try (Session session = HibernateUtil.getSessionFactory().getCurrentSession()) {
            Transaction t = session.beginTransaction();
            session.update(obj);
            t.commit();
        }
    }

    public void delete(int id) {
        try (Session session = HibernateUtil.getSessionFactory().getCurrentSession()) {
            Transaction t = session.beginTransaction();
            Classe obj = session.get(Classe.class, id);
            if (obj != null) {
                obj.getEleves().clear();
                session.delete(obj);
            }
            t.commit();
        }
    }

    public List<Classe> list() {
        try (Session session = HibernateUtil.getSessionFactory().getCurrentSession()) {
            session.beginTransaction();
            List<Classe> result = session.createQuery("FROM Classe", Classe.class).list();
            session.getTransaction().commit();
            return result;
        }
    }

    public void addEleve(int idClasse, int idUser) {
        try (Session session = HibernateUtil.getSessionFactory().getCurrentSession()) {
            Transaction t = session.beginTransaction();
            Classe classe = session.get(Classe.class, idClasse);
            User user = session.get(User.class, idUser);
            if (classe != null && user != null) {
                classe.getEleves().add(user);
            }
            t.commit();
        }
    }

    // Removes the student from the class AND from every group within that class
    public void removeEleve(int idClasse, int idUser) {
        try (Session session = HibernateUtil.getSessionFactory().getCurrentSession()) {
            Transaction t = session.beginTransaction();

            session.createNativeQuery(
                "DELETE FROM GROUPE_ELEVE WHERE idUser = :idUser " +
                "AND idGroupe IN (SELECT idGroupe FROM GROUPE WHERE idClasse = :idClasse)"
            ).setParameter("idUser", idUser).setParameter("idClasse", idClasse).executeUpdate();

            Classe classe = session.get(Classe.class, idClasse);
            if (classe != null) {
                classe.getEleves().removeIf(u -> u.getId() == idUser);
            }

            t.commit();
        }
    }
}
