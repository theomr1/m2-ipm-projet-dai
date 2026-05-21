package miage;

import java.awt.Graphics2D;
import java.awt.image.BufferedImage;
import java.io.ByteArrayInputStream;
import java.io.ByteArrayOutputStream;
import java.io.File;
import java.io.FileInputStream;
import java.sql.Date;
import java.time.LocalDate;
import java.time.LocalDateTime;
import java.util.HashSet;
import java.util.Random;
import java.util.Set;

import javax.imageio.ImageIO;
import javax.servlet.ServletContextEvent;
import javax.servlet.ServletContextListener;
import javax.servlet.annotation.WebListener;

import org.hibernate.Session;
import org.hibernate.Transaction;

import miage.dao.HibernateUtil;
import miage.metier.Classe;
import miage.metier.Cours;
import miage.metier.Groupe;
import miage.metier.Presence;
import miage.metier.Role;
import miage.metier.Seance;
import miage.metier.StatutPresence;
import miage.metier.User;

/**
 * Données initiales — Université Toulouse Capitole
 * Génération d'un emploi du temps massif et réaliste pour Mai 2026.
 */
@WebListener
public class DataSeeder implements ServletContextListener {

    private static final Random RAND = new Random();
    // La "date d'aujourd'hui" fixée pour l'exercice : 20 Mai 2026 à 18h15
    private static final LocalDateTime NOW_SIMULATED = LocalDateTime.of(2026, 5, 20, 18, 15);

