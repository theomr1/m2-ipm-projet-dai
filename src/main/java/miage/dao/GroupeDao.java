package miage.dao;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.List;

import miage.metier.Classe;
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
                "FROM Groupe g ORDER BY g.classe.idClasse, g.nomGroupe",
                Groupe.class
            ).list();

            if (!result.isEmpty()) {
                session.createQuery("FROM Classe c", Classe.class).list();
                session.createQuery("FROM User e", User.class).list();
            }

            session.getTransaction().commit();
            return result;
        }
    }

    public List<Groupe> listByClasse(int idClasse) {
        try (Session session = HibernateUtil.getSessionFactory().getCurrentSession()) {
            session.beginTransaction();

            List<Groupe> result = session.createQuery(
                "FROM Groupe g WHERE g.classe.idClasse = :idClasse ORDER BY g.classe.idClasse, g.nomGroupe",
                Groupe.class
            ).setParameter("idClasse", idClasse).list();

            if (!result.isEmpty()) {
                session.createQuery(
                    "FROM User e WHERE e IN (SELECT ge FROM Groupe g JOIN g.eleves ge WHERE g.classe.idClasse = :idClasse)",
                    User.class
                ).setParameter("idClasse", idClasse).list();
            }

            session.getTransaction().commit();
            return result;
        }
    }    public void addEleve(int idGroupe, int idUser) {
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

    public List<Groupe> readByClasse(int idClasse) {
        try (Session session = HibernateUtil.getSessionFactory().getCurrentSession()) {
            Transaction t = session.beginTransaction();
            List<Groupe> groupes = session
                    .createQuery("FROM Groupe g WHERE g.classe.idClasse = :idClasse", Groupe.class)
                    .setParameter("idClasse", idClasse)
                    .getResultList();
            t.commit();
            return groupes;
        }
    }
    
}
