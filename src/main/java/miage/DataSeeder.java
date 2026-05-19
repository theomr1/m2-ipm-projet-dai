package miage;

import java.sql.Date;
import java.time.LocalDateTime;
import javax.servlet.ServletContextEvent;
import javax.servlet.ServletContextListener;
import javax.servlet.annotation.WebListener;
import miage.dao.HibernateUtil;
import miage.metier.Classe;
import miage.metier.Cours;
import miage.metier.Groupe;
import miage.metier.Justificatif;
import miage.metier.Presence;
import miage.metier.Role;
import miage.metier.Seance;
import miage.metier.StatutPresence;
import miage.metier.StatutValidation;
import miage.metier.User;
import org.hibernate.Session;
import org.hibernate.Transaction;

@WebListener
public class DataSeeder implements ServletContextListener {

    @Override
    public void contextInitialized(ServletContextEvent sce) {
        try (Session check = HibernateUtil.getSessionFactory().getCurrentSession()) {
            check.beginTransaction();
            Long count = (Long) check.createQuery("SELECT COUNT(u) FROM User u").uniqueResult();
            check.getTransaction().commit();
            if (count != null && count > 0) {
                System.out.println("[DataSeeder] Données déjà présentes, skip.");
                return;
            }
        } catch (Exception e) {
            System.err.println("[DataSeeder] Erreur vérification : " + e.getMessage());
            return;
        }

        try (Session s = HibernateUtil.getSessionFactory().getCurrentSession()) {
            Transaction tx = s.beginTransaction();

            // ── Utilisateurs ──────────────────────────────────────────────────────
            User admin   = user("Admin",   "Principal", "admin@admin.fr",        "admin",    Role.ADMIN,     "1980-01-01");
            User alice   = user("Alice",   "Martin",    "alice@miage.fr",         "alice123", Role.ELEVEFI,   "1999-05-12");
            User bob     = user("Bob",     "Dupont",    "bob@miage.fr",            "bob123",   Role.ELEVEFI,   "2000-03-08");
            User student = user("Test",    "Etudiant",  "student@student.fr",      "student",  Role.ELEVEFI,   "2001-01-01");
            User scol    = user("Test",    "Scolarite", "scolarite@scolarite.fr",  "scolarite",Role.SCOLARITE,  "1985-06-15");
            User prof    = user("Jean",    "Dupuis",    "prof@miage.fr",            "prof",     Role.ENSEIGNANT, "1975-03-22");

            for (User u : new User[]{admin, alice, bob, student, scol, prof}) s.save(u);

            // ── Classe & groupe ───────────────────────────────────────────────────
            Classe c1 = new Classe("M2 MIAGE");
            c1.getEleves().add(alice);
            c1.getEleves().add(bob);
            c1.getEleves().add(student);
            s.save(c1);

            Groupe g1 = new Groupe("Groupe A", c1);
            g1.getEleves().add(alice);
            g1.getEleves().add(student);
            Groupe g2 = new Groupe("Groupe B", c1);
            g2.getEleves().add(bob);
            s.save(g1); s.save(g2);
            
            Cours c_maths = new Cours();
            c_maths.setNomCours("Mathématiques");
            s.save(c_maths);
            
            Cours c_sql = new Cours();
            c_sql.setNomCours("SQL");
            s.save(c_sql);
            
            byte[] pdf = "%PDF-1.4 fake".getBytes();

            // ── 5 séances de 3h réparties sur 3 semaines ─────────────────────────
            //
            //  Semaine 1  (12-14 mai)  —  appel fait, présences enregistrées
            //  Semaine 2  (19-21 mai)  —  S3 appel fait / S4 appel pas encore fait
            //  Semaine 3  (26 mai)     —  S5 à venir, aucun appel

            // S1 — Lun 12/05, 9h-12h
            Seance s1 = seance(c_maths, prof, 2026,5,12, 9,0,12,0, true);
            s1.getClasses().add(c1); s.save(s1);

            // S2 — Mer 14/05, 14h-17h
            Seance s2 = seance(c_maths, prof, 2026,5,14,14,0,17,0, true);
            s2.getClasses().add(c1); s2.getGroupes().add(g1); s.save(s2);

            // S3 — Lun 19/05, 9h-12h
            Seance s3 = seance(c_sql, prof, 2026,5,19, 9,0,12,0, true);
            s3.getClasses().add(c1); s.save(s3);

            // S4 — Mer 21/05, 14h-17h  (appel à prendre)
            Seance s4 = seance(c_sql, prof, 2026,5,21,14,0,17,0, false);
            s4.getClasses().add(c1); s4.getGroupes().add(g1); s.save(s4);

            // S5 — Lun 26/05, 9h-12h  (à venir)
            Seance s5 = seance(c_sql, prof, 2026,5,26, 9,0,12,0, false);
            s5.getClasses().add(c1); s.save(s5);

            // ── Présences S1 (Algo 12/05) ─────────────────────────────────────────
            // student : ABSENT sans justificatif → peut en déposer un
            s.save(new Presence(alice,   s1, StatutPresence.PRESENT,   null, null));
            s.save(new Presence(bob,     s1, StatutPresence.PRESENT,   null, null));
            s.save(new Presence(student, s1, StatutPresence.ABSENT,    "Non signalé", null));

            // ── Présences S2 (Architecture 14/05) ────────────────────────────────
            // student : EN_RETARD, justificatif REFUSÉ → peut renvoyer
            Justificatif jS2 = new Justificatif("justif_archi_14mai.pdf", pdf,
                    LocalDateTime.of(2026,5,15,10,0), student);
            jS2.setValidation(StatutValidation.REFUSE);
            jS2.setCommentaire("Document illisible, veuillez renvoyer un scan lisible");
            s.save(jS2);
            s.save(new Presence(alice,   s2, StatutPresence.PRESENT,   null, null));
            s.save(new Presence(student, s2, StatutPresence.EN_RETARD, "Arrivé 30 min après", jS2));

            // ── Présences S3 (Maths 19/05) ───────────────────────────────────────
            // student : ABSENT, justificatif EN_COURS → en attente de validation
            Justificatif jS3 = new Justificatif("certificat_19mai.pdf", pdf,
                    LocalDateTime.of(2026,5,19,20,0), student);
            s.save(jS3);
            s.save(new Presence(alice,   s3, StatutPresence.PRESENT,   null, null));
            s.save(new Presence(bob,     s3, StatutPresence.EN_RETARD, "Retard RER", null));
            s.save(new Presence(student, s3, StatutPresence.ABSENT,    null, jS3));

            // ── Déclaration scolarité pour student ────────────────────────────────
            // Couvre S4 (21/05 14h-17h) et S5 (26/05 9h-12h)
            // → lors de l'appel de ces séances, student apparaît pré-coché ABSENT
            Justificatif decl = new Justificatif(
                student,
                LocalDateTime.of(2026,5,21, 0, 0),
                LocalDateTime.of(2026,5,26,23,59),
                "Hospitalisation — certificat médical fourni à la scolarité",
                pdf, "hospitalisation_21_26mai.pdf"
            );
            decl.setValidation(StatutValidation.VALIDE);
            s.save(decl);            
            
            tx.commit();
            System.out.println("[DataSeeder] OK — 5 séances, 3 semaines, 5 utilisateurs.");
        } catch (Exception e) {
            System.err.println("[DataSeeder] Erreur : " + e.getMessage());
            e.printStackTrace();
        }
    }

    @Override
    public void contextDestroyed(ServletContextEvent sce) {}

    private static User user(String prenom, String nom, String mail, String mdp, Role role, String dob) {
        User u = new User(prenom, nom, mail, null, mdp, Date.valueOf(dob));
        u.setRole(role);
        return u;
    }

    private static Seance seance(Cours cours, User teacher,
                                  int y, int mo, int d, int hd, int md, int hf, int mf,
                                  boolean appelFait) {
        Seance s = new Seance();
        s.setCours(cours);
        s.setEnseignant(teacher);
        s.setHeureDebut(LocalDateTime.of(y, mo, d, hd, md));
        s.setHeureFin(LocalDateTime.of(y, mo, d, hf, mf));
        s.setAppelFait(appelFait);
        return s;
    }
}
