package miage.dao;

import java.util.List;
import miage.metier.PasswordResetToken;
import miage.metier.User;

import org.hibernate.Session;
import org.hibernate.Transaction;

public class TokenDao {

    public void create(PasswordResetToken obj) {
        try (Session session = HibernateUtil.getSessionFactory().getCurrentSession()) {
            Transaction t = session.beginTransaction();
            session.save(obj);
            t.commit();
        }
    }

    public void update(PasswordResetToken obj) {
        try (Session session = HibernateUtil.getSessionFactory().getCurrentSession()) {
            Transaction t = session.beginTransaction();
            session.update(obj);
            t.commit();
        }
    }

    public PasswordResetToken findByToken(String token) {
        Transaction transaction = null;
        PasswordResetToken passwordResetTokenUser = null;

        try (Session session = HibernateUtil.getSessionFactory().openSession()) {
            transaction = session.beginTransaction();
            passwordResetTokenUser = session.createQuery("from PasswordResetToken where token = :token", PasswordResetToken.class)
                          .setParameter("token", token)
                          .uniqueResult();

            transaction.commit();
        } catch (Exception e) {
            if (transaction != null) {
                transaction.rollback();
            }
            e.printStackTrace();
        }

        return passwordResetTokenUser;
    }
}
