package miage;

import java.sql.Date;
import java.time.LocalDateTime;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.List;

import javax.servlet.ServletContextEvent;
import javax.servlet.ServletContextListener;
import javax.servlet.annotation.WebListener;

import org.hibernate.Session;
import org.hibernate.Transaction;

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
            User admin = user("Admin", "Principal", "admin@admin.fr", "admin", Role.ADMIN, "1980-01-01");
            User alice = user("Alice", "Martin", "alice@miage.fr", "alice123", Role.ELEVEFI, "1999-05-12");
            User bob = user("Bob", "Dupont", "bob@miage.fr", "bob123", Role.ELEVEFI, "2000-03-08");
            User student = user("Test", "Etudiant", "student@student.fr", "student", Role.ELEVEFI, "2001-01-01");
            User scol = user("Test", "Scolarite", "scolarite@scolarite.fr", "scolarite", Role.SCOLARITE, "1985-06-15");
            User prof = user("Jean", "Dupuis", "prof@miage.fr", "prof", Role.ENSEIGNANT, "1975-03-22");
            User clara = user("Clara", "Bernard", "clara@miage.fr", "clara123", Role.ELEVEFI, "2000-02-14");
            User david = user("David", "Leroy", "david@miage.fr", "david123", Role.ELEVEFA, "1998-11-03");
            User emma = user("Emma", "Petit", "emma@miage.fr", "emma123", Role.ELEVEFI, "2000-07-21");
            User farid = user("Farid", "Ait", "farid@miage.fr", "farid123", Role.ELEVEFA, "1999-09-30");
            User giulia = user("Giulia", "Rossi", "giulia@miage.fr", "giulia123", Role.ELEVEFI, "2001-04-18");
            User hugo = user("Hugo", "Moreau", "hugo@miage.fr", "hugo123", Role.ELEVEFA, "1998-12-09");
            User ines = user("Ines", "Faure", "ines@miage.fr", "ines123", Role.ELEVEFI, "2000-10-27");
            User leila = user("Leila", "Khalil", "leila@miage.fr", "leila123", Role.ELEVEFA, "1999-06-05");
            User mariam = user("Mariam", "Benali", "mariam@miage.fr", "mariam123", Role.ELEVEFI, "2001-01-19");

            List<User> students = Arrays.asList(
                alice, bob, student, clara, david, emma, farid, giulia, hugo, ines, leila, mariam
            );
            List<User> allUsers = new ArrayList<>();
            allUsers.add(admin);
            allUsers.add(scol);
            allUsers.add(prof);
            allUsers.addAll(students);
            for (User u : allUsers) {
                s.save(u);
            }

            // ── Classe & groupe ───────────────────────────────────────────────────
            Classe c1 = new Classe("M2 MIAGE");
            c1.getEleves().addAll(students);
            s.save(c1);

            Groupe g1 = new Groupe("Groupe A", c1);
            g1.getEleves().add(alice);
            g1.getEleves().add(clara);
            g1.getEleves().add(emma);
            g1.getEleves().add(hugo);
            Groupe g2 = new Groupe("Groupe B", c1);
            g2.getEleves().add(bob);
            g2.getEleves().add(david);
            g2.getEleves().add(farid);
            g2.getEleves().add(ines);
            Groupe g3 = new Groupe("Groupe C", c1);
            g3.getEleves().add(student);
            g3.getEleves().add(giulia);
            g3.getEleves().add(leila);
            g3.getEleves().add(mariam);
            s.save(g1);
            s.save(g2);
            s.save(g3);
            
            Cours c_maths = course("Mathématiques");
            Cours c_sql = course("SQL");
            Cours c_java = course("Java");
            Cours c_web = course("Développement Web");
            Cours c_reseaux = course("Réseaux");
            Cours c_uml = course("UML");
            for (Cours cours : Arrays.asList(c_maths, c_sql, c_java, c_web, c_reseaux, c_uml)) {
                s.save(cours);
            }
            
            byte[] pdf = "%PDF-1.4 fake".getBytes();

            // ── Séances et présences de test ─────────────────────────────────────
            Seance s1 = seance(c_maths, prof, 2026, 4, 28, 9, 0, 12, 0, true);
            s1.getClasses().add(c1);
            s1.getGroupes().add(g1);
            s.save(s1);

            Seance s2 = seance(c_sql, prof, 2026, 5, 2, 14, 0, 17, 0, true);
            s2.getClasses().add(c1);
            s2.getGroupes().add(g2);
            s.save(s2);

            Seance s3 = seance(c_java, prof, 2026, 5, 5, 9, 0, 12, 0, true);
            s3.getClasses().add(c1);
            s3.getGroupes().add(g3);
            s.save(s3);

            Seance s4 = seance(c_web, prof, 2026, 5, 7, 14, 0, 17, 0, true);
            s4.getClasses().add(c1);
            s.save(s4);

            Seance s5 = seance(c_reseaux, prof, 2026, 5, 12, 9, 0, 12, 0, true);
            s5.getClasses().add(c1);
            s.save(s5);

            Seance s6 = seance(c_uml, prof, 2026, 5, 14, 14, 0, 17, 0, true);
            s6.getClasses().add(c1);
            s6.getGroupes().add(g1);
            s.save(s6);

            Seance s7 = seance(c_maths, prof, 2026, 5, 19, 9, 0, 12, 0, true);
            s7.getClasses().add(c1);
            s.save(s7);

            Seance s8 = seance(c_sql, prof, 2026, 5, 21, 14, 0, 17, 0, true);
            s8.getClasses().add(c1);
            s8.getGroupes().add(g2);
            s.save(s8);

            Seance s9 = seance(c_java, prof, 2026, 5, 26, 9, 0, 12, 0, true);
            s9.getClasses().add(c1);
            s.save(s9);

            Seance s10 = seance(c_web, prof, 2026, 6, 2, 14, 0, 17, 0, true);
            s10.getClasses().add(c1);
            s10.getGroupes().add(g3);
            s.save(s10);

            Seance s11 = seance(c_reseaux, prof, 2026, 6, 4, 9, 0, 12, 0, true);
            s11.getClasses().add(c1);
            s.save(s11);

            Seance s12 = seance(c_uml, prof, 2026, 6, 9, 14, 0, 17, 0, true);
            s12.getClasses().add(c1);
            s.save(s12);

            Seance s13 = seance(c_maths, prof, 2026, 6, 12, 9, 0, 12, 0, true);
            s13.getClasses().add(c1);
            s.save(s13);

            Seance s14 = seance(c_maths, prof, 2026, 6, 16, 9, 0, 12, 0, true);
            s14.getClasses().add(c1);
            s.save(s14);

            Seance s15 = seance(c_maths, prof, 2026, 6, 19, 14, 0, 17, 0, true);
            s15.getClasses().add(c1);
            s.save(s15);

            Seance s16 = seance(c_maths, prof, 2026, 6, 23, 9, 0, 12, 0, true);
            s16.getClasses().add(c1);
            s.save(s16);

            Seance s17 = seance(c_sql, prof, 2026, 5, 9, 14, 0, 17, 0, true);
            s17.getClasses().add(c1);
            s17.getGroupes().add(g2);
            s.save(s17);

            Seance s18 = seance(c_sql, prof, 2026, 5, 23, 9, 0, 12, 0, true);
            s18.getClasses().add(c1);
            s18.getGroupes().add(g2);
            s.save(s18);

            Seance s19 = seance(c_sql, prof, 2026, 6, 6, 14, 0, 17, 0, true);
            s19.getClasses().add(c1);
            s19.getGroupes().add(g2);
            s.save(s19);

            List<Seance> seances = Arrays.asList(s1, s2, s3, s4, s5, s6, s7, s8, s9, s10, s11, s12, s13, s14, s15, s16, s17, s18, s19);

            for (int seanceIndex = 0; seanceIndex < seances.size(); seanceIndex++) {
                Seance seance = seances.get(seanceIndex);
                for (int studentIndex = 0; studentIndex < students.size(); studentIndex++) {
                    User etudiant = students.get(studentIndex);
                    int selector = (seanceIndex + studentIndex) % 6;
                    StatutPresence statut;
                    String annotation;
                    Justificatif justificatif = null;

                    if (etudiant == student && seance.getCours() != null && "Mathématiques".equals(seance.getCours().getNomCours())) {
                        statut = StatutPresence.ABSENT;
                        annotation = "Absence répétée au cours de Mathématiques";
                        StatutValidation[] validationStates = {StatutValidation.VALIDE, StatutValidation.EN_COURS_DE_VALIDATION, StatutValidation.REFUSE};
                        StatutValidation valState = validationStates[seanceIndex % 3];
                        String msg = valState == StatutValidation.VALIDE ? "Certificat médical - Grippe (accepté)" : 
                                    (valState == StatutValidation.REFUSE ? "Scan illisible - Demande de renvoi" : "Certificat en cours de vérification auprès du médecin");
                        justificatif = justificatif(
                            "justif_maths_" + seanceIndex + ".pdf",
                            pdf,
                            LocalDateTime.of(2026, 5, Math.min(28, 10 + seanceIndex), 10, 0),
                            etudiant,
                            valState,
                            msg
                        );
                    } else if (etudiant == alice && seance.getCours() != null && "SQL".equals(seance.getCours().getNomCours())) {
                        statut = StatutPresence.ABSENT;
                        annotation = "Absence non justifiée en SQL";
                    } else {
                        switch (selector) {
                            case 0:
                                statut = StatutPresence.ABSENT;
                                annotation = "Absence non signalée";
                                StatutValidation[] val0 = {StatutValidation.VALIDE, StatutValidation.EN_COURS_DE_VALIDATION, StatutValidation.REFUSE};
                                StatutValidation st0 = val0[(seanceIndex + studentIndex) % 3];
                                String m0 = st0 == StatutValidation.VALIDE ? "Rendez-vous médical urgent (accepté)" : 
                                           (st0 == StatutValidation.REFUSE ? "Document non signé - Rejeté" : "Attestation en attente de signature du médecin");
                                justificatif = justificatif(
                                    "justif_absence_" + seanceIndex + "_" + studentIndex + ".pdf",
                                    pdf,
                                    LocalDateTime.of(2026, 5, Math.min(28, 10 + seanceIndex), 10, 0),
                                    etudiant,
                                    st0,
                                    m0
                                );
                                break;
                            case 1:
                                statut = StatutPresence.EN_RETARD;
                                annotation = "Retard de quelques minutes";
                                if ((seanceIndex + studentIndex) % 2 == 0) {
                                    StatutValidation[] val1 = {StatutValidation.REFUSE, StatutValidation.EN_COURS_DE_VALIDATION};
                                    String m1 = val1[(seanceIndex + studentIndex) % 2] == StatutValidation.REFUSE ? 
                                        "Justificatif de retard RER - Hors délai" : "Justificatif de bouchon routier en cours de vérification";
                                    justificatif = justificatif(
                                        "retard_justif_" + seanceIndex + "_" + studentIndex + ".pdf",
                                        pdf,
                                        LocalDateTime.of(2026, 5, Math.min(28, 12 + seanceIndex), 8, 45),
                                        etudiant,
                                        val1[(seanceIndex + studentIndex) % 2],
                                        m1
                                    );
                                }
                                break;
                            case 3:
                                statut = StatutPresence.ABSENT;
                                annotation = "Absence non signalée";
                                StatutValidation[] val3 = {StatutValidation.VALIDE, StatutValidation.EN_COURS_DE_VALIDATION};
                                String m3 = val3[(seanceIndex + studentIndex) % 2] == StatutValidation.VALIDE ? 
                                    "Certificat médical - Mal de dents (accepté)" : "Attestation d'hospitalisation en vérification";
                                justificatif = justificatif(
                                    "certificat_valide_" + seanceIndex + "_" + studentIndex + ".pdf",
                                    pdf,
                                    LocalDateTime.of(2026, 5, Math.min(28, 11 + seanceIndex), 9, 30),
                                    etudiant,
                                    val3[(seanceIndex + studentIndex) % 2],
                                    m3
                                );
                                break;
                            default:
                                statut = StatutPresence.PRESENT;
                                annotation = null;
                                break;
                        }
                    }

                    if (justificatif != null) {
                        s.save(justificatif);
                    }

                    s.save(new Presence(etudiant, seance, statut, annotation, justificatif));
                }
            }

            Justificatif decl = new Justificatif(
                student,
                LocalDateTime.of(2026, 5, 21, 0, 0),
                LocalDateTime.of(2026, 6, 9, 23, 59),
                "Hospitalisation - certificat medical fourni a la scolarite",
                pdf,
                "hospitalisation_21_09juin.pdf"
            );
            decl.setValidation(StatutValidation.VALIDE);
            s.save(decl);

            tx.commit();
            System.out.println("[DataSeeder] OK — donnees de test enrichies.");
        } catch (Exception e) {
            System.err.println("[DataSeeder] Erreur : " + e.getMessage());
        }
    }

    @Override
    public void contextDestroyed(ServletContextEvent sce) {}

    private static Cours course(String nomCours) {
        Cours cours = new Cours();
        cours.setNomCours(nomCours);
        return cours;
    }

    private static User user(String prenom, String nom, String mail, String mdp, Role role, String dob) {
        User u = new User(prenom, nom, mail, null, mdp, Date.valueOf(dob));
        u.setRole(role);
        return u;
    }

    private static Justificatif justificatif(String nomFichier, byte[] fichierPdf, LocalDateTime dateDepot,
            User etudiant, StatutValidation validation, String commentaire) {
        Justificatif justificatif = new Justificatif(nomFichier, fichierPdf, dateDepot, etudiant);
        justificatif.setValidation(validation);
        justificatif.setCommentaire(commentaire);
        return justificatif;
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