    @Override
    public void contextInitialized(ServletContextEvent sce) {
        
        // 1. Vérification de l'existence des données en base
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

            // ─────────────────────────────────────────────────────────────────────
            // STAFF (2) - Mapping exact au genre
            // ─────────────────────────────────────────────────────────────────────
            User admin  = u("Système",  "Admin",     "admin@ipm.univ-toulouse.fr",       Role.ADMIN,      "1980-01-01", "Ashton Blackwell.jpg", sce);
            User scol   = u("Service",  "Scolarité", "scolarite@ipm.univ-toulouse.fr",   Role.SCOLARITE,  "1985-06-15", "Amanda Lowery.jpg", sce);
            for (User usr : arr(admin, scol)) s.save(usr);

            // ─────────────────────────────────────────────────────────────────────
            // ENSEIGNANTS (5) - Mapping exact au genre
            // ─────────────────────────────────────────────────────────────────────
            User dupre   = u("Laurent",  "Dupré",    "laurent.dupre@univ-tlse1.fr",      Role.ENSEIGNANT, "1972-03-14", "Abraham Baker.jpg", sce);
            User barrere = u("Sophie",   "Barrère",  "sophie.barrere@univ-tlse1.fr",     Role.ENSEIGNANT, "1978-09-07", "Adriana O'Sullivan.jpg", sce);
            User berger  = u("Thomas",   "Berger",   "thomas.berger@univ-tlse1.fr",      Role.ENSEIGNANT, "1969-11-21", "Adem Lane.jpg", sce);
            User morel   = u("Isabelle", "Morel",    "isabelle.morel@univ-tlse1.fr",     Role.ENSEIGNANT, "1981-04-30", "Alesha Barry.jpg", sce);
            User garcia  = u("Rafael",   "Garcia",   "rafael.garcia@univ-tlse1.fr",      Role.ENSEIGNANT, "1975-07-18", "Adil Floyd.jpg", sce);
            for (User usr : arr(dupre, barrere, berger, morel, garcia)) s.save(usr);

            // ─────────────────────────────────────────────────────────────────────
            // COURS (8)
            // ─────────────────────────────────────────────────────────────────────
            Cours archSI  = cours("Architecture des Systèmes d'Information", s);
            Cours gpAgile = cours("Gestion de Projet Agile",                 s);
            Cours bddAdv  = cours("Bases de Données Avancées",               s);
            Cours ia      = cours("Intelligence Artificielle et Data",        s);
            Cours droitNum = cours("Droit du Numérique et RGPD",             s);
            Cours devops  = cours("DevOps et Cloud Computing",               s);
            Cours siEnt   = cours("Systèmes d'Information d'Entreprise",     s);
            Cours condChgt = cours("Conduite du Changement",                 s);

            // ─────────────────────────────────────────────────────────────────────
            // ÉTUDIANTS — M2 MIAGE IPM  (14 : 7 FI + 7 FA)
            // ─────────────────────────────────────────────────────────────────────
            User[] ipmFI = {
                u("Emma",      "Bernard",   "emma.bernard@etu.univ-tlse1.fr",      Role.ELEVEFI, "2001-05-12", "Aliah Lane.jpg", sce),
                u("Lucas",     "Martin",    "lucas.martin@etu.univ-tlse1.fr",      Role.ELEVEFI, "2001-03-08", "Alec Whitten.jpg", sce),
                u("Chloé",     "Rousseau",  "chloe.rousseau@etu.univ-tlse1.fr",    Role.ELEVEFI, "2000-11-25", "Alisa Hester.jpg", sce),
                u("Antoine",   "Lefebvre",  "antoine.lefebvre@etu.univ-tlse1.fr",  Role.ELEVEFI, "2001-07-03", "Ali Mahdi.jpg", sce),
                u("Manon",     "Petit",     "manon.petit@etu.univ-tlse1.fr",       Role.ELEVEFI, "2000-09-14", "Amelie Bennett.jpg", sce),
                u("Thomas",    "Moreau",    "thomas.moreau@etu.univ-tlse1.fr",     Role.ELEVEFI, "2001-01-19", "Ammar Foley.jpg", sce),
                u("Julie",     "Garnier",   "julie.garnier@etu.univ-tlse1.fr",     Role.ELEVEFI, "2000-12-06", "Amelie Laurent.jpg", sce),
            };
            User[] ipmFA = {
                u("Karim",     "Benali",    "karim.benali@etu.univ-tlse1.fr",      Role.ELEVEFA, "2001-02-28", "Ashwin Santiago.jpg", sce),
                u("Sarah",     "Dupont",    "sarah.dupont@etu.univ-tlse1.fr",      Role.ELEVEFA, "2000-08-17", "Anaiah Whitten.jpg", sce),
                u("Alexandre", "Girard",    "alexandre.girard@etu.univ-tlse1.fr",  Role.ELEVEFA, "2001-04-22", "Aston Hood.jpg", sce),
                u("Nadia",     "Hamid",     "nadia.hamid@etu.univ-tlse1.fr",       Role.ELEVEFA, "2000-06-09", "Angelica Wallace.jpg", sce),
                u("Pierre",    "Fontaine",  "pierre.fontaine@etu.univ-tlse1.fr",   Role.ELEVEFA, "2001-10-31", "Bailey Richards.jpg", sce),
                u("Camille",   "Dubois",    "camille.dubois@etu.univ-tlse1.fr",    Role.ELEVEFA, "2000-03-15", "Anita Cruz.jpg", sce),
                u("Charlotte", "Maret",     "charlotte.maret@etu.univ-tlse1.fr",   Role.ELEVEFA, "2001-08-04", "Ava Bentley.jpg", sce),
            };
            for (User usr : ipmFI) s.save(usr);
            for (User usr : ipmFA) s.save(usr);

            // ─────────────────────────────────────────────────────────────────────
            // ÉTUDIANTS — M2 MIAGE IDA  (13 : 7 FI + 6 FA)
            // ─────────────────────────────────────────────────────────────────────
            User[] idaFI = {
                u("Hugo",      "Simon",     "hugo.simon@etu.univ-tlse1.fr",        Role.ELEVEFI, "2001-06-20", "Benedict Doherty.jpg", sce),
                u("Léa",       "Blanc",     "lea.blanc@etu.univ-tlse1.fr",         Role.ELEVEFI, "2000-04-11", "Ava Wright.jpg", sce),
                u("Nathan",    "Roux",      "nathan.roux@etu.univ-tlse1.fr",       Role.ELEVEFI, "2001-09-02", "Blake Riley.jpg", sce),
                u("Marie",     "Chevalier", "marie.chevalier@etu.univ-tlse1.fr",   Role.ELEVEFI, "2000-07-27", "Ayah Wilkinson.jpg", sce),
                u("Romain",    "Dupuis",    "romain.dupuis@etu.univ-tlse1.fr",     Role.ELEVEFI, "2001-11-08", "Byron Robertson.jpg", sce),
                u("Inès",      "Perrin",    "ines.perrin@etu.univ-tlse1.fr",       Role.ELEVEFI, "2000-02-14", "Aysha Becker.jpg", sce),
                u("Baptiste",  "Leclerc",   "baptiste.leclerc@etu.univ-tlse1.fr",  Role.ELEVEFI, "2001-05-30", "Cameron Yang.jpg", sce),
            };
            User[] idaFA = {
                u("Yasmine",   "Amaury",    "yasmine.amaury@etu.univ-tlse1.fr",    Role.ELEVEFA, "2001-01-07", "Bec Ferguson.jpg", sce),
                u("Paul",      "Lambert",   "paul.lambert@etu.univ-tlse1.fr",      Role.ELEVEFA, "2000-10-23", "Clifford Jennings.jpg", sce),
                u("Océane",    "Morin",     "oceane.morin@etu.univ-tlse1.fr",      Role.ELEVEFA, "2001-03-16", "Belle Woods.jpg", sce),
                u("Mehdi",     "Zidane",    "mehdi.zidane@etu.univ-tlse1.fr",      Role.ELEVEFA, "2000-12-05", "Cohen Lozano.jpg", sce),
                u("Laura",     "Renard",    "laura.renard@etu.univ-tlse1.fr",      Role.ELEVEFA, "2001-07-19", "Brianna Ware.jpg", sce),
                u("Julien",    "Faure",     "julien.faure@etu.univ-tlse1.fr",      Role.ELEVEFA, "2000-05-01", "Danyal Lester.jpg", sce),
            };
            for (User usr : idaFI) s.save(usr);
            for (User usr : idaFA) s.save(usr);

            // ─────────────────────────────────────────────────────────────────────
            // ÉTUDIANTS — M2 MIAGE 2IS  (13 : 6 FI + 7 FA)
            // ─────────────────────────────────────────────────────────────────────
            User[] iisFI = {
                u("Alexis",    "Hernandez", "alexis.hernandez@etu.univ-tlse1.fr",  Role.ELEVEFI, "2001-08-13", "Dillan Nguyen.jpg", sce),
                u("Lucie",     "Mercier",   "lucie.mercier@etu.univ-tlse1.fr",     Role.ELEVEFI, "2000-11-29", "Caitlyn King.jpg", sce),
                u("Quentin",   "Baron",     "quentin.baron@etu.univ-tlse1.fr",     Role.ELEVEFI, "2001-04-05", "Drew Cano.jpg", sce),
                u("Aurélie",   "Pons",      "aurelie.pons@etu.univ-tlse1.fr",      Role.ELEVEFI, "2000-09-18", "Candice Wu.jpg", sce),
                u("Victor",    "Dumont",    "victor.dumont@etu.univ-tlse1.fr",     Role.ELEVEFI, "2001-02-07", "Eduard Franz.jpg", sce),
                u("Sofia",     "Rezki",     "sofia.rezki@etu.univ-tlse1.fr",       Role.ELEVEFI, "2000-06-24", "Elsie Roy.jpg", sce),
            };
            User[] iisFA = {
                u("Nicolas",   "Caron",     "nicolas.caron@etu.univ-tlse1.fr",     Role.ELEVEFA, "2001-10-11", "Andi Lane.jpg", sce),
                u("Marine",    "Vidal",     "marine.vidal@etu.univ-tlse1.fr",      Role.ELEVEFA, "2000-08-26", "Demi Wilkinson.jpg", sce),
                u("Clément",   "Guerin",    "clement.guerin@etu.univ-tlse1.fr",    Role.ELEVEFA, "2001-01-15", "Billie Wright.jpg", sce),
                u("Mathilde",  "Léger",     "mathilde.leger@etu.univ-tlse1.fr",    Role.ELEVEFA, "2000-04-03", "Elena Owens.jpg", sce),
                u("Adrien",    "Roy",       "adrien.roy@etu.univ-tlse1.fr",        Role.ELEVEFA, "2001-06-28", "Courtney Turner.jpg", sce),
                u("Elisa",     "Aumont",    "elisa.aumont@etu.univ-tlse1.fr",      Role.ELEVEFA, "2000-03-07", "Elisa Nishikawa.jpg", sce),
                u("Florian",   "Boucher",   "florian.boucher@etu.univ-tlse1.fr",   Role.ELEVEFA, "2001-09-22", "Erica Wyatt.jpg", sce),
            };
            for (User usr : iisFI) s.save(usr);
            for (User usr : iisFA) s.save(usr);

            // ─────────────────────────────────────────────────────────────────────
            // CLASSES
            // ─────────────────────────────────────────────────────────────────────
            Classe classIPM = new Classe("M2 MIAGE IPM");
            for (User e : ipmFI) classIPM.getEleves().add(e);
            for (User e : ipmFA) classIPM.getEleves().add(e);
            s.save(classIPM);

            Classe classIDA = new Classe("M2 MIAGE IDA");
            for (User e : idaFI) classIDA.getEleves().add(e);
            for (User e : idaFA) classIDA.getEleves().add(e);
            s.save(classIDA);

            Classe classIIS = new Classe("M2 MIAGE 2IS");
            for (User e : iisFI) classIIS.getEleves().add(e);
            for (User e : iisFA) classIIS.getEleves().add(e);
            s.save(classIIS);

            // ─────────────────────────────────────────────────────────────────────
            // GROUPES (TD)
            // ─────────────────────────────────────────────────────────────────────
            Groupe ipmTD1 = grp("TD A — IPM", classIPM, ipmFI[0],ipmFI[1],ipmFI[2],ipmFI[3],ipmFA[0],ipmFA[1],ipmFA[2]);
            Groupe ipmTD2 = grp("TD B — IPM", classIPM, ipmFI[4],ipmFI[5],ipmFI[6],ipmFA[3],ipmFA[4],ipmFA[5],ipmFA[6]);
            s.save(ipmTD1); s.save(ipmTD2);

            Groupe idaTD1 = grp("TD A — IDA", classIDA, idaFI[0],idaFI[1],idaFI[2],idaFI[3],idaFA[0],idaFA[1],idaFA[2]);
            Groupe idaTD2 = grp("TD B — IDA", classIDA, idaFI[4],idaFI[5],idaFI[6],idaFA[3],idaFA[4],idaFA[5]);
            s.save(idaTD1); s.save(idaTD2);

            Groupe iisTD1 = grp("TD A — 2IS", classIIS, iisFI[0],iisFI[1],iisFI[2],iisFA[0],iisFA[1],iisFA[2],iisFA[3]);
            Groupe iisTD2 = grp("TD B — 2IS", classIIS, iisFI[3],iisFI[4],iisFI[5],iisFA[4],iisFA[5],iisFA[6]);
            s.save(iisTD1); s.save(iisTD2);

            // ─────────────────────────────────────────────────────────────────────
            // GÉNÉRATION DYNAMIQUE ET MASSIVE DU CALENDRIER (9 Semaines)
            // Du lundi 6 Avril 2026 au vendredi 5 Juin 2026
            // ─────────────────────────────────────────────────────────────────────
            genererEmploiDuTemps(
                s, archSI, gpAgile, bddAdv, ia, droitNum, devops, siEnt, condChgt,
                dupre, barrere, berger, morel, garcia,
                classIPM, classIDA, classIIS,
                ipmTD1, ipmTD2, idaTD1, idaTD2, iisTD1, iisTD2
            );

            tx.commit();
            System.out.println("[DataSeeder] OK — UT Capitole MIAGE : Base de données richement provisionnée avec des superpositions temporelles.");
        } catch (Exception e) {
            System.err.println("[DataSeeder] Erreur : " + e.getMessage());
        }
    }

    @Override
    public void contextDestroyed(ServletContextEvent sce) {}

    // ── helpers pour l'emploi du temps ────────────────────────────────────────

    private void genererEmploiDuTemps(Session s, Cours archSI, Cours gpAgile, Cours bddAdv, Cours ia,
                                      Cours droitNum, Cours devops, Cours siEnt, Cours condChgt,
                                      User dupre, User barrere, User berger, User morel, User garcia,
                                      Classe classIPM, Classe classIDA, Classe classIIS,
                                      Groupe ipmTD1, Groupe ipmTD2, Groupe idaTD1, Groupe idaTD2,
                                      Groupe iisTD1, Groupe iisTD2) {

        LocalDate startDate = LocalDate.of(2026, 4, 6);

        for (int w = 0; w < 9; w++) {
            LocalDate mon = startDate.plusWeeks(w);

            if (!mon.equals(LocalDate.of(2026, 4, 13))) {
                addAmphiIf(s, archSI, dupre, mon, 9, 0, 12, 0, classIPM, classIDA, classIIS);
                addAmphiIf(s, siEnt, berger, mon, 14, 0, 17, 0, classIPM);
                addAmphiIf(s, bddAdv, barrere, mon, 14, 0, 17, 0, classIDA);
                addAmphiIf(s, devops, garcia, mon, 14, 0, 17, 0, classIIS);
            }

            LocalDate tue = mon.plusDays(1);
            addAmphiIf(s, condChgt, morel, tue, 9, 0, 12, 0, classIPM);
            addAmphiIf(s, ia, barrere, tue, 9, 0, 12, 0, classIDA);
            addTDIf(s, archSI, dupre, tue, 8, 30, 10, 0, iisTD1);
            addTDIf(s, archSI, dupre, tue, 10, 30, 12, 0, iisTD2);
            addAmphiIf(s, gpAgile, berger, tue, 14, 0, 17, 0, classIPM, classIDA, classIIS);

            LocalDate wed = mon.plusDays(2);
            addAmphiIf(s, droitNum, morel, wed, 9, 0, 12, 0, classIPM, classIDA, classIIS);
            addTDIf(s, gpAgile, berger, wed, 13, 30, 15, 0, ipmTD1);
            addTDIf(s, gpAgile, berger, wed, 15, 30, 17, 0, ipmTD2);
            addTDIf(s, bddAdv, barrere, wed, 13, 30, 15, 0, idaTD1);
            addTDIf(s, bddAdv, barrere, wed, 15, 30, 17, 0, idaTD2);
            addTDIf(s, devops, garcia, wed, 13, 30, 15, 0, iisTD1);
            addTDIf(s, devops, garcia, wed, 15, 30, 17, 0, iisTD2);

            LocalDate thu = mon.plusDays(3);
            if (!thu.equals(LocalDate.of(2026, 5, 14))) {
                addTDIf(s, siEnt, berger, thu, 9, 0, 10, 30, ipmTD1);
                addTDIf(s, siEnt, berger, thu, 10, 30, 12, 0, ipmTD2);
                addTDIf(s, ia, barrere, thu, 9, 0, 10, 30, idaTD1);
                addTDIf(s, ia, barrere, thu, 10, 30, 12, 0, idaTD2);
                addAmphiIf(s, devops, garcia, thu, 14, 0, 17, 0, classIIS);
            }

            LocalDate fri = mon.plusDays(4);
            if (!fri.equals(LocalDate.of(2026, 5, 1)) && !fri.equals(LocalDate.of(2026, 5, 8))) {
                addTDIf(s, archSI, dupre, fri, 8, 30, 10, 0, ipmTD1);
                addTDIf(s, archSI, dupre, fri, 10, 30, 12, 0, ipmTD2);
                addTDIf(s, droitNum, morel, fri, 8, 30, 10, 0, idaTD1);
                addTDIf(s, droitNum, morel, fri, 10, 30, 12, 0, idaTD2);
            }
        }
    }

    private void addAmphiIf(Session s, Cours c, User prof, LocalDate date, int h1, int m1, int h2, int m2, Classe... classes) {
        LocalDateTime start = date.atTime(h1, m1);
        LocalDateTime end = date.atTime(h2, m2);

        boolean isPassed = end.isBefore(NOW_SIMULATED) || end.isEqual(NOW_SIMULATED);
        boolean appelFait = isPassed;

        if (isPassed && RAND.nextInt(100) < 5) {
            appelFait = false;
        }
        if (date.isEqual(LocalDate.of(2026, 5, 20)) && h1 >= 13) {
            appelFait = false;
        }

        Seance se = seance(c, prof, start.getYear(), start.getMonthValue(), start.getDayOfMonth(), h1, m1, h2, m2, appelFait);
        for (Classe cl : classes) se.getClasses().add(cl);
        s.save(se);

        if (appelFait) genererAppel(s, se);
    }

    private void addTDIf(Session s, Cours c, User prof, LocalDate date, int h1, int m1, int h2, int m2, Groupe... groupes) {
        LocalDateTime start = date.atTime(h1, m1);
        LocalDateTime end = date.atTime(h2, m2);

        boolean isPassed = end.isBefore(NOW_SIMULATED) || end.isEqual(NOW_SIMULATED);
        boolean appelFait = isPassed;

        if (isPassed && RAND.nextInt(100) < 5) {
            appelFait = false;
        }
        if (date.isEqual(LocalDate.of(2026, 5, 20)) && h1 >= 13) {
            appelFait = false;
        }

        Seance se = seance(c, prof, start.getYear(), start.getMonthValue(), start.getDayOfMonth(), h1, m1, h2, m2, appelFait);
        for (Groupe g : groupes) {
            se.getGroupes().add(g);
            se.getClasses().add(g.getClasse());
        }
        s.save(se);

        if (appelFait) genererAppel(s, se);
    }

    private static byte[] loadImage(String filename, ServletContextEvent sce) {
        try {
            String assetsPath = sce.getServletContext().getRealPath("/assets");
            File f = assetsPath != null ? new File(assetsPath, filename) : new File("src/main/webapp/assets", filename);

            if (f.exists()) {
                try (FileInputStream fis = new FileInputStream(f);
                     ByteArrayOutputStream baos = new ByteArrayOutputStream()) {
                    byte[] buf = new byte[8192];
                    int len;
                    while ((len = fis.read(buf)) != -1) baos.write(buf, 0, len);
                    return compressImage(baos.toByteArray());
                }
            } else {
                System.err.println("[DataSeeder] Image non trouvée : " + f.getAbsolutePath());
            }
        } catch (Exception e) {
            System.err.println("[DataSeeder] Erreur chargement image " + filename + " : " + e.getMessage());
        }
        return null;
    }

    private static User u(String prenom, String nom, String mail, Role role, String dob, String imgName, ServletContextEvent sce) {
        String pwd = mail.substring(0, mail.indexOf('@'));
        byte[] photo = loadImage(imgName, sce);
        User usr = new User(prenom, nom, mail, photo, pwd, Date.valueOf(dob));
        usr.setRole(role);
        return usr;
    }

    private static Cours cours(String nom, Session s) {
        Cours c = new Cours();
        c.setNomCours(nom);
        s.save(c);
        return c;
    }

    private static Groupe grp(String nom, Classe classe, User... eleves) {
        Groupe g = new Groupe(nom, classe);
        for (User e : eleves) g.getEleves().add(e);
        return g;
    }

    private static Seance seance(Cours cours, User teacher, int y, int mo, int d, int hd, int md, int hf, int mf, boolean appelFait) {
        Seance s = new Seance();
        s.setCours(cours);
        s.setEnseignant(teacher);
        s.setHeureDebut(LocalDateTime.of(y, mo, d, hd, md));
        s.setHeureFin(LocalDateTime.of(y, mo, d, hf, mf));
        s.setAppelFait(appelFait);
        return s;
    }

    /**
     * Génère automatiquement des présences réalistes pour les étudiants de la séance donnée.
     */
    private static void genererAppel(Session s, Seance seance) {
        Set<User> etudiants = new HashSet<>();
        if (!seance.getGroupes().isEmpty()) {
            for (Groupe g : seance.getGroupes()) etudiants.addAll(g.getEleves());
        } else {
            for (Classe c : seance.getClasses()) etudiants.addAll(c.getEleves());
        }
        
        for (User e : etudiants) {
            int roll = RAND.nextInt(100);
            StatutPresence st = StatutPresence.PRESENT;
            String annot = null;
            
            if (roll < 6) { // 6% d'absents
                st = StatutPresence.ABSENT;
                annot = (roll % 2 == 0) ? "Absence non signalée" : null;
            } else if (roll < 12) { // 6% de retards
                st = StatutPresence.EN_RETARD;
                annot = (roll % 3 == 0) ? "Problème de métro" : null;
            }
            s.save(new Presence(e, seance, st, annot, null));
        }
    }

    @SafeVarargs
    private static <T> T[] arr(T... items) { return items; }
    
    /**
     * Compression d'image (150x150)
     */
    private static byte[] compressImage(byte[] imageData) {
        try {
            BufferedImage img = ImageIO.read(new ByteArrayInputStream(imageData));
            if (img == null) return imageData;

            int w = img.getWidth(), h = img.getHeight();
            int side = Math.min(w, h);
            int x0 = (w - side) / 2, y0 = (h - side) / 2;
            BufferedImage cropped = img.getSubimage(x0, y0, side, side);

            BufferedImage resized = new BufferedImage(150, 150, BufferedImage.TYPE_INT_RGB);
            Graphics2D g2d = resized.createGraphics();
            g2d.setRenderingHint(java.awt.RenderingHints.KEY_INTERPOLATION, java.awt.RenderingHints.VALUE_INTERPOLATION_BICUBIC);
            g2d.drawImage(cropped, 0, 0, 150, 150, null);
            g2d.dispose();
            
            ByteArrayOutputStream output = new ByteArrayOutputStream();
            javax.imageio.ImageWriter writer = javax.imageio.ImageIO.getImageWritersByFormatName("jpg").next();
            javax.imageio.ImageWriteParam writeParam = writer.getDefaultWriteParam();
            writeParam.setCompressionMode(javax.imageio.ImageWriteParam.MODE_EXPLICIT);
            writeParam.setCompressionQuality(0.90f);
            
            writer.setOutput(javax.imageio.ImageIO.createImageOutputStream(output));
            writer.write(null, new javax.imageio.IIOImage(resized, null, null), writeParam);
            writer.dispose();
            
            return output.toByteArray();
        } catch (Exception e) {
            return imageData;
        }
    }
}