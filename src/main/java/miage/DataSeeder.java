package miage;

import java.sql.Date;
import java.time.LocalDateTime;
import javax.servlet.ServletContextEvent;
import javax.servlet.ServletContextListener;
import javax.servlet.annotation.WebListener;
import miage.dao.HibernateUtil;
import miage.metier.Classe;
import miage.metier.Groupe;
import miage.metier.Justificatif;
import miage.metier.Presence;
import miage.metier.Seance;
import miage.metier.StatutPresence;
import miage.metier.User;
import org.hibernate.Session;
import org.hibernate.Transaction;

@WebListener
public class DataSeeder implements ServletContextListener {

    @Override
    public void contextInitialized(ServletContextEvent sce) {
        try (Session checkSession = HibernateUtil.getSessionFactory().getCurrentSession()) {
            checkSession.beginTransaction();
            Long count = (Long) checkSession.createQuery("SELECT COUNT(u) FROM User u").uniqueResult();
            checkSession.getTransaction().commit();
            if (count != null && count > 0) {
                System.out.println("[DataSeeder] Données déjà présentes (" + count + " users), skip.");
                return;
            }
        } catch (Exception e) {
            System.err.println("[DataSeeder] Erreur vérification : " + e.getMessage());
            return;
        }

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

            // Séances
            Seance s1 = new Seance();
            s1.setNomSeance("Maths TD1");
            s1.setEnseignant(admin);
            s1.setHeureDebut(LocalDateTime.of(2026, 5, 20, 9, 0));
            s1.setHeureFin(LocalDateTime.of(2026, 5, 20, 11, 0));
            s1.getClasses().add(c1);
            s1.getGroupes().add(c1g1);
            session.save(s1);

            Seance s2 = new Seance();
            s2.setNomSeance("Info TP1");
            s2.setEnseignant(admin);
            s2.setHeureDebut(LocalDateTime.of(2026, 5, 21, 14, 0));
            s2.setHeureFin(LocalDateTime.of(2026, 5, 21, 16, 0));
            s2.getClasses().add(c2);
            s2.getGroupes().add(c2g1);
            session.save(s2);

            Seance s3 = new Seance();
            s3.setNomSeance("Algo CM1");
            s3.setEnseignant(admin);
            s3.setHeureDebut(LocalDateTime.of(2026, 5, 22, 8, 0));
            s3.setHeureFin(LocalDateTime.of(2026, 5, 22, 10, 0));
            s3.getClasses().add(c1);
            s3.getClasses().add(c2);
            session.save(s3);

            // Justificatifs (PDF simulé en bytes)
            byte[] fakePdf = "%PDF-1.4 fake content".getBytes();
            Justificatif j1 = new Justificatif("certificat_medical_carol.pdf", fakePdf,
                    LocalDateTime.of(2026, 5, 22, 10, 30), carol);
            Justificatif j2 = new Justificatif("justif_retard_bob.pdf", fakePdf,
                    LocalDateTime.of(2026, 5, 20, 12, 0), bob);
            session.save(j1);
            session.save(j2);

            // Présences — Maths TD1 (s1) : alice PRESENT, bob EN_RETARD avec justif
            session.save(new Presence(alice, s1, StatutPresence.PRESENT, null, null));
            session.save(new Presence(bob,   s1, StatutPresence.EN_RETARD, "Arrivé 15 min après le début", j2));

            // Présences — Info TP1 (s2) : carol ABSENT avec justif médical
            session.save(new Presence(carol, s2, StatutPresence.ABSENT, "Absence justifiée — certificat médical", j1));

            // Présences — Algo CM1 (s3) : alice PRESENT, bob PRESENT, carol EN_RETARD sans justif
            session.save(new Presence(alice, s3, StatutPresence.PRESENT, null, null));
            session.save(new Presence(bob,   s3, StatutPresence.PRESENT, null, null));
            session.save(new Presence(carol, s3, StatutPresence.EN_RETARD, "Problème de transport", null));

            tx.commit();
            System.out.println("[DataSeeder] Données de test insérées.");
        } catch (Exception e) {
            System.err.println("[DataSeeder] Erreur : " + e.getMessage());
        }
    }

    @Override
    public void contextDestroyed(ServletContextEvent sce) {}
}
