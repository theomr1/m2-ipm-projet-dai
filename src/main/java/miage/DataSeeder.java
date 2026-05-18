package miage;

import java.sql.Date;
import java.time.LocalDateTime;
import javax.servlet.ServletContextEvent;
import javax.servlet.ServletContextListener;
import javax.servlet.annotation.WebListener;
import miage.dao.HibernateUtil;
import miage.metier.Classe;
import miage.metier.Groupe;
import miage.metier.Seance;
import miage.metier.User;
import org.hibernate.Session;
import org.hibernate.Transaction;

@WebListener
public class DataSeeder implements ServletContextListener {

    @Override
    public void contextInitialized(ServletContextEvent sce) {
        try (Session session = HibernateUtil.getSessionFactory().getCurrentSession()) {
            Transaction tx = session.beginTransaction();

            // Users
            User admin = new User("a", "a", "a@a.a", null, "a", Date.valueOf("2000-01-01"));
            User alice = new User("Alice", "Martin", "alice@miage.fr", null, "alice123", Date.valueOf("1999-05-12"));
            User bob   = new User("Bob",   "Dupont", "bob@miage.fr",   null, "bob123",   Date.valueOf("2000-03-08"));
            User carol = new User("Carol", "Leroy",  "carol@miage.fr", null, "carol123", Date.valueOf("2001-07-22"));
            session.save(admin);
            session.save(alice);
            session.save(bob);
            session.save(carol);

            // Classes
            Classe c1 = new Classe("c1");
            Classe c2 = new Classe("c2");
            c1.getEleves().add(alice);
            c1.getEleves().add(bob);
            c2.getEleves().add(carol);
            session.save(c1);
            session.save(c2);

            // Groupes
            Groupe c1g1 = new Groupe("c1g1", c1);
            Groupe c1g2 = new Groupe("c1g2", c1);
            Groupe c2g1 = new Groupe("c2g1", c2);
            c1g1.getEleves().add(alice);
            c1g2.getEleves().add(bob);
            c2g1.getEleves().add(carol);
            session.save(c1g1);
            session.save(c1g2);
            session.save(c2g1);

            // Séance
            Seance s = new Seance();
            s.setNomSeance("Maths TD1");
            s.setEnseignant(admin);
            s.setHeureDebut(LocalDateTime.of(2026, 5, 20, 9, 0));
            s.setHeureFin(LocalDateTime.of(2026, 5, 20, 11, 0));
            s.getClasses().add(c1);
            s.getGroupes().add(c1g1);
            session.save(s);

            tx.commit();
            System.out.println("[DataSeeder] Données de test insérées.");
        } catch (Exception e) {
            System.err.println("[DataSeeder] Erreur : " + e.getMessage());
        }
    }

    @Override
    public void contextDestroyed(ServletContextEvent sce) {}
}
