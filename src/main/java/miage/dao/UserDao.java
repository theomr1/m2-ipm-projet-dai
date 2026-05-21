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
    
    public User getByRole(int role) {
        try (Session session = HibernateUtil.getSessionFactory().getCurrentSession()) {
            session.beginTransaction();
            List<User> results = session.createQuery("FROM User WHERE role = :role", User.class)
                                        .setParameter("role", role)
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
