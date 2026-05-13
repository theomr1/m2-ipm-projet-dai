package miage.dao;

import java.util.List;
import miage.metier.TestTable;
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
    public List<TestTable> list() {
        try (Session session = HibernateUtil.getSessionFactory().getCurrentSession()) {
            session.beginTransaction();
            List<TestTable> result = session.createQuery("from User", TestTable.class).list();
            session.getTransaction().commit();
            return result;
        }
    }
    
    public User getByEmail(String email) {
        Transaction transaction = null;
        User user = null;

        try (Session session = HibernateUtil.getSessionFactory().openSession()) {
            transaction = session.beginTransaction();
            user = session.createQuery("from User where mail = :email", User.class)
                          .setParameter("email", email)
                          .uniqueResult();

            transaction.commit();
        } catch (Exception e) {
            if (transaction != null) {
                transaction.rollback();
            }
            e.printStackTrace();
        }

        return user;
    }
}
