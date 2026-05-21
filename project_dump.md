# Project Dump — `m2-ipm-projet-dai`

Total files: **80**

---

## Table of Contents

- [`pom.xml`](#pomxml)
- [`src/main/java/miage/controler/AppelController.java`](#srcmainjavamiagecontrolerappelcontrollerjava)
- [`src/main/java/miage/controler/AppelPrintController.java`](#srcmainjavamiagecontrolerappelprintcontrollerjava)
- [`src/main/java/miage/controler/CalendrierController.java`](#srcmainjavamiagecontrolercalendriercontrollerjava)
- [`src/main/java/miage/controler/ClasseController.java`](#srcmainjavamiagecontrolerclassecontrollerjava)
- [`src/main/java/miage/controler/ClasseDetailController.java`](#srcmainjavamiagecontrolerclassedetailcontrollerjava)
- [`src/main/java/miage/controler/ClasseElevesController.java`](#srcmainjavamiagecontrolerclasseelevescontrollerjava)
- [`src/main/java/miage/controler/CoursController.java`](#srcmainjavamiagecontrolercourscontrollerjava)
- [`src/main/java/miage/controler/EnseignantStatsController.java`](#srcmainjavamiagecontrolerenseignantstatscontrollerjava)
- [`src/main/java/miage/controler/ForgotPasswordController.java`](#srcmainjavamiagecontrolerforgotpasswordcontrollerjava)
- [`src/main/java/miage/controler/GestionEtudiantPonctuelController.java`](#srcmainjavamiagecontrolergestionetudiantponctuelcontrollerjava)
- [`src/main/java/miage/controler/GestionJustificatifsController.java`](#srcmainjavamiagecontrolergestionjustificatifscontrollerjava)
- [`src/main/java/miage/controler/GroupeController.java`](#srcmainjavamiagecontrolergroupecontrollerjava)
- [`src/main/java/miage/controler/GroupeElevesController.java`](#srcmainjavamiagecontrolergroupeelevescontrollerjava)
- [`src/main/java/miage/controler/HomeController.java`](#srcmainjavamiagecontrolerhomecontrollerjava)
- [`src/main/java/miage/controler/JustificatifController.java`](#srcmainjavamiagecontrolerjustificatifcontrollerjava)
- [`src/main/java/miage/controler/JustificatifPdfServlet.java`](#srcmainjavamiagecontrolerjustificatifpdfservletjava)
- [`src/main/java/miage/controler/ListingFormController.java`](#srcmainjavamiagecontrolerlistingformcontrollerjava)
- [`src/main/java/miage/controler/PdfListingController.java`](#srcmainjavamiagecontrolerpdflistingcontrollerjava)
- [`src/main/java/miage/controler/ResetPasswordController.java`](#srcmainjavamiagecontrolerresetpasswordcontrollerjava)
- [`src/main/java/miage/controler/SeanceController.java`](#srcmainjavamiagecontrolerseancecontrollerjava)
- [`src/main/java/miage/controler/UserConnectionController.java`](#srcmainjavamiagecontroleruserconnectioncontrollerjava)
- [`src/main/java/miage/controler/UserController.java`](#srcmainjavamiagecontrolerusercontrollerjava)
- [`src/main/java/miage/controler/UserDeconnectionController.java`](#srcmainjavamiagecontroleruserdeconnectioncontrollerjava)
- [`src/main/java/miage/controler/UserPhotoServlet.java`](#srcmainjavamiagecontroleruserphotoservletjava)
- [`src/main/java/miage/controler/UserProfileController.java`](#srcmainjavamiagecontroleruserprofilecontrollerjava)
- [`src/main/java/miage/controler/UserRegistrationController.java`](#srcmainjavamiagecontroleruserregistrationcontrollerjava)
- [`src/main/java/miage/dao/ClasseDao.java`](#srcmainjavamiagedaoclassedaojava)
- [`src/main/java/miage/dao/CoursDao.java`](#srcmainjavamiagedaocoursdaojava)
- [`src/main/java/miage/dao/GroupeDao.java`](#srcmainjavamiagedaogroupedaojava)
- [`src/main/java/miage/dao/HibernateUtil.java`](#srcmainjavamiagedaohibernateutiljava)
- [`src/main/java/miage/dao/JustificatifDao.java`](#srcmainjavamiagedaojustificatifdaojava)
- [`src/main/java/miage/dao/PresenceDao.java`](#srcmainjavamiagedaopresencedaojava)
- [`src/main/java/miage/dao/SeanceDao.java`](#srcmainjavamiagedaoseancedaojava)
- [`src/main/java/miage/dao/TokenDao.java`](#srcmainjavamiagedaotokendaojava)
- [`src/main/java/miage/dao/UserDao.java`](#srcmainjavamiagedaouserdaojava)
- [`src/main/java/miage/DataSeeder.java`](#srcmainjavamiagedataseederjava)
- [`src/main/java/miage/Main.java`](#srcmainjavamiagemainjava)
- [`src/main/java/miage/metier/Classe.java`](#srcmainjavamiagemetierclassejava)
- [`src/main/java/miage/metier/Cours.java`](#srcmainjavamiagemetiercoursjava)
- [`src/main/java/miage/metier/Groupe.java`](#srcmainjavamiagemetiergroupejava)
- [`src/main/java/miage/metier/Justificatif.java`](#srcmainjavamiagemetierjustificatifjava)
- [`src/main/java/miage/metier/PasswordResetToken.java`](#srcmainjavamiagemetierpasswordresettokenjava)
- [`src/main/java/miage/metier/Presence.java`](#srcmainjavamiagemetierpresencejava)
- [`src/main/java/miage/metier/Role.java`](#srcmainjavamiagemetierrolejava)
- [`src/main/java/miage/metier/Seance.java`](#srcmainjavamiagemetierseancejava)
- [`src/main/java/miage/metier/StatutPresence.java`](#srcmainjavamiagemetierstatutpresencejava)
- [`src/main/java/miage/metier/StatutValidation.java`](#srcmainjavamiagemetierstatutvalidationjava)
- [`src/main/java/miage/metier/User.java`](#srcmainjavamiagemetieruserjava)
- [`src/main/java/miage/service/EmailService.java`](#srcmainjavamiageserviceemailservicejava)
- [`src/main/java/miage/utils/Hash.java`](#srcmainjavamiageutilshashjava)
- [`src/main/resources/hibernate.cfg.xml`](#srcmainresourceshibernatecfgxml)
- [`src/main/webapp/WEB-INF/jsp/appel-print.jsp`](#srcmainwebappweb-infjspappel-printjsp)
- [`src/main/webapp/WEB-INF/jsp/appel.jsp`](#srcmainwebappweb-infjspappeljsp)
- [`src/main/webapp/WEB-INF/jsp/calendrier.jsp`](#srcmainwebappweb-infjspcalendrierjsp)
- [`src/main/webapp/WEB-INF/jsp/classeDetail.jsp`](#srcmainwebappweb-infjspclassedetailjsp)
- [`src/main/webapp/WEB-INF/jsp/classeEleves.jsp`](#srcmainwebappweb-infjspclasseelevesjsp)
- [`src/main/webapp/WEB-INF/jsp/classes.jsp`](#srcmainwebappweb-infjspclassesjsp)
- [`src/main/webapp/WEB-INF/jsp/connectionForm.jsp`](#srcmainwebappweb-infjspconnectionformjsp)
- [`src/main/webapp/WEB-INF/jsp/cours.jsp`](#srcmainwebappweb-infjspcoursjsp)
- [`src/main/webapp/WEB-INF/jsp/createUserForm.jsp`](#srcmainwebappweb-infjspcreateuserformjsp)
- [`src/main/webapp/WEB-INF/jsp/enseignantStats.jsp`](#srcmainwebappweb-infjspenseignantstatsjsp)
- [`src/main/webapp/WEB-INF/jsp/error.jsp`](#srcmainwebappweb-infjsperrorjsp)
- [`src/main/webapp/WEB-INF/jsp/forgot-password.jsp`](#srcmainwebappweb-infjspforgot-passwordjsp)
- [`src/main/webapp/WEB-INF/jsp/gestionJustificatifs.jsp`](#srcmainwebappweb-infjspgestionjustificatifsjsp)
- [`src/main/webapp/WEB-INF/jsp/groupeEleves.jsp`](#srcmainwebappweb-infjspgroupeelevesjsp)
- [`src/main/webapp/WEB-INF/jsp/groupes.jsp`](#srcmainwebappweb-infjspgroupesjsp)
- [`src/main/webapp/WEB-INF/jsp/index.jsp`](#srcmainwebappweb-infjspindexjsp)
- [`src/main/webapp/WEB-INF/jsp/justificatif.jsp`](#srcmainwebappweb-infjspjustificatifjsp)
- [`src/main/webapp/WEB-INF/jsp/new-password.jsp`](#srcmainwebappweb-infjspnew-passwordjsp)
- [`src/main/webapp/WEB-INF/jsp/partials/head.jsp`](#srcmainwebappweb-infjsppartialsheadjsp)
- [`src/main/webapp/WEB-INF/jsp/partials/navbar.jsp`](#srcmainwebappweb-infjsppartialsnavbarjsp)
- [`src/main/webapp/WEB-INF/jsp/partials/scripts.jsp`](#srcmainwebappweb-infjsppartialsscriptsjsp)
- [`src/main/webapp/WEB-INF/jsp/pdfForm.jsp`](#srcmainwebappweb-infjsppdfformjsp)
- [`src/main/webapp/WEB-INF/jsp/seances.jsp`](#srcmainwebappweb-infjspseancesjsp)
- [`src/main/webapp/WEB-INF/jsp/test.jsp`](#srcmainwebappweb-infjsptestjsp)
- [`src/main/webapp/WEB-INF/jsp/unauthorized.jsp`](#srcmainwebappweb-infjspunauthorizedjsp)
- [`src/main/webapp/WEB-INF/jsp/userProfile.jsp`](#srcmainwebappweb-infjspuserprofilejsp)
- [`src/main/webapp/WEB-INF/jsp/utilisateurs.jsp`](#srcmainwebappweb-infjsputilisateursjsp)
- [`src/main/webapp/WEB-INF/web.xml`](#srcmainwebappweb-infwebxml)

---

## `pom.xml`
<a id="pomxml"></a>

```xml
<?xml version="1.0" encoding="UTF-8"?>
<project xmlns="http://maven.apache.org/POM/4.0.0" xmlns:xsi="http://www.w3.org/2001/XMLSchema-instance"
         xsi:schemaLocation="http://maven.apache.org/POM/4.0.0 http://maven.apache.org/xsd/maven-4.0.0.xsd">
    <modelVersion>4.0.0</modelVersion>

    <groupId>miage</groupId>
    <artifactId>m2-ipm-projet-dai</artifactId>
    <version>0.0.1</version>
    <packaging>war</packaging>

    <name>m2-ipm-projet-dai</name>

    <properties>
        <project.build.sourceEncoding>UTF-8</project.build.sourceEncoding>
        <maven.compiler.source>1.8</maven.compiler.source>
        <maven.compiler.target>1.8</maven.compiler.target>
    </properties>

    <dependencies>
        <!-- Embedded Tomcat 9 (fournit Servlet + JSP API) -->
        <dependency>
            <groupId>org.apache.tomcat.embed</groupId>
            <artifactId>tomcat-embed-core</artifactId>
            <version>9.0.91</version>
        </dependency>
        <dependency>
            <groupId>org.apache.tomcat.embed</groupId>
            <artifactId>tomcat-embed-jasper</artifactId>
            <version>9.0.91</version>
        </dependency>

        <!-- JSTL -->
        <dependency>
            <groupId>javax.servlet</groupId>
            <artifactId>jstl</artifactId>
            <version>1.2</version>
        </dependency>

        <!-- MySQL Connector -->
        <dependency>
            <groupId>mysql</groupId>
            <artifactId>mysql-connector-java</artifactId>
            <version>8.0.28</version>
        </dependency>

        <!-- Hibernate -->
        <dependency>
            <groupId>org.hibernate</groupId>
            <artifactId>hibernate-core</artifactId>
            <version>5.6.4.Final</version>
            <exclusions>
                <exclusion>
                    <groupId>org.glassfish.jaxb</groupId>
                    <artifactId>jaxb-runtime</artifactId>
                </exclusion>
            </exclusions>
        </dependency>
        
        <!-- JAXB API -->
        <dependency>
            <groupId>javax.xml.bind</groupId>
            <artifactId>jaxb-api</artifactId>
            <version>2.3.1</version>
        </dependency>

        <!-- JAXB Runtime implementation -->
        <dependency>
            <groupId>org.glassfish.jaxb</groupId>
            <artifactId>jaxb-runtime</artifactId>
            <version>2.3.1</version>
        </dependency>
        
        <!-- API Jakarta Mail -->
        <dependency>
            <groupId>jakarta.mail</groupId>
            <artifactId>jakarta.mail-api</artifactId>
            <version>2.1.3</version> <!-- Vérifiez la dernière version sur Maven Central -->
        </dependency>
	    
        <!-- Implémentation (ex: Eclipse Angus Mail) -->
        <dependency>
            <groupId>org.eclipse.angus</groupId>
            <artifactId>jakarta.mail</artifactId>
            <version>2.0.3</version>
            <scope>runtime</scope>
        </dependency>
	    
        <!-- API Servlet pour Jakarta EE 9+ (Tomcat 10+, Jetty 11+, etc.) -->
        <dependency>
            <groupId>jakarta.servlet</groupId>
            <artifactId>jakarta.servlet-api</artifactId>
            <version>6.0.0</version>
            <scope>provided</scope>
        </dependency>
	    
        <dependency>
            <groupId>commons-validator</groupId>
            <artifactId>commons-validator</artifactId>
            <version>1.9.0</version>
        </dependency>

        <dependency>
            <groupId>com.itextpdf</groupId>
            <artifactId>itextpdf</artifactId>
            <version>5.5.13.3</version>
        </dependency>
    </dependencies>

    <build>
        <finalName>m2-ipm-projet-dai</finalName>
        <plugins>
            <plugin>
                <artifactId>maven-compiler-plugin</artifactId>
                <version>3.9.0</version>
                <configuration>
                    <source>1.8</source>
                    <target>1.8</target>
                </configuration>
            </plugin>
            <plugin>
                <artifactId>maven-war-plugin</artifactId>
                <version>3.3.2</version>
            </plugin>
            <plugin>
                <groupId>org.codehaus.mojo</groupId>
                <artifactId>exec-maven-plugin</artifactId>
                <version>3.1.0</version>
                <configuration>
                    <mainClass>miage.Main</mainClass>
                </configuration>
            </plugin>
        </plugins>
    </build>
</project>
```

---

## `src/main/java/miage/controler/AppelController.java`
<a id="srcmainjavamiagecontrolerappelcontrollerjava"></a>

```java
package miage.controler;

import java.io.IOException;
import java.time.LocalDateTime;
import java.util.HashMap;
import java.util.LinkedHashSet;
import java.util.List;
import java.util.Map;
import java.util.Set;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;
import miage.dao.JustificatifDao;
import miage.dao.PresenceDao;
import miage.dao.SeanceDao;
import miage.dao.UserDao;
import miage.metier.Classe;
import miage.metier.Justificatif;
import miage.metier.Presence;
import miage.metier.Seance;
import miage.metier.StatutPresence;
import miage.metier.StatutValidation;
import miage.metier.User;

@WebServlet(name = "Appel", urlPatterns = "/appel")
public class AppelController extends HttpServlet {

    private final SeanceDao seanceDao = new SeanceDao();
    private final PresenceDao presenceDao = new PresenceDao();
    private final UserDao userDao = new UserDao();
    private final JustificatifDao justificatifDao = new JustificatifDao();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        HttpSession httpSession = request.getSession(false);
        if (httpSession == null || httpSession.getAttribute("user") == null) {
            response.sendRedirect(request.getContextPath() + "/connection");
            return;
        }

        User caller = (User) httpSession.getAttribute("user");
        if (caller != null && (caller.getRole() == miage.metier.Role.ELEVEFI
                || caller.getRole() == miage.metier.Role.ELEVEFA)) {
            response.sendRedirect(request.getContextPath() + "/home");
            return;
        }

        String idParam = request.getParameter("idSeance");
        if (idParam == null) {
            response.sendRedirect(request.getContextPath() + "/seances");
            return;
        }

        Seance seance = seanceDao.read(Integer.parseInt(idParam));
        if (seance == null) {
            response.sendRedirect(request.getContextPath() + "/seances");
            return;
        }

        Set<User> etudiants = new LinkedHashSet<>();
        for (Classe c : seance.getClasses()) {
            etudiants.addAll(c.getEleves());
        }

        List<Presence> existantes = presenceDao.listBySeance(seance);
        Map<Integer, Presence> presenceMap = new HashMap<>();
        for (Presence p : existantes) {
            presenceMap.put(p.getEtudiant().getId(), p);
        }

        // Build a map of validated declarations covering this seance for each student
        Map<Integer, Justificatif> declarationMap = buildDeclarationMap(etudiants, seance);

        request.setAttribute("seance", seance);
        request.setAttribute("etudiants", etudiants);
        request.setAttribute("presenceMap", presenceMap);
        request.setAttribute("declarationMap", declarationMap);
        request.getRequestDispatcher("/WEB-INF/jsp/appel.jsp").forward(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        HttpSession httpSession = request.getSession(false);
        if (httpSession == null || httpSession.getAttribute("user") == null) {
            response.sendRedirect(request.getContextPath() + "/connection");
            return;
        }

        int idSeance = Integer.parseInt(request.getParameter("idSeance"));
        Seance seance = seanceDao.read(idSeance);
        if (seance == null) {
            response.sendRedirect(request.getContextPath() + "/seances");
            return;
        }

        List<Presence> existantes = presenceDao.listBySeance(seance);
        Map<Integer, Presence> presenceMap = new HashMap<>();
        for (Presence p : existantes) {
            presenceMap.put(p.getEtudiant().getId(), p);
        }

        String[] idEtudiants = request.getParameterValues("idEtudiant");
        if (idEtudiants != null) {
            for (String idStr : idEtudiants) {
                int idEtudiant = Integer.parseInt(idStr);
                String statutStr = request.getParameter("statut_" + idEtudiant);
                String annotation = request.getParameter("annotation_" + idEtudiant);
                if (statutStr == null) continue;

                StatutPresence statut = StatutPresence.valueOf(statutStr);
                String annotationVal = (annotation != null && !annotation.trim().isEmpty()) ? annotation.trim() : null;

                // Find a validated declaration for this student covering this seance
                User etudiant = (presenceMap.containsKey(idEtudiant))
                        ? presenceMap.get(idEtudiant).getEtudiant()
                        : userDao.read(idEtudiant);

                Justificatif declaration = findDeclaration(etudiant, seance);

                if (presenceMap.containsKey(idEtudiant)) {
                    Presence p = presenceMap.get(idEtudiant);
                    p.setStatut(statut);
                    p.setAnnotation(annotationVal);
                    // Auto-link declaration if student is absent and no justificatif yet
                    if (statut == StatutPresence.ABSENT && p.getJustificatif() == null && declaration != null) {
                        p.setJustificatif(declaration);
                    }
                    presenceDao.update(p);
                } else {
                    Justificatif justif = (statut == StatutPresence.ABSENT && declaration != null) ? declaration : null;
                    presenceDao.create(new Presence(etudiant, seance, statut, annotationVal, justif));
                }
            }
        }

        seanceDao.setAppelFait(idSeance, true);
        response.sendRedirect(request.getContextPath() + "/seances");
    }

    private Map<Integer, Justificatif> buildDeclarationMap(Set<User> etudiants, Seance seance) {
        Map<Integer, Justificatif> map = new HashMap<>();
        List<Justificatif> allDeclarations = justificatifDao.listAllDeclarations();
        for (Justificatif j : allDeclarations) {
            if (j.getValidation() != StatutValidation.VALIDE) continue;
            int etudiantId = j.getEtudiant().getId();
            if (map.containsKey(etudiantId)) continue;
            for (User e : etudiants) {
                if (e.getId() == etudiantId && overlapsSeance(j, seance)) {
                    map.put(etudiantId, j);
                    break;
                }
            }
        }
        return map;
    }

    private Justificatif findDeclaration(User etudiant, Seance seance) {
        List<Justificatif> declarations = justificatifDao.listDeclarationsByEtudiant(etudiant);
        for (Justificatif j : declarations) {
            if (j.getValidation() == StatutValidation.VALIDE && overlapsSeance(j, seance)) {
                return j;
            }
        }
        return null;
    }

    private boolean overlapsSeance(Justificatif j, Seance seance) {
        if (j.getDateDebut() == null || j.getDateFin() == null) return false;
        if (seance.getHeureDebut() == null) return false;
        LocalDateTime seanceFin = seance.getHeureFin() != null ? seance.getHeureFin() : seance.getHeureDebut();
        return !j.getDateDebut().isAfter(seanceFin) && !j.getDateFin().isBefore(seance.getHeureDebut());
    }
}
```

---

## `src/main/java/miage/controler/AppelPrintController.java`
<a id="srcmainjavamiagecontrolerappelprintcontrollerjava"></a>

```java
package miage.controler;

import java.io.IOException;
import java.time.LocalDateTime;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.HashSet;
import java.util.LinkedHashSet;
import java.util.List;
import java.util.Map;
import java.util.Set;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

import miage.dao.JustificatifDao;
import miage.dao.PresenceDao;
import miage.dao.SeanceDao;
import miage.metier.Classe;
import miage.metier.Justificatif;
import miage.metier.Presence;
import miage.metier.Role;
import miage.metier.Seance;
import miage.metier.StatutValidation;
import miage.metier.User;

@WebServlet(name = "AppelPrint", urlPatterns = "/appel/print")
public class AppelPrintController extends HttpServlet {

    private final SeanceDao       seanceDao       = new SeanceDao();
    private final PresenceDao     presenceDao     = new PresenceDao();
    private final JustificatifDao justificatifDao = new JustificatifDao();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession(false);
        if (session == null || session.getAttribute("user") == null) {
            response.sendRedirect(request.getContextPath() + "/connection");
            return;
        }
        User caller = (User) session.getAttribute("user");
        if (caller.getRole() == Role.ELEVEFI || caller.getRole() == Role.ELEVEFA) {
            response.sendRedirect(request.getContextPath() + "/home");
            return;
        }

        String idParam = request.getParameter("idSeance");
        if (idParam == null) {
            response.sendRedirect(request.getContextPath() + "/seances");
            return;
        }

        Seance seance = seanceDao.read(Integer.parseInt(idParam));
        if (seance == null) {
            response.sendRedirect(request.getContextPath() + "/seances");
            return;
        }

        // Étudiants inscrits dans les classes de la séance
        Set<User> etudiants = new LinkedHashSet<>();
        for (Classe c : seance.getClasses()) {
            etudiants.addAll(c.getEleves());
        }

        // Présences déjà enregistrées
        List<Presence> presences = presenceDao.listBySeance(seance);
        Map<Integer, Presence> presenceMap = new HashMap<>();
        for (Presence p : presences) {
            presenceMap.put(p.getEtudiant().getId(), p);
        }

        // Étudiants ponctuels (ajoutés manuellement)
        Set<Integer> enrolledIds = new HashSet<>();
        for (User u : etudiants) enrolledIds.add(u.getId());
        List<User> ponctuels = new ArrayList<>();
        for (Presence p : presences) {
            if (!enrolledIds.contains(p.getEtudiant().getId())) {
                ponctuels.add(p.getEtudiant());
            }
        }

        // Construction de la map des déclarations validées (ABJ)
        Map<Integer, Justificatif> declarationMap = buildDeclarationMap(etudiants, seance);

        request.setAttribute("seance",         seance);
        request.setAttribute("etudiants",      etudiants);
        request.setAttribute("presenceMap",    presenceMap);
        request.setAttribute("ponctuels",      ponctuels);
        request.setAttribute("declarationMap", declarationMap);
        
        request.getRequestDispatcher("/WEB-INF/jsp/appel-print.jsp").forward(request, response);
    }

    private Map<Integer, Justificatif> buildDeclarationMap(Set<User> etudiants, Seance seance) {
        Map<Integer, Justificatif> map = new HashMap<>();
        List<Justificatif> allDeclarations = justificatifDao.listAllDeclarations();
        for (Justificatif j : allDeclarations) {
            if (j.getValidation() != StatutValidation.VALIDE) continue;
            int etudiantId = j.getEtudiant().getId();
            if (map.containsKey(etudiantId)) continue;
            for (User e : etudiants) {
                if (e.getId() == etudiantId && overlapsSeance(j, seance)) {
                    map.put(etudiantId, j);
                    break;
                }
            }
        }
        return map;
    }

    private boolean overlapsSeance(Justificatif j, Seance seance) {
        if (j.getDateDebut() == null || j.getDateFin() == null) return false;
        if (seance.getHeureDebut() == null) return false;
        LocalDateTime seanceFin = seance.getHeureFin() != null ? seance.getHeureFin() : seance.getHeureDebut();
        return !j.getDateDebut().isAfter(seanceFin) && !j.getDateFin().isBefore(seance.getHeureDebut());
    }
}
```

---

## `src/main/java/miage/controler/CalendrierController.java`
<a id="srcmainjavamiagecontrolercalendriercontrollerjava"></a>

```java
package miage.controler;

import java.io.IOException;
import java.time.DayOfWeek;
import java.time.LocalDate;
import java.util.ArrayList;
import java.util.List;
import java.util.stream.Collectors;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

import miage.dao.SeanceDao;
import miage.metier.Role;
import miage.metier.Seance;
import miage.metier.User;

@WebServlet(name = "Calendrier", urlPatterns = "/calendrier")
public class CalendrierController extends HttpServlet {

    private final SeanceDao seanceDao = new SeanceDao();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        HttpSession session = request.getSession(false);
        if (session == null || session.getAttribute("user") == null) {
            response.sendRedirect(request.getContextPath() + "/connection");
            return;
        }

        User user = (User) session.getAttribute("user");

        // Monday of the requested (or current) week
        String param = request.getParameter("semaine");
        LocalDate lundi = (param != null && !param.isEmpty())
                ? LocalDate.parse(param)
                : LocalDate.now().with(DayOfWeek.MONDAY);
        LocalDate vendredi = lundi.plusDays(4);

        // Five empty day lists (index 0 = Monday … 4 = Friday)
        List<List<Seance>> days = new ArrayList<>();
        for (int i = 0; i < 5; i++) days.add(new ArrayList<>());

        // Filtrage des séances en fonction de l'utilisateur connecté
        List<Seance> targetSeances;
        if (user.getRole() == Role.ELEVEFI || user.getRole() == Role.ELEVEFA) {
            targetSeances = seanceDao.listForEtudiant(user); // Uniquement les siennes
        } else if (user.getRole() == Role.ENSEIGNANT) {
            targetSeances = seanceDao.list().stream()
                    .filter(s -> s.getEnseignant() != null && s.getEnseignant().getId() == user.getId())
                    .collect(Collectors.toList()); // Uniquement celles qu'il enseigne
        } else {
            targetSeances = seanceDao.list(); // ADMIN ou SCOLARITE voit tout
        }

        for (Seance seance : targetSeances) {
            if (seance.getHeureDebut() == null) continue;
            LocalDate date = seance.getHeureDebut().toLocalDate();
            if (date.isBefore(lundi) || date.isAfter(vendredi)) continue;
            int dow = seance.getHeureDebut().getDayOfWeek().getValue(); // 1=Mon…5=Fri
            if (dow >= 1 && dow <= 5) {
                List<Seance> bucket = days.get(dow - 1);
                bucket.add(seance);
                bucket.sort((a, b) -> a.getHeureDebut().compareTo(b.getHeureDebut()));
            }
        }

        // Pass each day's seances and date separately
        for (int i = 0; i < 5; i++) {
            request.setAttribute("day" + (i + 1), days.get(i));
            request.setAttribute("jour" + (i + 1), lundi.plusDays(i));
        }
        request.setAttribute("lundi",       lundi);
        request.setAttribute("vendredi",    vendredi);
        request.setAttribute("semainePrev", lundi.minusWeeks(1).toString());
        request.setAttribute("semaineNext", lundi.plusWeeks(1).toString());

        request.getRequestDispatcher("/WEB-INF/jsp/calendrier.jsp").forward(request, response);
    }
}
```

---

## `src/main/java/miage/controler/ClasseController.java`
<a id="srcmainjavamiagecontrolerclassecontrollerjava"></a>

```java
package miage.controler;

import java.io.IOException;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;
import miage.dao.ClasseDao;
import miage.metier.Classe;
import miage.metier.Role;
import miage.metier.User;

@WebServlet(name = "Classe", urlPatterns = "/classes")
public class ClasseController extends HttpServlet {

    private final ClasseDao dao = new ClasseDao();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        User user = authenticated(request, response);
        if (user == null) return;

        if (isEleve(user)) {
            response.sendRedirect(request.getContextPath() + "/home");
            return;
        }

        request.setAttribute("readOnly", user.getRole() != Role.ADMIN);
        request.setAttribute("classes", dao.list());
        request.getRequestDispatcher("/WEB-INF/jsp/classes.jsp").forward(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        User user = authenticated(request, response);
        if (user == null) return;

        if (user.getRole() != Role.ADMIN) {
            response.sendRedirect(request.getContextPath() + "/classes");
            return;
        }

        String action = request.getParameter("action");

        if ("create".equals(action)) {
            dao.create(new Classe(request.getParameter("nomClasse")));

        } else if ("update".equals(action)) {
            int id = Integer.parseInt(request.getParameter("id"));
            Classe obj = dao.read(id);
            if (obj != null) { obj.setNomClasse(request.getParameter("nomClasse")); dao.update(obj); }

        } else if ("delete".equals(action)) {
            dao.delete(Integer.parseInt(request.getParameter("id")));
        }

        response.sendRedirect(request.getContextPath() + "/classes");
    }

    private User authenticated(HttpServletRequest req, HttpServletResponse res) throws IOException {
        HttpSession s = req.getSession(false);
        if (s == null || s.getAttribute("user") == null) {
            res.sendRedirect(req.getContextPath() + "/connection");
            return null;
        }
        return (User) s.getAttribute("user");
    }

    private boolean isEleve(User u) {
        return u.getRole() == Role.ELEVEFI || u.getRole() == Role.ELEVEFA;
    }
}
```

---

## `src/main/java/miage/controler/ClasseDetailController.java`
<a id="srcmainjavamiagecontrolerclassedetailcontrollerjava"></a>

```java
package miage.controler;

import java.io.IOException;
import java.util.ArrayList;
import java.util.HashSet;
import java.util.List;
import java.util.Set;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import miage.dao.ClasseDao;
import miage.dao.GroupeDao;
import miage.dao.HibernateUtil;
import miage.metier.Classe;
import miage.metier.Groupe;
import miage.metier.User;
import javax.servlet.annotation.WebServlet;
import org.hibernate.Session;

@WebServlet(name = "ClasseDetail", urlPatterns = "/classe")
public class ClasseDetailController extends HttpServlet {

    private final ClasseDao classeDao = new ClasseDao();
    private final GroupeDao groupeDao = new GroupeDao();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        int idClasse = Integer.parseInt(request.getParameter("idClasse"));
        Classe classe = classeDao.read(idClasse);

        Set<Integer> eleveIds = new HashSet<>();
        for (User u : classe.getEleves()) eleveIds.add(u.getId());

        List<User> allUsers = listAllUsers();
        List<User> notEnrolled = new ArrayList<>();
        for (User u : allUsers) {
            if (!eleveIds.contains(u.getId())) notEnrolled.add(u);
        }

        request.setAttribute("classe", classe);
        request.setAttribute("eleveIds", eleveIds);
        request.setAttribute("notEnrolled", notEnrolled);
        request.setAttribute("groupes", groupeDao.listByClasse(idClasse));
        request.getRequestDispatcher("/WEB-INF/jsp/classeDetail.jsp").forward(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        int idClasse = Integer.parseInt(request.getParameter("idClasse"));
        String action = request.getParameter("action");

        if ("rename-class".equals(action)) {
            Classe c = classeDao.read(idClasse);
            if (c != null) {
                c.setNomClasse(request.getParameter("nomClasse"));
                classeDao.update(c);
            }

        } else if ("add-eleve".equals(action)) {
            String idUser = request.getParameter("idUser");
            if (idUser != null && !idUser.isEmpty()) {
                classeDao.addEleve(idClasse, Integer.parseInt(idUser));
            }

        } else if ("remove-eleve".equals(action)) {
            int idUser = Integer.parseInt(request.getParameter("idUser"));
            classeDao.removeEleve(idClasse, idUser); // cascades to groups

        } else if ("create-groupe".equals(action)) {
            String nom = request.getParameter("nomGroupe");
            Classe c = classeDao.read(idClasse);
            if (c != null && nom != null && !nom.trim().isEmpty()) {
                groupeDao.create(new Groupe(nom.trim(), c));
            }

        } else if ("rename-groupe".equals(action)) {
            int idGroupe = Integer.parseInt(request.getParameter("idGroupe"));
            Groupe g = groupeDao.read(idGroupe);
            if (g != null) {
                g.setNomGroupe(request.getParameter("nomGroupe"));
                groupeDao.update(g);
            }

        } else if ("delete-groupe".equals(action)) {
            groupeDao.delete(Integer.parseInt(request.getParameter("idGroupe")));
        }

        response.sendRedirect(request.getContextPath() + "/classe?idClasse=" + idClasse);
    }

    private List<User> listAllUsers() {
        try (Session session = HibernateUtil.getSessionFactory().getCurrentSession()) {
            session.beginTransaction();
            List<User> result = session.createQuery("FROM User", User.class).list();
            session.getTransaction().commit();
            return result;
        }
    }
}
```

---

## `src/main/java/miage/controler/ClasseElevesController.java`
<a id="srcmainjavamiagecontrolerclasseelevescontrollerjava"></a>

```java
package miage.controler;

import java.io.IOException;
import java.util.HashSet;
import java.util.List;
import java.util.Set;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import miage.dao.ClasseDao;
import miage.dao.HibernateUtil;
import miage.metier.Classe;
import miage.metier.User;
import javax.servlet.annotation.WebServlet;
import org.hibernate.Session;

@WebServlet(name = "ClasseEleves", urlPatterns = "/classe-eleves")
public class ClasseElevesController extends HttpServlet {

    private final ClasseDao classeDao = new ClasseDao();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        int idClasse = Integer.parseInt(request.getParameter("idClasse"));
        Classe classe = classeDao.read(idClasse);
        List<User> allUsers = listAllUsers();

        Set<Integer> eleveIds = new HashSet<>();
        for (User u : classe.getEleves()) {
            eleveIds.add(u.getId());
        }

        request.setAttribute("classe", classe);
        request.setAttribute("allUsers", allUsers);
        request.setAttribute("eleveIds", eleveIds);
        request.getRequestDispatcher("/WEB-INF/jsp/classeEleves.jsp").forward(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        int idClasse = Integer.parseInt(request.getParameter("idClasse"));
        int idUser = Integer.parseInt(request.getParameter("idUser"));
        String action = request.getParameter("action");

        if ("add".equals(action)) {
            classeDao.addEleve(idClasse, idUser);
        } else if ("remove".equals(action)) {
            classeDao.removeEleve(idClasse, idUser);
        }

        response.sendRedirect(request.getContextPath() + "/classe-eleves?idClasse=" + idClasse);
    }

    private List<User> listAllUsers() {
        try (Session session = HibernateUtil.getSessionFactory().getCurrentSession()) {
            session.beginTransaction();
            List<User> result = session.createQuery("FROM User", User.class).list();
            session.getTransaction().commit();
            return result;
        }
    }
}
```

---

## `src/main/java/miage/controler/CoursController.java`
<a id="srcmainjavamiagecontrolercourscontrollerjava"></a>

```java
package miage.controler;

import java.io.IOException;
import java.time.LocalDateTime;
import java.time.format.DateTimeFormatter;
import java.util.List;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

import miage.dao.ClasseDao;
import miage.dao.CoursDao;
import miage.dao.GroupeDao;
import miage.dao.HibernateUtil;
import miage.dao.SeanceDao;
import miage.dao.UserDao;
import miage.metier.Classe;
import miage.metier.Cours;
import miage.metier.Groupe;
import miage.metier.Role;
import miage.metier.Seance;
import miage.metier.User;
import org.hibernate.Session;

@WebServlet(name = "Cours", urlPatterns = "/cours")
public class CoursController extends HttpServlet {

    private static final DateTimeFormatter FMT = DateTimeFormatter.ofPattern("yyyy-MM-dd'T'HH:mm");

    private final SeanceDao seanceDao = new SeanceDao();
    private final ClasseDao classeDao = new ClasseDao();
    private final GroupeDao groupeDao = new GroupeDao();
    private final CoursDao coursDao = new CoursDao();
    private final UserDao utilisateurDao = new UserDao();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
    	HttpSession s = request.getSession(true);
    	User u = (User) s.getAttribute("user");
    	
    	if (u == null || (u.getRole() != Role.ADMIN && u.getRole() != Role.SCOLARITE)) {
    		response.sendRedirect(request.getContextPath() + "/home");
    		return;
    	}
    	
        request.setAttribute("seances", seanceDao.list());
        request.setAttribute("classes", classeDao.list());
        request.setAttribute("groupes", groupeDao.list());
        request.setAttribute("utilisateurs", utilisateurDao.list());
        request.setAttribute("cours", coursDao.listAll());
        
        request.getRequestDispatcher("/WEB-INF/jsp/cours.jsp").forward(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
    	HttpSession s = request.getSession(true);
    	User u = (User) s.getAttribute("user");
    	
    	if (u == null || (u.getRole() != Role.ADMIN && u.getRole() != Role.SCOLARITE)) {
    		response.sendRedirect(request.getContextPath() + "/home");
    		return;
    	}
    	
        String action = request.getParameter("action");
        String nomCours = request.getParameter("nomCours");
        String idCours = request.getParameter("idCours");
        int id = 0;
        
        if ("create".equals(action)) {
            Cours c = new Cours();
            c.setNomCours(nomCours);
            coursDao.create(c);

        } else if ("delete".equals(action)) {
        	try {
        		id = Integer.parseInt(idCours);
        	} catch (Exception e) {
        		id = 0;
        	}
            
        	if (id > 0) {
        		coursDao.delete(id);
        	}
        } else if ("update".equals(action)) {
            try { id = Integer.parseInt(idCours); } catch (Exception e) { id = 0; }
            if (id > 0) {
                Cours c = new Cours();
                c.setIdCours(id);
                c.setNomCours(nomCours);
                coursDao.update(c);
            }
        } else if ("activer".equals(action) || "desactiver".equals(action)) {
            try { id = Integer.parseInt(idCours); } catch (Exception e) { id = 0; }
            if (id > 0) {
                coursDao.setActif(id, "activer".equals(action));
            }
        }

        response.sendRedirect(request.getContextPath() + "/cours");
    }

}
```

---

## `src/main/java/miage/controler/EnseignantStatsController.java`
<a id="srcmainjavamiagecontrolerenseignantstatscontrollerjava"></a>

```java
package miage.controler;

import java.io.IOException;
import java.util.HashSet;
import java.util.List;
import java.util.Set;
import java.util.stream.Collectors;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import miage.dao.PresenceDao;
import miage.dao.SeanceDao;
import miage.dao.UserDao;
import miage.metier.Classe;
import miage.metier.Groupe;
import miage.metier.Presence;
import miage.metier.Role;
import miage.metier.Seance;
import miage.metier.StatutPresence;
import miage.metier.User;

@WebServlet(name = "EnseignantStatsController", urlPatterns = "/enseignant/statistiques-absences")
public class EnseignantStatsController extends HttpServlet {

    private final UserDao userDao = new UserDao();
    private final SeanceDao seanceDao = new SeanceDao();
    private final PresenceDao presenceDao = new PresenceDao();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        
        User user = (User) request.getSession().getAttribute("user");
        if (user == null || user.getRole() != Role.ENSEIGNANT) {
            response.sendError(HttpServletResponse.SC_FORBIDDEN, "Accès réservé aux enseignants.");
            return;
        }

        // 1. Récupérer uniquement les séances de cet enseignant
        List<Seance> mySeances = seanceDao.list().stream()
                .filter(s -> s.getEnseignant() != null && s.getEnseignant().getId() == user.getId())
                .collect(Collectors.toList());

        // 2. Extraire uniquement les noms de cours liés à ces séances
        List<String> cours = mySeances.stream()
                .map(s -> s.getCours() != null ? s.getCours().getNomCours() : null)
                .filter(name -> name != null && !name.trim().isEmpty())
                .distinct()
                .sorted()
                .collect(Collectors.toList());

        // 3. Extraire uniquement les étudiants qui participent à ces séances
        Set<User> myStudentsSet = new HashSet<>();
        for (Seance s : mySeances) {
            if (s.getGroupes() != null && !s.getGroupes().isEmpty()) {
                for (Groupe g : s.getGroupes()) {
                    myStudentsSet.addAll(g.getEleves());
                }
            } else if (s.getClasses() != null) {
                for (Classe c : s.getClasses()) {
                    myStudentsSet.addAll(c.getEleves());
                }
            }
        }
        
        List<User> students = myStudentsSet.stream()
                .filter(u -> u.getRole() == Role.ELEVEFI || u.getRole() == Role.ELEVEFA)
                .sorted((u1, u2) -> u1.getNom().compareToIgnoreCase(u2.getNom()))
                .collect(Collectors.toList());

        request.setAttribute("etudiants", students);
        request.setAttribute("cours", cours);

        String etudiantIdParam = request.getParameter("etudiantId");
        String nomCoursParam = request.getParameter("cours");

        if (etudiantIdParam != null && !etudiantIdParam.trim().isEmpty()) {
            Integer etudiantId = Integer.parseInt(etudiantIdParam);
            User selectedEtudiant = userDao.read(etudiantId);
            
            // 4. L'enseignant NE DOIT VOIR que les absences de ses propres séances pour cet étudiant
            List<Presence> allPresences = presenceDao.listByEtudiant(selectedEtudiant).stream()
                    .filter(p -> p.getSeance() != null && p.getSeance().getEnseignant() != null && p.getSeance().getEnseignant().getId() == user.getId())
                    .collect(Collectors.toList());
                    
            if (nomCoursParam != null && !nomCoursParam.trim().isEmpty()) {
                allPresences = allPresences.stream()
                        .filter(p -> p.getSeance().getCours() != null && nomCoursParam.equals(p.getSeance().getCours().getNomCours()))
                        .collect(Collectors.toList());
            }
            
            long totalAppels = allPresences.size();
            List<Presence> absences = allPresences.stream()
                .filter(p -> p.getStatut() == StatutPresence.ABSENT)
                .collect(Collectors.toList());
            List<Presence> retards = allPresences.stream()
                .filter(p -> p.getStatut() == StatutPresence.EN_RETARD)
                .collect(Collectors.toList());
            List<Presence> infractions = allPresences.stream()
                .filter(p -> p.getStatut() == StatutPresence.ABSENT || p.getStatut() == StatutPresence.EN_RETARD)
                .collect(Collectors.toList());
                
            long totalAbsences = absences.size();
            long totalRetards = retards.size();
            long totalAbsencesEtRetards = infractions.size();
            
            double tauxAbsence = 0.0;
            double tauxRetard = 0.0;
            if (totalAppels > 0) {
                tauxAbsence = ((double) totalAbsences / totalAppels) * 100.0;
                tauxRetard = ((double) totalRetards / totalAppels) * 100.0;
            }
            
            request.setAttribute("selectedEtudiantId", etudiantId);
            request.setAttribute("selectedCours", nomCoursParam);
            request.setAttribute("infractions", infractions);
            request.setAttribute("tauxAbsence", tauxAbsence);
            request.setAttribute("tauxRetard", tauxRetard);
            request.setAttribute("totalAppels", totalAppels);
            request.setAttribute("totalAbsences", totalAbsences);
            request.setAttribute("totalRetards", totalRetards);
            request.setAttribute("totalAbsencesEtRetards", totalAbsencesEtRetards);
            
            request.setAttribute("selectedEtudiant", selectedEtudiant);
        }

        this.getServletContext().getRequestDispatcher("/WEB-INF/jsp/enseignantStats.jsp").forward(request, response);
    }
}
```

---

## `src/main/java/miage/controler/ForgotPasswordController.java`
<a id="srcmainjavamiagecontrolerforgotpasswordcontrollerjava"></a>

```java
package miage.controler;

import java.io.IOException;
import java.time.LocalDateTime;
import java.util.UUID;

import javax.servlet.RequestDispatcher;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import miage.dao.TokenDao;
import miage.dao.UserDao;
import miage.metier.PasswordResetToken;
import miage.metier.User;

import miage.service.EmailService;

@WebServlet(
		name = "ForgotPassword", 
		urlPatterns = "/forgot-password")
public class ForgotPasswordController extends HttpServlet {
    private UserDao userDao = new UserDao();
    private TokenDao tokenDao = new TokenDao();
    private EmailService emailService = new EmailService();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
    	
    	// Return the form to retrieve the email
        RequestDispatcher dispatcher = request.getRequestDispatcher("/WEB-INF/jsp/forgot-password.jsp");
        dispatcher.forward(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        
        /* ------ Manage the email and the token ------ */

        // Retrieve the email to send the link
        String userEmail = request.getParameter("email");
        
        if (userEmail == null || userEmail.trim().isEmpty() || !EmailService.isAValidEmail(userEmail)) {
            response.setStatus(HttpServletResponse.SC_BAD_REQUEST);
            response.getWriter().write("Error: Valid email address is required.");
            return;
        }
        
        // Retrieve the user corresponding to the email
        User user = userDao.getByEmail(userEmail);

        // Generate a secure reset token
        String resetTokenValue = UUID.randomUUID().toString();
        PasswordResetToken resetToken = new PasswordResetToken();
        resetToken.setToken(resetTokenValue);
        resetToken.setUser(user);
        resetToken.setExpiresAt(LocalDateTime.now().plusHours(1));  // expire in 1 hour
        resetToken.setUsed(false); // not used for the moment
        tokenDao.create(resetToken); // create the token into the bd
       
        /* ------ Manage link to send in the email ------ */       
        // Build the base URL
        String scheme = request.getScheme();             // http or https
        String serverName = request.getServerName();     // localhost or www.my-domain.com
        int serverPort = request.getServerPort();        // 8080, 80, or 443

        // Construct the base URL
        StringBuilder baseUrl = new StringBuilder();
        baseUrl.append(scheme).append("://").append(serverName);

        // Only add the port if it's not a standard web port (80 for http, 443 for https)
        if ((scheme.equals("http") && serverPort != 80) || (scheme.equals("https") && serverPort != 443)) {
            baseUrl.append(":").append(serverPort);
        }
        String resetLink = baseUrl + "/reset-password?token=" + resetTokenValue;

        // Execute the email sending process
        boolean isEmailSent = emailService.sendResetEmail(userEmail, resetLink);

        if (isEmailSent) {
            response.getWriter().write("Un lien de réinitialisation vous a été envoyé à l'email : " + userEmail);
        } else {
            response.setStatus(HttpServletResponse.SC_INTERNAL_SERVER_ERROR);
            response.getWriter().write("Erreur durant l'envoie du lien de réinitialisation par mail.");
        }
    }
}
```

---

## `src/main/java/miage/controler/GestionEtudiantPonctuelController.java`
<a id="srcmainjavamiagecontrolergestionetudiantponctuelcontrollerjava"></a>

```java
package miage.controler;

import miage.dao.SeanceDao;
import miage.dao.UserDao;
import miage.dao.PresenceDao;
import miage.metier.Presence;
import miage.metier.Seance;
import miage.metier.User;
import miage.metier.StatutPresence;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.IOException;

@WebServlet("/appel/etudiant-ponctuel")
public class GestionEtudiantPonctuelController extends HttpServlet {

    private PresenceDao presenceDao = new PresenceDao();
    private UserDao userDao = new UserDao();
    private SeanceDao seanceDao = new SeanceDao();

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        String action = request.getParameter("actionPonctuelle");
        int idSeance = Integer.parseInt(request.getParameter("idSeance"));
        int idEtudiant = Integer.parseInt(request.getParameter("idEtudiant"));

        if ("ajouterPonctuel".equals(action)) {
    
            Presence existante = presenceDao.findBySeanceAndEtudiant(idSeance, idEtudiant);
            
            if (existante == null) {
                User etudiant = userDao.read(idEtudiant);
                Seance seance = seanceDao.read(idSeance);
                
                if (etudiant != null && seance != null) {
                    Presence p = new Presence();
                    p.setEtudiant(etudiant);
                    p.setSeance(seance);
                    p.setStatut(StatutPresence.PRESENT); 
                    p.setAnnotation("changement de groupe"); 
                    
                    presenceDao.create(p);
                }
            }
        } else if ("retirerPonctuel".equals(action)) {
            presenceDao.deleteBySeanceAndEtudiant(idSeance, idEtudiant);
        }


        response.sendRedirect(request.getContextPath() + "/appel?idSeance=" + idSeance);
    }
}
```

---

## `src/main/java/miage/controler/GestionJustificatifsController.java`
<a id="srcmainjavamiagecontrolergestionjustificatifscontrollerjava"></a>

```java
package miage.controler;

import java.io.ByteArrayOutputStream;
import java.io.IOException;
import java.io.InputStream;
import java.time.LocalDateTime;
import java.util.List;
import javax.servlet.ServletException;
import javax.servlet.annotation.MultipartConfig;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;
import javax.servlet.http.Part;
import miage.dao.JustificatifDao;
import miage.dao.PresenceDao;
import miage.dao.UserDao;
import miage.metier.Justificatif;
import miage.metier.Presence;
import miage.metier.Role;
import miage.metier.StatutPresence;
import miage.metier.StatutValidation;
import miage.metier.User;
import miage.service.EmailService;

@WebServlet(name = "GestionJustificatifs", urlPatterns = "/gestion-justificatifs")
@MultipartConfig(maxFileSize = 5 * 1024 * 1024)
public class GestionJustificatifsController extends HttpServlet {

    private final JustificatifDao justificatifDao = new JustificatifDao();
    private final PresenceDao presenceDao = new PresenceDao();
    private final UserDao userDao = new UserDao();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        HttpSession session = request.getSession(false);
        if (session == null || session.getAttribute("user") == null) {
            response.sendRedirect(request.getContextPath() + "/connection");
            return;
        }
        User user = (User) session.getAttribute("user");
        if (user.getRole() != Role.SCOLARITE && user.getRole() != Role.ADMIN) {
            request.getRequestDispatcher("/WEB-INF/jsp/unauthorized.jsp").forward(request, response);
            return;
        }

        String filtre = request.getParameter("filtre");
        List<Presence> presences;
        if ("valide".equals(filtre)) {
            presences = presenceDao.listWithJustificatifByStatut(StatutValidation.VALIDE);
        } else if ("refuse".equals(filtre)) {
            presences = presenceDao.listWithJustificatifByStatut(StatutValidation.REFUSE);
        } else if ("all".equals(filtre)) {
            presences = presenceDao.listWithJustificatif();
        } else {
            filtre = "en_cours";
            presences = presenceDao.listWithJustificatifByStatut(StatutValidation.EN_COURS_DE_VALIDATION);
        }

        List<Justificatif> declarations = justificatifDao.listAllDeclarations();
        List<User> utilisateurs = userDao.list();

        request.setAttribute("presences", presences);
        request.setAttribute("declarations", declarations);
        request.setAttribute("utilisateurs", utilisateurs);
        request.setAttribute("filtre", filtre);
        request.getRequestDispatcher("/WEB-INF/jsp/gestionJustificatifs.jsp").forward(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        HttpSession session = request.getSession(false);
        if (session == null || session.getAttribute("user") == null) {
            response.sendRedirect(request.getContextPath() + "/connection");
            return;
        }
        User user = (User) session.getAttribute("user");
        if (user.getRole() != Role.SCOLARITE && user.getRole() != Role.ADMIN) {
            request.getRequestDispatcher("/WEB-INF/jsp/unauthorized.jsp").forward(request, response);
            return;
        }

        String action = request.getParameter("action");

        if ("valider".equals(action) || "refuser".equals(action)) {
            String idParam = request.getParameter("idJustificatif");
            String commentaire = request.getParameter("commentaire");
            if (idParam != null) {
                Justificatif j = justificatifDao.read(Integer.parseInt(idParam));
                if (j != null) {
                    boolean valide = "valider".equals(action);
                    if (valide) {
                        j.setValidation(StatutValidation.VALIDE);
                        j.setCommentaire(null);
                        justificatifDao.update(j);
                        // Story 12 : lier automatiquement toutes les absences couvertes par la plage
                        if (j.isDeclaration()) {
                            autoLinkPresences(j);
                        }
                    } else {
                        j.setValidation(StatutValidation.REFUSE);
                        j.setCommentaire((commentaire != null && !commentaire.trim().isEmpty()) ? commentaire.trim() : null);
                        justificatifDao.update(j);
                    }
                    // Story 12 : avertir l'étudiant par mail
                    try {
                        new EmailService().sendJustificatifValidationMail(
                            j.getEtudiant().getMail(),
                            j.getEtudiant().getPrenom(),
                            valide,
                            j.getCommentaire()
                        );
                    } catch (Exception ignored) {}
                }
            }

        } else if ("creer_declaration".equals(action)) {
            String idEtudiantStr = request.getParameter("idEtudiant");
            String dateDebutStr = request.getParameter("dateDebut");
            String dateFinStr = request.getParameter("dateFin");
            String motif = request.getParameter("motif");

            if (idEtudiantStr != null && dateDebutStr != null && !dateDebutStr.isEmpty()
                    && dateFinStr != null && !dateFinStr.isEmpty()) {
                User etudiant = userDao.read(Integer.parseInt(idEtudiantStr));
                if (etudiant != null) {
                    LocalDateTime dateDebut = LocalDateTime.parse(dateDebutStr);
                    LocalDateTime dateFin = LocalDateTime.parse(dateFinStr);

                    byte[] bytes = null;
                    String nomFichier = null;
                    Part filePart = request.getPart("fichierPdf");
                    if (filePart != null && filePart.getSize() > 0) {
                        bytes = readBytes(filePart.getInputStream());
                        nomFichier = filePart.getSubmittedFileName();
                        if (nomFichier == null || nomFichier.isEmpty()) nomFichier = "justificatif.pdf";
                    }

                    Justificatif j = new Justificatif(etudiant, dateDebut, dateFin,
                            (motif != null && !motif.trim().isEmpty()) ? motif.trim() : null,
                            bytes, nomFichier);
                    j.setValidation(StatutValidation.VALIDE); // scolarité creates → immediately valid
                    justificatifDao.create(j);
                }
            }

        } else if ("modifier_declaration".equals(action)) {
            String idParam = request.getParameter("idJustificatif");
            String dateDebutStr = request.getParameter("dateDebut");
            String dateFinStr = request.getParameter("dateFin");
            if (idParam != null && dateDebutStr != null && !dateDebutStr.isEmpty()
                    && dateFinStr != null && !dateFinStr.isEmpty()) {
                Justificatif j = justificatifDao.read(Integer.parseInt(idParam));
                if (j != null && j.isDeclaration()) {
                    j.setDateDebut(LocalDateTime.parse(dateDebutStr));
                    j.setDateFin(LocalDateTime.parse(dateFinStr));
                    justificatifDao.update(j);
                }
            }

        } else if ("supprimer_declaration".equals(action)) {
            String idParam = request.getParameter("idJustificatif");
            if (idParam != null) {
                justificatifDao.delete(Integer.parseInt(idParam));
            }
        }

        response.sendRedirect(request.getContextPath() + "/gestion-justificatifs?filtre=" +
                (request.getParameter("filtre") != null ? request.getParameter("filtre") : "en_cours"));
    }

    /** Story 12 : link a validated declaration to all matching ABSENT/EN_RETARD presences. */
    private void autoLinkPresences(Justificatif decl) {
        java.util.List<Presence> presences = presenceDao.listByEtudiant(decl.getEtudiant());
        for (Presence p : presences) {
            if (p.getJustificatif() != null) continue;
            if (p.getStatut() != StatutPresence.ABSENT && p.getStatut() != StatutPresence.EN_RETARD) continue;
            if (p.getSeance() == null || p.getSeance().getHeureDebut() == null) continue;
            if (decl.coversDate(p.getSeance().getHeureDebut())) {
                p.setJustificatif(decl);
                presenceDao.update(p);
            }
        }
    }

    private byte[] readBytes(InputStream is) throws IOException {
        ByteArrayOutputStream baos = new ByteArrayOutputStream();
        byte[] buf = new byte[8192];
        int len;
        while ((len = is.read(buf)) != -1) baos.write(buf, 0, len);
        return baos.toByteArray();
    }
}
```

---

## `src/main/java/miage/controler/GroupeController.java`
<a id="srcmainjavamiagecontrolergroupecontrollerjava"></a>

```java
package miage.controler;

import java.io.IOException;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;
import miage.dao.ClasseDao;
import miage.dao.GroupeDao;
import miage.metier.Classe;
import miage.metier.Groupe;
import miage.metier.Role;
import miage.metier.User;

@WebServlet(name = "Groupe", urlPatterns = "/groupes")
public class GroupeController extends HttpServlet {

    private final GroupeDao groupeDao = new GroupeDao();
    private final ClasseDao classeDao = new ClasseDao();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        User user = authenticated(request, response);
        if (user == null) return;

        if (isEleve(user)) {
            response.sendRedirect(request.getContextPath() + "/home");
            return;
        }

        request.setAttribute("readOnly", user.getRole() != Role.ADMIN);
        request.setAttribute("groupes", groupeDao.list());
        request.setAttribute("classes", classeDao.list());
        request.getRequestDispatcher("/WEB-INF/jsp/groupes.jsp").forward(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        User user = authenticated(request, response);
        if (user == null) return;

        if (user.getRole() != Role.ADMIN) {
            response.sendRedirect(request.getContextPath() + "/groupes");
            return;
        }

        String action = request.getParameter("action");

        if ("create".equals(action)) {
            String nom = request.getParameter("nomGroupe");
            Classe classe = classeDao.read(Integer.parseInt(request.getParameter("idClasse")));
            if (classe != null) groupeDao.create(new Groupe(nom, classe));

        } else if ("update".equals(action)) {
            int id = Integer.parseInt(request.getParameter("id"));
            Groupe obj = groupeDao.read(id);
            if (obj != null) { obj.setNomGroupe(request.getParameter("nomGroupe")); groupeDao.update(obj); }

        } else if ("delete".equals(action)) {
            groupeDao.delete(Integer.parseInt(request.getParameter("id")));
        }

        response.sendRedirect(request.getContextPath() + "/groupes");
    }

    private User authenticated(HttpServletRequest req, HttpServletResponse res) throws IOException {
        HttpSession s = req.getSession(false);
        if (s == null || s.getAttribute("user") == null) {
            res.sendRedirect(req.getContextPath() + "/connection");
            return null;
        }
        return (User) s.getAttribute("user");
    }

    private boolean isEleve(User u) {
        return u.getRole() == Role.ELEVEFI || u.getRole() == Role.ELEVEFA;
    }
}
```

---

## `src/main/java/miage/controler/GroupeElevesController.java`
<a id="srcmainjavamiagecontrolergroupeelevescontrollerjava"></a>

```java
package miage.controler;

import java.io.IOException;
import java.util.HashSet;
import java.util.Set;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import miage.dao.ClasseDao;
import miage.dao.GroupeDao;
import miage.metier.Classe;
import javax.servlet.annotation.WebServlet;
import miage.metier.Groupe;
import miage.metier.User;

@WebServlet(name = "GroupeEleves", urlPatterns = "/groupe-eleves")
public class GroupeElevesController extends HttpServlet {

    private final GroupeDao groupeDao = new GroupeDao();
    private final ClasseDao classeDao = new ClasseDao();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        int idGroupe = Integer.parseInt(request.getParameter("idGroupe"));
        Groupe groupe = groupeDao.read(idGroupe);
        Classe classeWithEleves = classeDao.read(groupe.getClasse().getIdClasse());

        Set<Integer> groupeEleveIds = new HashSet<>();
        for (User u : groupe.getEleves()) groupeEleveIds.add(u.getId());

        request.setAttribute("groupe", groupe);
        request.setAttribute("classeEleves", classeWithEleves.getEleves());
        request.setAttribute("groupeEleveIds", groupeEleveIds);
        request.getRequestDispatcher("/WEB-INF/jsp/groupeEleves.jsp").forward(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        int idGroupe = Integer.parseInt(request.getParameter("idGroupe"));
        String action = request.getParameter("action");

        if ("add".equals(action)) {
            groupeDao.addEleve(idGroupe, Integer.parseInt(request.getParameter("idUser")));
        } else if ("remove".equals(action)) {
            groupeDao.removeEleve(idGroupe, Integer.parseInt(request.getParameter("idUser")));
        } else if ("rename".equals(action)) {
            Groupe g = groupeDao.read(idGroupe);
            if (g != null) {
                g.setNomGroupe(request.getParameter("nomGroupe"));
                groupeDao.update(g);
            }
        }

        response.sendRedirect(request.getContextPath() + "/groupe-eleves?idGroupe=" + idGroupe);
    }
}
```

---

## `src/main/java/miage/controler/HomeController.java`
<a id="srcmainjavamiagecontrolerhomecontrollerjava"></a>

```java
package miage.controler;

import java.io.IOException;
import java.time.LocalDateTime;
import java.util.Comparator;
import java.util.List;
import java.util.stream.Collectors;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;
import miage.dao.JustificatifDao;
import miage.dao.PresenceDao;
import miage.dao.SeanceDao;
import miage.dao.UserDao;
import miage.metier.Justificatif;
import miage.metier.Presence;
import miage.metier.Seance;
import miage.metier.Role;
import miage.metier.Seance;
import miage.metier.StatutPresence;
import miage.metier.StatutValidation;
import miage.metier.User;

@WebServlet(name = "Home", urlPatterns = "/home")
public class HomeController extends HttpServlet {

    private final SeanceDao       seanceDao       = new SeanceDao();
    private final UserDao         userDao         = new UserDao();
    private final PresenceDao     presenceDao     = new PresenceDao();
    private final JustificatifDao justificatifDao = new JustificatifDao();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession(false);
        if (session == null || session.getAttribute("user") == null) {
            request.getRequestDispatcher("/WEB-INF/jsp/index.jsp").forward(request, response);
            return;
        }

        User user = (User) session.getAttribute("user");
        Role role = user.getRole();
        request.setAttribute("roleName", role != null ? role.getName() : "");

        // Enseignant connecté pendant une séance en cours → rediriger directement vers l'appel
        if (role == Role.ENSEIGNANT && !"true".equals(request.getParameter("noredirect"))) {
            try {
                LocalDateTime now = LocalDateTime.now();
                for (Seance s : seanceDao.list()) {
                    if (s.getEnseignant() != null && s.getEnseignant().getId() == user.getId()
                            && s.getHeureDebut() != null && s.getHeureFin() != null
                            && !now.isBefore(s.getHeureDebut()) && !now.isAfter(s.getHeureFin())) {
                        response.sendRedirect(request.getContextPath() + "/appel?idSeance=" + s.getIdSeance());
                        return;
                    }
                }
            } catch (Exception ignored) {}
        }

        try {
            if (role == Role.ADMIN) {
                loadAdminData(request, user);
            } else if (role == Role.SCOLARITE) {
                loadScolariteData(request);
            } else if (role == Role.ENSEIGNANT) {
                loadEnseignantData(request, user);
            } else if (role == Role.ELEVEFI || role == Role.ELEVEFA) {
                loadEleveData(request, user);
            }
        } catch (Exception e) {
            // DB may not be ready — render without data
        }

        request.getRequestDispatcher("/WEB-INF/jsp/index.jsp").forward(request, response);
    }

    // ── ADMIN ─────────────────────────────────────────────────────────────────

    private void loadAdminData(HttpServletRequest req, User user) {
        req.setAttribute("nbUsers",   userDao.list().size());
        req.setAttribute("nbSeances", seanceDao.list().size());

        List<Presence> pw = presenceDao.listWithJustificatif();
        long justifPending = pw.stream()
            .filter(p -> p.getJustificatif().getValidation() == StatutValidation.EN_COURS_DE_VALIDATION)
            .count();
        req.setAttribute("nbJustifEnAttente", justifPending);

        List<Justificatif> decls = justificatifDao.listAllDeclarations();
        long declPending = decls.stream()
            .filter(d -> d.getValidation() == StatutValidation.EN_COURS_DE_VALIDATION)
            .count();
        req.setAttribute("nbDeclEnAttente", declPending);
    }

    // ── SCOLARITE ──────────────────────────────────────────────────────────────

    private void loadScolariteData(HttpServletRequest req) {
        List<Presence> pw = presenceDao.listWithJustificatif();
        long justifPending = pw.stream()
            .filter(p -> p.getJustificatif().getValidation() == StatutValidation.EN_COURS_DE_VALIDATION)
            .count();
        req.setAttribute("nbJustifEnAttente", justifPending);

        List<Justificatif> decls = justificatifDao.listAllDeclarations();
        long declPending = decls.stream()
            .filter(d -> d.getValidation() == StatutValidation.EN_COURS_DE_VALIDATION)
            .count();
        req.setAttribute("nbDeclEnAttente", declPending);
    }

    // ── ENSEIGNANT ─────────────────────────────────────────────────────────────

    private void loadEnseignantData(HttpServletRequest req, User user) {
        LocalDateTime now = LocalDateTime.now();
        List<Seance> mes = seanceDao.list().stream()
            .filter(s -> s.getEnseignant() != null && s.getEnseignant().getId() == user.getId())
            .sorted(Comparator.comparing(s -> s.getHeureDebut() != null ? s.getHeureDebut() : LocalDateTime.MAX))
            .collect(Collectors.toList());

        req.setAttribute("seancesAVenir", mes.stream()
            .filter(s -> s.getHeureDebut() != null && s.getHeureDebut().isAfter(now))
            .collect(Collectors.toList()));

        req.setAttribute("appelAFaire", mes.stream()
            .filter(s -> s.getHeureDebut() != null && !s.getHeureDebut().isAfter(now) && !s.isAppelFait())
            .collect(Collectors.toList()));
    }

    // ── ÉLÈVE ──────────────────────────────────────────────────────────────────

    private void loadEleveData(HttpServletRequest req, User user) {
        List<Presence> presences = presenceDao.listByEtudiant(user);

        req.setAttribute("nbAbsent",   presences.stream().filter(p -> p.getStatut() == StatutPresence.ABSENT).count());
        req.setAttribute("nbEnRetard", presences.stream().filter(p -> p.getStatut() == StatutPresence.EN_RETARD).count());
        req.setAttribute("nbJustifEnAttente", presences.stream()
            .filter(p -> p.getJustificatif() != null
                      && p.getJustificatif().getValidation() == StatutValidation.EN_COURS_DE_VALIDATION).count());
        req.setAttribute("nbJustifValide", presences.stream()
            .filter(p -> p.getJustificatif() != null
                      && p.getJustificatif().getValidation() == StatutValidation.VALIDE).count());
        req.setAttribute("nbJustifRefuse", presences.stream()
            .filter(p -> p.getJustificatif() != null
                      && p.getJustificatif().getValidation() == StatutValidation.REFUSE).count());

        List<Justificatif> decls = justificatifDao.listDeclarationsByEtudiant(user);
        req.setAttribute("nbDeclEnAttente", decls.stream()
            .filter(d -> d.getValidation() == StatutValidation.EN_COURS_DE_VALIDATION).count());
        req.setAttribute("nbDeclTotal", (long) decls.size());
    }
}
```

---

## `src/main/java/miage/controler/JustificatifController.java`
<a id="srcmainjavamiagecontrolerjustificatifcontrollerjava"></a>

```java
package miage.controler;

import java.io.ByteArrayOutputStream;
import java.io.IOException;
import java.io.InputStream;
import java.time.LocalDateTime;
import java.time.format.DateTimeFormatter;
import java.util.ArrayList;
import java.util.Comparator;
import java.util.LinkedHashMap;
import java.util.List;
import java.util.Locale;
import java.util.Map;
import java.util.stream.Collectors;

import javax.servlet.ServletException;
import javax.servlet.annotation.MultipartConfig;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;
import javax.servlet.http.Part;

import miage.dao.JustificatifDao;
import miage.dao.PresenceDao;
import miage.dao.SeanceDao;
import miage.metier.Justificatif;
import miage.metier.Presence;
import miage.metier.Seance;
import miage.metier.StatutPresence;
import miage.metier.StatutValidation;
import miage.metier.User;
import miage.service.EmailService;

@WebServlet(name = "Justificatif", urlPatterns = "/justificatif")
@MultipartConfig(maxFileSize = 5 * 1024 * 1024)
public class JustificatifController extends HttpServlet {

    private final PresenceDao     presenceDao     = new PresenceDao();
    private final JustificatifDao justificatifDao = new JustificatifDao();
    private final SeanceDao       seanceDao       = new SeanceDao();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        HttpSession session = request.getSession(false);
        if (session == null || session.getAttribute("user") == null) {
            response.sendRedirect(request.getContextPath() + "/connection");
            return;
        }
        User user = (User) session.getAttribute("user");

        List<Presence> allPresencesUnfiltered = presenceDao.listByEtudiant(user).stream()
            .filter(p -> p.getStatut() == StatutPresence.ABSENT || p.getStatut() == StatutPresence.EN_RETARD)
            .sorted((p1, p2) -> {
                LocalDateTime t1 = p1.getSeance() != null ? p1.getSeance().getHeureDebut() : null;
                LocalDateTime t2 = p2.getSeance() != null ? p2.getSeance().getHeureDebut() : null;
                if (t1 == null) return 1;
                if (t2 == null) return -1;
                return t2.compareTo(t1);
            })
            .collect(Collectors.toList());

        List<Integer> availableYears = allPresencesUnfiltered.stream()
            .filter(p -> p.getSeance() != null && p.getSeance().getHeureDebut() != null)
            .map(p -> p.getSeance().getHeureDebut().getYear())
            .distinct()
            .sorted(Comparator.reverseOrder())
            .collect(Collectors.toList());
        
        int currentYear = LocalDateTime.now().getYear();
        if (!availableYears.contains(currentYear)) {
            availableYears.add(0, currentYear);
        }

        String filterMonthStr = request.getParameter("filterMonth");
        String filterYearStr = request.getParameter("filterYear");

        int targetMonth = -1;
        if (filterMonthStr != null && !filterMonthStr.isEmpty()) {
            targetMonth = Integer.parseInt(filterMonthStr);
        } else if (filterMonthStr == null) {
            targetMonth = LocalDateTime.now().getMonthValue();
        }

        int targetYear = -1;
        if (filterYearStr != null && !filterYearStr.isEmpty()) {
            targetYear = Integer.parseInt(filterYearStr);
        } else if (filterYearStr == null) {
            targetYear = currentYear;
        }

        final int fTargetMonth = targetMonth;
        final int fTargetYear = targetYear;

        List<Presence> presences = allPresencesUnfiltered.stream().filter(p -> {
            if (p.getSeance() == null || p.getSeance().getHeureDebut() == null) return false;
            if (fTargetYear > 0 && p.getSeance().getHeureDebut().getYear() != fTargetYear) return false;
            if (fTargetMonth > 0 && p.getSeance().getHeureDebut().getMonthValue() != fTargetMonth) return false;
            return true;
        }).collect(Collectors.toList());

        Map<String, List<Presence>> presencesParMois = new LinkedHashMap<>();
        DateTimeFormatter formatter = DateTimeFormatter.ofPattern("LLLL yyyy", Locale.FRANCE);
        for (Presence p : presences) {
            String moisannee = "Inconnu";
            if (p.getSeance() != null && p.getSeance().getHeureDebut() != null) {
                moisannee = p.getSeance().getHeureDebut().format(formatter);
                moisannee = moisannee.substring(0, 1).toUpperCase() + moisannee.substring(1);
            }
            presencesParMois.computeIfAbsent(moisannee, k -> new ArrayList<>()).add(p);
        }

        List<Justificatif> declarations = justificatifDao.listDeclarationsByEtudiant(user);

        // Story 26 : séances à venir pour la demande ciblée
        LocalDateTime now = LocalDateTime.now();
        List<Seance> seancesAVenir = seanceDao.listForEtudiant(user).stream()
            .filter(s -> s.getHeureDebut() != null && s.getHeureDebut().isAfter(now))
            .collect(Collectors.toList());

        request.setAttribute("availableYears", availableYears);
        request.setAttribute("filterMonth", targetMonth);
        request.setAttribute("filterYear", targetYear);

        request.setAttribute("presencesParMois", presencesParMois);
        request.setAttribute("presences", presences); // Keep for backwards compatibility or easy checks
        request.setAttribute("declarations", declarations);
        request.setAttribute("seancesAVenir", seancesAVenir);
        request.getRequestDispatcher("/WEB-INF/jsp/justificatif.jsp").forward(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        HttpSession httpSession = request.getSession(false);
        if (httpSession == null || httpSession.getAttribute("user") == null) {
            response.sendRedirect(request.getContextPath() + "/connection");
            return;
        }
        User user = (User) httpSession.getAttribute("user");
        String action = request.getParameter("action");

        if ("demande".equals(action)) {
            // Date-range declaration (Story 27)
            handleDemandePeriode(request, user);

        } else if ("demande_seance".equals(action)) {
            // Specific-seance declaration (Story 26)
            handleDemandeSeance(request, user);

        } else {
            // Upload justificatif for an existing absence
            handleUploadJustificatif(request, user);
        }

        response.sendRedirect(request.getContextPath() + "/justificatif");
    }

    // ── Story 27 : demande sur une plage de dates ─────────────────────────────

    private void handleDemandePeriode(HttpServletRequest request, User user) throws IOException, ServletException {
        String dateDebutStr = request.getParameter("dateDebut");
        String dateFinStr   = request.getParameter("dateFin");
        String motif        = request.getParameter("motif");
        if (dateDebutStr == null || dateDebutStr.isEmpty() || dateFinStr == null || dateFinStr.isEmpty()) return;

        LocalDateTime dateDebut = LocalDateTime.parse(dateDebutStr);
        LocalDateTime dateFin   = LocalDateTime.parse(dateFinStr);

        byte[] bytes = null; String nomFichier = null;
        Part filePart = request.getPart("fichierPdf");
        if (filePart != null && filePart.getSize() > 0) {
            bytes = readBytes(filePart.getInputStream());
            nomFichier = filePart.getSubmittedFileName();
            if (nomFichier == null || nomFichier.isEmpty()) nomFichier = "justificatif.pdf";
        }
        Justificatif j = new Justificatif(user, dateDebut, dateFin,
            (motif != null && !motif.trim().isEmpty()) ? motif.trim() : null, bytes, nomFichier);
        justificatifDao.create(j);
    }

    // ── Story 26 : demande pour une séance précise ────────────────────────────

    private void handleDemandeSeance(HttpServletRequest request, User user) throws IOException, ServletException {
        String idSeanceStr = request.getParameter("idSeance");
        String motif       = request.getParameter("motif");
        if (idSeanceStr == null || idSeanceStr.isEmpty()) return;

        Seance seance = seanceDao.read(Integer.parseInt(idSeanceStr));
        if (seance == null || seance.getHeureDebut() == null) return;

        byte[] bytes = null; String nomFichier = null;
        Part filePart = request.getPart("fichierPdf");
        if (filePart != null && filePart.getSize() > 0) {
            bytes = readBytes(filePart.getInputStream());
            nomFichier = filePart.getSubmittedFileName();
            if (nomFichier == null || nomFichier.isEmpty()) nomFichier = "justificatif.pdf";
        }

        LocalDateTime fin = seance.getHeureFin() != null
                ? seance.getHeureFin() : seance.getHeureDebut().plusHours(2);
        String motifTrimmed = (motif != null && !motif.trim().isEmpty()) ? motif.trim() : null;

        Justificatif j = new Justificatif(user, seance.getHeureDebut(), fin, motifTrimmed, bytes, nomFichier);
        justificatifDao.create(j);

        // Story 26 : notifier l'enseignant de la séance
        if (seance.getEnseignant() != null && seance.getEnseignant().getMail() != null) {
            try {
                new EmailService().sendDemandeNotifMail(
                    seance.getEnseignant().getMail(),
                    seance.getEnseignant().getPrenom(),
                    user.getPrenom(), user.getNom(),
                    (seance.getCours() == null ? "" : seance.getCours().getNomCours()),
                    seance.getHeureDebut().toString(),
                    motifTrimmed != null ? motifTrimmed : "Aucun motif fourni"
                );
            } catch (Exception ignored) {}
        }
    }

    // ── Upload PDF pour une absence existante ─────────────────────────────────

    private void handleUploadJustificatif(HttpServletRequest request, User user) throws IOException, ServletException {
        String idPresenceStr = request.getParameter("idPresence");
        if (idPresenceStr == null) return;

        int idPresence = Integer.parseInt(idPresenceStr);
        Presence presence = presenceDao.read(idPresence);
        if (presence == null || presence.getEtudiant().getId() != user.getId()) return;

        Part filePart = request.getPart("fichierPdf");
        if (filePart == null || filePart.getSize() == 0) return;

        if (presence.getJustificatif() != null
                && presence.getJustificatif().getValidation() != StatutValidation.REFUSE) return;

        byte[] bytes = readBytes(filePart.getInputStream());
        String nomFichier = filePart.getSubmittedFileName();
        if (nomFichier == null || nomFichier.isEmpty()) nomFichier = "justificatif.pdf";

        if (presence.getJustificatif() != null) {
            int oldId = presence.getJustificatif().getIdJustificatif();
            presence.setJustificatif(null);
            presenceDao.update(presence);
            justificatifDao.delete(oldId);
        }

        Justificatif j = new Justificatif(nomFichier, bytes, LocalDateTime.now(), user);
        justificatifDao.create(j);
        presence.setJustificatif(j);
        presenceDao.update(presence);
    }

    private byte[] readBytes(InputStream is) throws IOException {
        ByteArrayOutputStream baos = new ByteArrayOutputStream();
        byte[] buf = new byte[8192]; int len;
        while ((len = is.read(buf)) != -1) baos.write(buf, 0, len);
        return baos.toByteArray();
    }
}
```

---

## `src/main/java/miage/controler/JustificatifPdfServlet.java`
<a id="srcmainjavamiagecontrolerjustificatifpdfservletjava"></a>

```java
package miage.controler;

import java.io.IOException;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;
import miage.dao.JustificatifDao;
import miage.metier.Justificatif;
import miage.metier.Role;
import miage.metier.User;

@WebServlet(name = "JustificatifPdf", urlPatterns = "/justificatif-pdf")
public class JustificatifPdfServlet extends HttpServlet {

    private final JustificatifDao justificatifDao = new JustificatifDao();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        HttpSession session = request.getSession(false);
        if (session == null || session.getAttribute("user") == null) {
            response.sendRedirect(request.getContextPath() + "/connection");
            return;
        }
        User user = (User) session.getAttribute("user");

        String idParam = request.getParameter("id");
        if (idParam == null) {
            response.sendError(HttpServletResponse.SC_BAD_REQUEST);
            return;
        }

        int id = Integer.parseInt(idParam);
        Justificatif j = justificatifDao.read(id);
        if (j == null) {
            response.sendError(HttpServletResponse.SC_NOT_FOUND);
            return;
        }

        boolean isStaff = user.getRole() == Role.SCOLARITE || user.getRole() == Role.ADMIN;
        boolean isOwner = j.getEtudiant().getId() == user.getId();
        if (!isStaff && !isOwner) {
            response.sendError(HttpServletResponse.SC_FORBIDDEN);
            return;
        }

        if (j.getFichierPdf() == null) {
            response.sendError(HttpServletResponse.SC_NOT_FOUND, "Aucun fichier joint à ce justificatif.");
            return;
        }
        String filename = j.getNomFichier() != null ? j.getNomFichier() : "justificatif.pdf";
        response.setContentType("application/pdf");
        response.setHeader("Content-Disposition", "inline; filename=\"" + filename + "\"");
        response.setContentLength(j.getFichierPdf().length);
        response.getOutputStream().write(j.getFichierPdf());
    }
}
```

---

## `src/main/java/miage/controler/ListingFormController.java`
<a id="srcmainjavamiagecontrolerlistingformcontrollerjava"></a>

```java
package miage.controler;

import java.io.IOException;
import java.util.List;
import java.util.stream.Collectors;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import miage.dao.SeanceDao;
import miage.dao.UserDao;
import miage.metier.Role;
import miage.metier.Seance;
import miage.metier.User;

@WebServlet(name = "ListingFormController", urlPatterns = "/scolarite/listing")
public class ListingFormController extends HttpServlet {

    private final UserDao userDao = new UserDao();
    private final SeanceDao seanceDao = new SeanceDao();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        
        User user = (User) request.getSession().getAttribute("user");
        if (user == null || user.getRole() != Role.SCOLARITE) {
            response.sendError(HttpServletResponse.SC_FORBIDDEN, "Accès réservé à la scolarité.");
            return;
        }

        List<User> students = userDao.list().stream()
                .filter(u -> u.getRole() == Role.ELEVEFI || u.getRole() == Role.ELEVEFA)
                .collect(Collectors.toList());
        
        List<String> cours = seanceDao.list().stream()
                // 1. Sécurité : On ne garde que les séances qui ont un cours
                .filter(s -> s.getCours() != null)
                // 2. Mapping : On applique la fonction en spécifiant le type de retour attendu (String)
                .<String>map(s -> s.getCours().getNomCours())
                // 3. Nettoyage : On vire les chaînes nulles ou vides
                .filter(name -> name != null && !name.trim().isEmpty())
                .distinct()
                .sorted()
                .collect(Collectors.toList());

        request.setAttribute("etudiants", students);
        request.setAttribute("cours", cours);

        this.getServletContext().getRequestDispatcher("/WEB-INF/jsp/pdfForm.jsp").forward(request, response);
    }
}
```

---

## `src/main/java/miage/controler/PdfListingController.java`
<a id="srcmainjavamiagecontrolerpdflistingcontrollerjava"></a>

```java
package miage.controler;

import java.io.IOException;
import java.time.LocalDateTime;
import java.time.format.DateTimeFormatter;
import java.util.List;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import com.itextpdf.text.Document;
import com.itextpdf.text.Element;
import com.itextpdf.text.Font;
import com.itextpdf.text.FontFactory;
import com.itextpdf.text.Paragraph;
import com.itextpdf.text.Phrase;
import com.itextpdf.text.pdf.PdfPCell;
import com.itextpdf.text.pdf.PdfPTable;
import com.itextpdf.text.pdf.PdfWriter;

import miage.dao.PresenceDao;
import miage.metier.Cours;
import miage.metier.Presence;
import miage.metier.Role;
import miage.metier.Seance;
import miage.metier.User;

@WebServlet(name = "ListingPdf", urlPatterns = "/scolarite/listing-pdf")
public class PdfListingController extends HttpServlet {

    private final PresenceDao presenceDao = new PresenceDao();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        
        User user = (User) request.getSession().getAttribute("user");
        if (user == null || user.getRole() != Role.SCOLARITE) {
            response.sendError(HttpServletResponse.SC_FORBIDDEN, "Accès réservé à la scolarité.");
            return;
        }

        int year;
        int month;
        try {
            year  = Integer.parseInt(request.getParameter("year"));
            month = Integer.parseInt(request.getParameter("month"));
        } catch (Exception e) {
            year  = LocalDateTime.now().getYear();
            month = LocalDateTime.now().getMonthValue();
        }

        response.setContentType("application/pdf");
        response.setHeader("Content-Disposition",
            "attachment; filename=\"listing_presence_alternants_" + year + "_" + String.format("%02d", month) + ".pdf\"");

        try {
            Document document = new Document();
            PdfWriter.getInstance(document, response.getOutputStream());
            document.open();

            Font titleFont = FontFactory.getFont(FontFactory.HELVETICA_BOLD, 16);
            Paragraph title = new Paragraph(
                "Listing mensuel de présence des alternants (FCV2A) - "
                + String.format("%02d", month) + "/" + year, titleFont);
            title.setAlignment(Element.ALIGN_CENTER);
            title.setSpacingAfter(20);
            document.add(title);

            List<Presence> presences = presenceDao.listByRoleAndMonth(Role.ELEVEFA, year, month);

            if (presences.isEmpty()) {
                document.add(new Paragraph("Aucune présence enregistrée pour les alternants ce mois-ci."));
            } else {
                PdfPTable table = new PdfPTable(6);
                table.setWidthPercentage(100);
                table.setWidths(new float[]{2f, 2f, 2f, 2f, 2f, 2f});

                String[] headers = {"Nom", "Prénom", "Cours", "Date", "Statut", "Annotation"};
                Font headerFont = FontFactory.getFont(FontFactory.HELVETICA_BOLD, 12);
                for (String header : headers) {
                    PdfPCell cell = new PdfPCell(new Phrase(header, headerFont));
                    cell.setHorizontalAlignment(Element.ALIGN_CENTER);
                    table.addCell(cell);
                }

                DateTimeFormatter dtf = DateTimeFormatter.ofPattern("dd/MM/yyyy HH:mm");
                Font rowFont = FontFactory.getFont(FontFactory.HELVETICA, 11);

                for (Presence p : presences) {
                	Seance seance = p.getSeance();
                	String nomCours = "";
                	
                	if (seance != null) {
                		Cours coursComplet = seance.getCours();
                		
                		if (coursComplet != null) {
                			nomCours = coursComplet.getNomCours();
                		}
                	}
                	

                    table.addCell(new Phrase(p.getEtudiant().getNom(), rowFont));
                    table.addCell(new Phrase(p.getEtudiant().getPrenom(), rowFont));
                    table.addCell(new Phrase(nomCours, rowFont));
                    table.addCell(new Phrase(p.getSeance().getHeureDebut().format(dtf), rowFont));
                    table.addCell(new Phrase(p.getStatut() != null ? p.getStatut().toString() : "", rowFont));
                    table.addCell(new Phrase(p.getAnnotation() != null ? p.getAnnotation() : "", rowFont));
                }

                document.add(table);
            }

            document.close();
        } catch (Exception e) {
            e.printStackTrace();
            throw new ServletException("Erreur lors de la génération du PDF", e);
        }
    }
}
```

---

## `src/main/java/miage/controler/ResetPasswordController.java`
<a id="srcmainjavamiagecontrolerresetpasswordcontrollerjava"></a>

```java
package miage.controler;

import java.io.IOException;
import java.time.LocalDateTime;

import javax.servlet.RequestDispatcher;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import miage.dao.TokenDao;
import miage.dao.UserDao;
import miage.metier.PasswordResetToken;
import miage.metier.User;
import miage.utils.Hash;

@WebServlet(name = "ResetPassword", urlPatterns = "/reset-password")
public class ResetPasswordController extends HttpServlet {
	private UserDao userDao = new UserDao();
    private TokenDao tokenDao = new TokenDao();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
    	
    	String token = request.getParameter("token");
    	PasswordResetToken resetToken = tokenDao.findByToken(token);

    	if (resetToken == null || resetToken.isUsed() 
    	        || resetToken.getExpiresAt().isBefore(LocalDateTime.now())) {
    	    request.setAttribute("error", "Lien invalide ou expiré.");
    	    request.getRequestDispatcher("/WEB-INF/jsp/error.jsp").forward(request, response);
    	    return;
    	}

    	request.setAttribute("token", token);
    	
    	// New password 
        RequestDispatcher dispatcher = request.getRequestDispatcher("/WEB-INF/jsp/new-password.jsp");
        dispatcher.forward(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        
        // 1. Retrieve data from the form
        String password = request.getParameter("password");
        String confirmPassword = request.getParameter("confirmPassword");

        // 2. Basic UI validation
        if (password == null || confirmPassword == null || password.length() < 8) {
            request.setAttribute("error", "Password must be at least 8 characters long.");
            RequestDispatcher dispatcher = request.getRequestDispatcher("/WEB-INF/jsp/new-password.jsp");
            dispatcher.forward(request, response);
            return;
        }

        if (!password.equals(confirmPassword)) {
            request.setAttribute("error", "Passwords do not match. Please try again.");
            RequestDispatcher dispatcher = request.getRequestDispatcher("/WEB-INF/jsp/new-password.jsp");
            dispatcher.forward(request, response);
            return;
        }
        
        // ---------- Token Verification ----------
        String token   = request.getParameter("token");

        PasswordResetToken resetToken = tokenDao.findByToken(token);

        if (resetToken == null || resetToken.isUsed()
                || resetToken.getExpiresAt().isBefore(LocalDateTime.now())) {
            response.sendRedirect("/error.jsp");
            return;
        }

        User user = resetToken.getUser();
        user.setMdp(Hash.hash(password));
        userDao.update(user);

        resetToken.setUsed(true); // token invalid
        tokenDao.update(resetToken);
        
        response.setContentType("text/html");
        response.getWriter().write(
            "<h3>Mot de passe modifié!</h3>"
        );
    }
}
```

---

## `src/main/java/miage/controler/SeanceController.java`
<a id="srcmainjavamiagecontrolerseancecontrollerjava"></a>

```java
package miage.controler;

import java.io.IOException;
import java.time.LocalDateTime;
import java.time.format.DateTimeFormatter;
import java.util.List;
import java.util.Set;
import java.util.stream.Collectors;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

import org.hibernate.Session;

import miage.dao.ClasseDao;
import miage.dao.CoursDao;
import miage.dao.GroupeDao;
import miage.dao.HibernateUtil;
import miage.dao.SeanceDao;
import miage.metier.Classe;
import miage.metier.Cours;
import miage.metier.Groupe;
import miage.metier.Role;
import miage.metier.Seance;
import miage.metier.User;

@WebServlet(name = "Seance", urlPatterns = "/seances")
public class SeanceController extends HttpServlet {

    private static final DateTimeFormatter FMT = DateTimeFormatter.ofPattern("yyyy-MM-dd'T'HH:mm");

    private final SeanceDao seanceDao = new SeanceDao();
    private final ClasseDao classeDao = new ClasseDao();
    private final GroupeDao groupeDao = new GroupeDao();
    private final CoursDao coursDao = new CoursDao();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        User user = authenticated(request, response);
        if (user == null) return;

        // L'étudiant n'a pas accès à la liste globale des séances
        if (isEleve(user)) {
            response.sendRedirect(request.getContextPath() + "/home");
            return;
        }

        boolean readOnly = user.getRole() == Role.SCOLARITE;
        request.setAttribute("readOnly", readOnly);

        List<Seance> seancesAffichees;
        List<Cours> coursAffiches = coursDao.list();

        // Filtrage spécifique pour l'enseignant (ne voit que ses propres séances et cours)
        if (user.getRole() == Role.ENSEIGNANT) {
            seancesAffichees = seanceDao.list().stream()
                .filter(s -> s.getEnseignant() != null && s.getEnseignant().getId() == user.getId())
                .collect(Collectors.toList());
            
            // Isoler les IDs des cours liés à ses séances pour filtrer le menu déroulant des cours
            Set<Integer> mesCoursIds = seancesAffichees.stream()
                .filter(s -> s.getCours() != null)
                .map(s -> s.getCours().getIdCours())
                .collect(Collectors.toSet());
                
            coursAffiches = coursAffiches.stream()
                .filter(c -> mesCoursIds.contains(c.getIdCours()))
                .collect(Collectors.toList());
        } else {
            seancesAffichees = seanceDao.list();
        }

        request.setAttribute("seances", seancesAffichees);
        request.setAttribute("classes", classeDao.list());
        request.setAttribute("groupes", groupeDao.list());
        request.setAttribute("utilisateurs", listUsers());
        request.setAttribute("cours", coursAffiches);
        
        request.getRequestDispatcher("/WEB-INF/jsp/seances.jsp").forward(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        User user = authenticated(request, response);
        if (user == null) return;

        if (user.getRole() != Role.ADMIN && user.getRole() != Role.ENSEIGNANT) {
            response.sendRedirect(request.getContextPath() + "/seances");
            return;
        }

        String action = request.getParameter("action");

        if ("create".equals(action)) {
            Seance s = new Seance();
            s.setHeureDebut(parseDateTime(request.getParameter("heureDebut")));
            s.setHeureFin(parseDateTime(request.getParameter("heureFin")));

            String idEnseignant = request.getParameter("idEnseignant");
            if (idEnseignant != null && !idEnseignant.isEmpty())
                s.setEnseignant(getUser(Integer.parseInt(idEnseignant)));

            String idCours = request.getParameter("idCours");
            if (idCours != null && !idCours.isEmpty()) {
                Cours c = coursDao.read(Integer.parseInt(idCours));
                if (c != null) s.setCours(c);
            }
            
            if (s.getCours() == null) {
                response.sendRedirect(request.getContextPath() + "/seances");
                return;
            }

            String[] idClasses = request.getParameterValues("idClasses");
            if (idClasses != null) {
                for (String id : idClasses) {
                    if (!id.isEmpty()) {
                        Classe c = classeDao.read(Integer.parseInt(id));
                        if (c != null) s.getClasses().add(c);
                    }
                }
            }

            String[] idGroupes = request.getParameterValues("idGroupes");
            if (idGroupes != null) {
                for (String id : idGroupes) {
                    if (!id.isEmpty()) {
                        Groupe g = groupeDao.read(Integer.parseInt(id));
                        if (g != null) {
                            s.getGroupes().add(g);
                            if (g.getClasse() != null) s.getClasses().add(g.getClasse());
                        }
                    }
                }
            }
            seanceDao.create(s);

        } else if ("delete".equals(action)) {
            seanceDao.delete(Integer.parseInt(request.getParameter("id")));
        }

        response.sendRedirect(request.getContextPath() + "/seances");
    }

    private LocalDateTime parseDateTime(String v) {
        if (v == null || v.isEmpty()) return null;
        return LocalDateTime.parse(v.length() == 16 ? v : v.substring(0, 16), FMT);
    }

    private List<User> listUsers() {
        try (Session session = HibernateUtil.getSessionFactory().getCurrentSession()) {
            session.beginTransaction();
            List<User> r = session.createQuery("FROM User", User.class).list();
            session.getTransaction().commit();
            return r;
        }
    }

    private User getUser(int id) {
        try (Session session = HibernateUtil.getSessionFactory().getCurrentSession()) {
            session.beginTransaction();
            User u = session.get(User.class, id);
            session.getTransaction().commit();
            return u;
        }
    }

    private User authenticated(HttpServletRequest req, HttpServletResponse res) throws IOException {
        HttpSession s = req.getSession(false);
        if (s == null || s.getAttribute("user") == null) {
            res.sendRedirect(req.getContextPath() + "/connection");
            return null;
        }
        return (User) s.getAttribute("user");
    }

    private boolean isEleve(User u) {
        return u.getRole() == Role.ELEVEFI || u.getRole() == Role.ELEVEFA;
    }
}
```

---

## `src/main/java/miage/controler/UserConnectionController.java`
<a id="srcmainjavamiagecontroleruserconnectioncontrollerjava"></a>

```java
package miage.controler;

import java.io.IOException;
import javax.servlet.RequestDispatcher;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

import miage.dao.UserDao;
import miage.metier.User;
import miage.utils.Hash;

@WebServlet(
		name = "UserConnection", 
		urlPatterns = "/connection")
public class UserConnectionController extends HttpServlet {
	private final String CONNEXION_FORM = "/WEB-INF/jsp/connectionForm.jsp";
	private final String ACCUEIL = "/WEB-INF/jsp/index.jsp";
	
	private final UserDao userDao = new UserDao();
	 
	 @Override
	protected void doGet(HttpServletRequest request, HttpServletResponse response) 
			throws ServletException, IOException {
		 HttpSession s = request.getSession(true);
		 User u = (User) s.getAttribute("user");
		 
		 if (u == null) {
			 RequestDispatcher dispatcher = request.getRequestDispatcher(CONNEXION_FORM);
			 dispatcher.forward(request, response);
		 } else {
			 response.sendRedirect(request.getContextPath() + "/home");
		 }
	}
 
	@Override
	protected void doPost(HttpServletRequest request, HttpServletResponse response) 
			throws ServletException, IOException {
		
		String email = request.getParameter("email");
		String pwd = request.getParameter("pwd");
		String wrongMessage = "Informations incorrectes : email et/ou mot de passe incorrects";
		
		String hashedPwd = Hash.hash(pwd);
		HttpSession s = request.getSession(true);
		
		User u = userDao.getByEmail(email);
		
		
		if (u == null) {
			s.setAttribute("error_msg", wrongMessage);
			request.getRequestDispatcher(CONNEXION_FORM).forward(request, response);
			return;
		} 
		
		if (!u.getMdp().equals(hashedPwd)) {
			s.setAttribute("error_msg", wrongMessage);
			request.getRequestDispatcher(CONNEXION_FORM).forward(request, response);
			return;
		} 
			
		s.removeAttribute("error_msg");
		s.setAttribute("user", u);
		
		response.sendRedirect(request.getContextPath() + "/home");
	}
}
```

---

## `src/main/java/miage/controler/UserController.java`
<a id="srcmainjavamiagecontrolerusercontrollerjava"></a>

```java
package miage.controler;

import java.io.IOException;
import java.sql.Date;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

import miage.dao.UserDao;
import miage.metier.Role;
import miage.metier.User;
import miage.utils.Hash;

@WebServlet(name = "Utilisateurs", urlPatterns = "/utilisateurs")
public class UserController extends HttpServlet {

    private final UserDao userDao = new UserDao();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
    	
		 HttpSession s = request.getSession(true);
		 User u = (User) s.getAttribute("user");
        
		 if (u == null || u.getRole() != Role.ADMIN) {
            request.getRequestDispatcher("/WEB-INF/jsp/unauthorized.jsp").forward(request, response);
            return;
        }
        // Can only access if adm!n
        request.setAttribute("utilisateurs", userDao.list());
        request.setAttribute("roles", Role.values());
        request.getRequestDispatcher("/WEB-INF/jsp/utilisateurs.jsp").forward(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        String action = request.getParameter("action");

        if ("create".equals(action)) {
            String prenom = request.getParameter("prenom");
            String nom    = request.getParameter("nom");
            String mail   = request.getParameter("mail");
            String mdp    = request.getParameter("mdp");
            String dateStr = request.getParameter("dateNaissance");
            String roleStr = request.getParameter("role");

            User u = new User(prenom, nom, mail, null,
                    (mdp != null && !mdp.isEmpty()) ? mdp : "changeme",
                    (dateStr != null && !dateStr.isEmpty()) ? Date.valueOf(dateStr) : Date.valueOf("2000-01-01"));
            if (roleStr != null && !roleStr.isEmpty()) {
                u.setRole(Role.valueOf(roleStr));
            }
            userDao.create(u);

        } else if ("edit".equals(action)) {
            int id = Integer.parseInt(request.getParameter("id"));
            User u = userDao.read(id);
            if (u != null) {
                u.setPrenom(request.getParameter("prenom"));
                u.setNom(request.getParameter("nom"));
                u.setMail(request.getParameter("mail"));
                String roleStr = request.getParameter("role");
                u.setRole((roleStr != null && !roleStr.isEmpty()) ? Role.valueOf(roleStr) : null);
                String mdp = request.getParameter("mdp");
                if (mdp != null && !mdp.isEmpty()) {
                    u.setMdp(Hash.hash(mdp));
                }
                userDao.update(u);
            }

        } else if ("delete".equals(action)) {
            int id = Integer.parseInt(request.getParameter("id"));
            userDao.delete(id);
        }

        response.sendRedirect(request.getContextPath() + "/utilisateurs");
    }
}
```

---

## `src/main/java/miage/controler/UserDeconnectionController.java`
<a id="srcmainjavamiagecontroleruserdeconnectioncontrollerjava"></a>

```java
package miage.controler;

import java.io.IOException;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

@WebServlet(
		name = "UserDeconnection", 
		urlPatterns = "/deconnection")

public class UserDeconnectionController extends HttpServlet {	
	 
	 @Override
	protected void doGet(HttpServletRequest request, HttpServletResponse response) 
			throws ServletException, IOException {
		 
		 HttpSession s = request.getSession(false);
		 
		 if (s != null) {
			 s.invalidate();
		 }
		 
		 response.sendRedirect(request.getContextPath()+"/home");
		 
	 }
 
	@Override
	protected void doPost(HttpServletRequest request, HttpServletResponse response) 
			throws ServletException, IOException {
		
		doGet(request,response);
		
	}
	
}
```

---

## `src/main/java/miage/controler/UserPhotoServlet.java`
<a id="srcmainjavamiagecontroleruserphotoservletjava"></a>

```java
package miage.controler;

import java.io.IOException;
import java.io.OutputStream;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

import miage.dao.UserDao;
import miage.metier.User;

@WebServlet(
		name = "UserPhotoServlet",
		urlPatterns = "/userPhoto")
public class UserPhotoServlet extends HttpServlet {
	
	private final UserDao userDao = new UserDao();
	
	@Override
	protected void doGet(HttpServletRequest request, HttpServletResponse response) 
			throws ServletException, IOException {
	
		User user = null;
		
		String idUser = request.getParameter("idUser");
		if (idUser != null) {
			user = userDao.getUser(Integer.parseInt(idUser));
		} else {
			HttpSession session = request.getSession();
			user = (User) session.getAttribute("user");
		}
		
		if (user != null && user.getPhoto() != null && user.getPhoto().length > 0) {
			response.setContentType("image/jpeg");
			response.setContentLength(user.getPhoto().length);
			
			try (OutputStream out = response.getOutputStream()) {
				out.write(user.getPhoto());
				out.flush();
			}
		} else {
			response.sendError(HttpServletResponse.SC_NOT_FOUND, "Photo non disponible");
		}
	}
}
```

---

## `src/main/java/miage/controler/UserProfileController.java`
<a id="srcmainjavamiagecontroleruserprofilecontrollerjava"></a>

```java
package miage.controler;

import java.awt.Graphics2D;
import java.awt.image.BufferedImage;
import java.io.ByteArrayInputStream;
import java.io.ByteArrayOutputStream;
import java.io.IOException;
import java.io.InputStream;
import java.sql.Date;

import javax.imageio.ImageIO;
import javax.servlet.RequestDispatcher;
import javax.servlet.ServletException;
import javax.servlet.annotation.MultipartConfig;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;
import javax.servlet.http.Part;

import miage.dao.UserDao;
import miage.metier.User;
import miage.service.EmailService;
import miage.utils.Hash;

@WebServlet(
		name = "UserProfile", 
		urlPatterns = "/profil")
@MultipartConfig(maxFileSize = 16177215)
public class UserProfileController extends HttpServlet {

	private final UserDao userDao = new UserDao();

	@Override
	protected void doGet(HttpServletRequest request, HttpServletResponse response) 
			throws ServletException, IOException {
		
		HttpSession session = request.getSession();
		User user = (User) session.getAttribute("user");
		
		if (user == null) {
			response.sendRedirect(request.getContextPath() + "/connection");
			return;
		}
		
		request.setAttribute("user", user);
		
		RequestDispatcher dispatcher = request.getRequestDispatcher("/WEB-INF/jsp/userProfile.jsp");
		dispatcher.forward(request, response);
	}

	@Override
	protected void doPost(HttpServletRequest request, HttpServletResponse response)
			throws ServletException, IOException {
		
		HttpSession session = request.getSession();
		User user = (User) session.getAttribute("user");
		
		if (user == null) {
			response.sendRedirect(request.getContextPath() + "/connection");
			return;
		}

		String action = request.getParameter("action");
		
		if ("update".equals(action)) {
			String prenom = request.getParameter("prenom");
			String nom = request.getParameter("nom");
			String mail = request.getParameter("mail");
			String dateStr = request.getParameter("dateNaissance");
			String newPassword = request.getParameter("newPassword");
			String confirmPassword = request.getParameter("confirmPassword");

			User persistedUser = userDao.getByEmail(user.getMail());
			if (persistedUser == null) {
				session.removeAttribute("user");
				response.sendRedirect(request.getContextPath() + "/connection");
				return;
			}

			String errorMessage = null;

			if (mail == null || mail.isEmpty() || !EmailService.isAValidEmail(mail)) {
				errorMessage = "L'email est invalide !";
			} else {
				User existingUser = userDao.getByEmail(mail);
				if (existingUser != null && existingUser.getId() != persistedUser.getId()) {
					errorMessage = "L'utilisateur existe déjà !";
				}
			}

if (errorMessage == null && newPassword != null && !newPassword.isEmpty()) {
			if (newPassword.length() < 8) {
				errorMessage = "Le mot de passe doit faire 8 caractères !";
			} else if (confirmPassword == null || !newPassword.equals(confirmPassword)) {
				errorMessage = "Les deux mots de passe ne correspondent pas !";
				}
			}

			if (errorMessage != null) {
				request.setAttribute("user", persistedUser);
				request.setAttribute("error_msg", errorMessage);
				RequestDispatcher dispatcher = request.getRequestDispatcher("/WEB-INF/jsp/userProfile.jsp");
				dispatcher.forward(request, response);
				return;
			}

			persistedUser.setPrenom(prenom);
			persistedUser.setNom(nom);
			persistedUser.setMail(mail);

			if (dateStr != null && !dateStr.isEmpty()) {
				persistedUser.setDateNaissance(Date.valueOf(dateStr));
			}

			if (newPassword != null && !newPassword.isEmpty()) {
				persistedUser.setMdp(Hash.hash(newPassword));
			}

			try {
				Part photoPart = request.getPart("photo");
				if (photoPart != null && photoPart.getSize() > 0) {
					InputStream fileStream = photoPart.getInputStream();
					byte[] photoBytes = new byte[(int) photoPart.getSize()];
					fileStream.read(photoBytes);
					fileStream.close();
					byte[] compressedPhoto = compressImage(photoBytes);
					persistedUser.setPhoto(compressedPhoto);
				}
			} catch (Exception e) {
				
			}

			userDao.update(persistedUser);
			session.setAttribute("user", persistedUser);
		}

		response.sendRedirect(request.getContextPath() + "/profil");
	}

	private byte[] compressImage(byte[] imageData) {
		try {
			BufferedImage img = ImageIO.read(new ByteArrayInputStream(imageData));
			if (img == null) return imageData;

			int w = img.getWidth(), h = img.getHeight();
			int side = Math.min(w, h);
			int x0 = (w - side) / 2, y0 = (h - side) / 2;
			BufferedImage cropped = img.getSubimage(x0, y0, side, side);

			BufferedImage resized = new BufferedImage(150, 150, BufferedImage.TYPE_INT_RGB);
			Graphics2D g2d = resized.createGraphics();
			g2d.setRenderingHint(java.awt.RenderingHints.KEY_INTERPOLATION,
					java.awt.RenderingHints.VALUE_INTERPOLATION_BICUBIC);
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
```

---

## `src/main/java/miage/controler/UserRegistrationController.java`
<a id="srcmainjavamiagecontroleruserregistrationcontrollerjava"></a>

```java
package miage.controler;

import java.awt.Graphics2D;
import java.awt.image.BufferedImage;
import java.io.ByteArrayInputStream;
import java.io.ByteArrayOutputStream;
import java.io.IOException;
import java.io.InputStream;
import java.sql.Date;

import javax.imageio.ImageIO;
import javax.servlet.RequestDispatcher;
import javax.servlet.ServletException;
import javax.servlet.annotation.MultipartConfig;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;
import javax.servlet.http.Part;

import miage.dao.UserDao;
import miage.metier.User;
import miage.service.EmailService;

@WebServlet(
		name = "UserRegistration", 
		urlPatterns = "/registration")
@MultipartConfig(maxFileSize = 16177215)
public class UserRegistrationController extends HttpServlet {
	private final String REGISTRATION_FORM = "/WEB-INF/jsp/createUserForm.jsp";
	private final UserDao userDao = new UserDao();
	 
	@Override
	protected void doGet(HttpServletRequest request, HttpServletResponse response) 
			throws ServletException, IOException {
		HttpSession s = request.getSession(true);
		User u = (User) s.getAttribute("user");
		
		if (u == null) {
			RequestDispatcher dispatcher = request.getRequestDispatcher(REGISTRATION_FORM);
			dispatcher.forward(request, response);
		} else {
			response.sendRedirect(request.getContextPath() + "/home");
		}
	}
 
	@Override
	protected void doPost(HttpServletRequest request, HttpServletResponse response) 
			throws ServletException, IOException {
		String wrongMessage = "";
		
		HttpSession s = request.getSession(true);
		
		String prenom = request.getParameter("prenom");
		String nom = request.getParameter("nom");
		String email = request.getParameter("email");
		String dateN = request.getParameter("birthdate");
		String pwd = request.getParameter("pwd");
		
		// Récupérer et compresser image
		byte[] picture = null;
		Part filePart = request.getPart("picture");
		if (filePart != null && filePart.getSize() > 0) {
			InputStream fileStream = filePart.getInputStream();
			byte[] originalPicture = new byte[(int) filePart.getSize()];
			fileStream.read(originalPicture);
			fileStream.close();
			picture = compressImage(originalPicture);
		}
		
		// Convert String to Date
		Date realDateN = Date.valueOf(dateN);
		
		// Create User
		User user = new User(prenom, nom, email, picture, pwd, realDateN);
		User existingUser = userDao.getByEmail(email);
		
		if (pwd.length() < 8) {
			wrongMessage = "Le mot de passe doit faire 8 caractères !";
		}
		
		if (!EmailService.isAValidEmail(email)) {
			wrongMessage = "L'email est invalide !";
		}
		
		if (existingUser != null) {
			wrongMessage = "L'utilisateur existe déjà !";
		}
		
		
		if (!wrongMessage.isEmpty()) {			
			s.setAttribute("error_msg", wrongMessage);
			request.getRequestDispatcher(REGISTRATION_FORM).forward(request, response);
			return;
		}
		
		userDao.create(user);
		s.setAttribute("user", user);
		response.sendRedirect(request.getContextPath() + "/home");
	}
	
	private byte[] compressImage(byte[] imageData) {
		try {
			BufferedImage img = ImageIO.read(new ByteArrayInputStream(imageData));
			if (img == null) return imageData;

			// Center-crop to the largest square, then scale to 150×150
			int w = img.getWidth(), h = img.getHeight();
			int side = Math.min(w, h);
			int x0 = (w - side) / 2, y0 = (h - side) / 2;
			BufferedImage cropped = img.getSubimage(x0, y0, side, side);

			BufferedImage resized = new BufferedImage(150, 150, BufferedImage.TYPE_INT_RGB);
			Graphics2D g2d = resized.createGraphics();
			g2d.setRenderingHint(java.awt.RenderingHints.KEY_INTERPOLATION,
					java.awt.RenderingHints.VALUE_INTERPOLATION_BICUBIC);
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
```

---

## `src/main/java/miage/dao/ClasseDao.java`
<a id="srcmainjavamiagedaoclassedaojava"></a>

```java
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
```

---

## `src/main/java/miage/dao/CoursDao.java`
<a id="srcmainjavamiagedaocoursdaojava"></a>

```java
package miage.dao;

import java.util.ArrayList;
import java.util.List;

import miage.metier.Cours;
import miage.metier.Seance;
import org.hibernate.Session;
import org.hibernate.Transaction;

public class CoursDao {

    public void create(Cours c) {
        try (Session session = HibernateUtil.getSessionFactory().getCurrentSession()) {
            Transaction t = session.beginTransaction();
            session.save(c);
            t.commit();
        }
    }

    public Cours read(int id) {
        try (Session session = HibernateUtil.getSessionFactory().getCurrentSession()) {
            session.beginTransaction();
            Cours obj = session.get(Cours.class, id);
            session.getTransaction().commit();
            return obj;
        }
    }

    public void update(Cours obj) {
        try (Session session = HibernateUtil.getSessionFactory().getCurrentSession()) {
            Transaction t = session.beginTransaction();
            session.merge(obj);
            t.commit();
        }
    }

    public void setAppelFait(int idSeance, boolean value) {
        try (Session session = HibernateUtil.getSessionFactory().getCurrentSession()) {
            Transaction t = session.beginTransaction();
            Seance s = session.get(Seance.class, idSeance);
            if (s != null) s.setAppelFait(value);
            t.commit();
        }
    }

    public void delete(int id) {
        try (Session session = HibernateUtil.getSessionFactory().getCurrentSession()) {
            Transaction t = session.beginTransaction();
            
            Cours cours = session.get(Cours.class, id);
            if (cours != null) {
                // 1. Pour chaque séance du cours, supprimer les présences d'abord
                for (Seance seance : cours.getSeances()) {
                    session.createQuery(
                        "DELETE FROM Presence p WHERE p.seance.idSeance = :idSeance"
                    ).setParameter("idSeance", seance.getIdSeance())
                     .executeUpdate();
                }
                
                // 2. Supprimer les séances du cours
                session.createQuery(
                    "DELETE FROM Seance s WHERE s.cours.idCours = :idCours"
                ).setParameter("idCours", id)
                 .executeUpdate();
                
                // 3. Supprimer le cours
                session.delete(cours);
            }
            
            t.commit();
        }
    }

    public List<Cours> list() {
        Session session = HibernateUtil.getSessionFactory().getCurrentSession();
        try {
            session.beginTransaction();

            List<Cours> ids = session.createQuery(
                "SELECT c FROM Cours c WHERE c.actif = true",
                Cours.class
            ).list();

            if (ids.isEmpty()) {
                session.getTransaction().commit();
                return new ArrayList<>();
            }

            List<Cours> result = session.createQuery(
                "SELECT DISTINCT c FROM Cours c LEFT JOIN FETCH c.seances WHERE c.idCours IN (:ids)",
                Cours.class
            )
            .setHint("hibernate.query.passDistinctThrough", false)
            .setParameter("ids", ids)
            .list();

            session.getTransaction().commit();
            return ids;
        } catch (Exception e) {
            if (session.getTransaction() != null && session.getTransaction().isActive()) {
                session.getTransaction().rollback();
            }
            throw e;
        }
    }   
    
    public List<Cours> listAll() {
        Session session = HibernateUtil.getSessionFactory().getCurrentSession();
        try {
            session.beginTransaction();

            List<Cours> ids = session.createQuery(
                "SELECT c FROM Cours c",
                Cours.class
            ).list();

            if (ids.isEmpty()) {
                session.getTransaction().commit();
                return new ArrayList<>();
            }

            List<Cours> result = session.createQuery(
                "SELECT DISTINCT c FROM Cours c LEFT JOIN FETCH c.seances WHERE c.idCours IN (:ids)",
                Cours.class
            )
            .setHint("hibernate.query.passDistinctThrough", false)
            .setParameter("ids", ids)
            .list();

            session.getTransaction().commit();
            return ids;
        } catch (Exception e) {
            if (session.getTransaction() != null && session.getTransaction().isActive()) {
                session.getTransaction().rollback();
            }
            throw e;
        }
    }    

    public void setActif(int id, boolean actif) {
        try (Session session = HibernateUtil.getSessionFactory().getCurrentSession()) {
            Transaction t = session.beginTransaction();
            Cours c = session.get(Cours.class, id);
            if (c != null) c.setActif(actif);
            t.commit();
        }
    }
}
```

---

## `src/main/java/miage/dao/GroupeDao.java`
<a id="srcmainjavamiagedaogroupedaojava"></a>

```java
package miage.dao;

import java.util.List;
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
                "SELECT g FROM Groupe g LEFT JOIN FETCH g.classe LEFT JOIN FETCH g.eleves",
                Groupe.class
            ).list();
            session.getTransaction().commit();
            return result;
        }
    }

    public List<Groupe> listByClasse(int idClasse) {
        try (Session session = HibernateUtil.getSessionFactory().getCurrentSession()) {
            session.beginTransaction();
            List<Groupe> result = session.createQuery(
                "SELECT g FROM Groupe g LEFT JOIN FETCH g.classe LEFT JOIN FETCH g.eleves WHERE g.classe.idClasse = :idClasse",
                Groupe.class
            ).setParameter("idClasse", idClasse).list();
            session.getTransaction().commit();
            return result;
        }
    }

    public void addEleve(int idGroupe, int idUser) {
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
}
```

---

## `src/main/java/miage/dao/HibernateUtil.java`
<a id="srcmainjavamiagedaohibernateutiljava"></a>

```java
package miage.dao;

import org.hibernate.HibernateException;
import org.hibernate.SessionFactory;
import org.hibernate.boot.registry.StandardServiceRegistryBuilder;
import org.hibernate.cfg.Configuration;
import org.hibernate.service.ServiceRegistry;

public class HibernateUtil {

    private static final SessionFactory SESSION_FACTORY;

    static {
        try {
            // Initialize the configuration object
            Configuration configuration = new Configuration();

            // Load properties and mappings from hibernate.cfg.xml
            configuration.configure("hibernate.cfg.xml");
            configuration.addAnnotatedClass(miage.metier.User.class);
            configuration.addAnnotatedClass(miage.metier.Classe.class);
            configuration.addAnnotatedClass(miage.metier.Cours.class);
            configuration.addAnnotatedClass(miage.metier.Seance.class);
            configuration.addAnnotatedClass(miage.metier.Groupe.class);
            configuration.addAnnotatedClass(miage.metier.PasswordResetToken.class);
            configuration.addAnnotatedClass(miage.metier.Justificatif.class);
            configuration.addAnnotatedClass(miage.metier.Presence.class);

            // Build the ServiceRegistry using the properties loaded from the XML
            ServiceRegistry serviceRegistry = new StandardServiceRegistryBuilder()
                    .applySettings(configuration.getProperties()).build();

            // Build the SessionFactory
            SESSION_FACTORY = configuration.buildSessionFactory(serviceRegistry);
            
            System.out.println("Hibernate SessionFactory successfully created from XML configuration");
        } catch (HibernateException ex) {
            System.err.println("Initial SessionFactory creation failed.\n" + ex);
            throw new ExceptionInInitializerError(ex);
        }
    }

    public static SessionFactory getSessionFactory() { 
        return SESSION_FACTORY; 
    }
}
```

---

## `src/main/java/miage/dao/JustificatifDao.java`
<a id="srcmainjavamiagedaojustificatifdaojava"></a>

```java
package miage.dao;

import java.util.List;
import miage.metier.Justificatif;
import miage.metier.StatutValidation;
import miage.metier.User;
import org.hibernate.Session;
import org.hibernate.Transaction;

public class JustificatifDao {

    public void create(Justificatif obj) {
        try (Session session = HibernateUtil.getSessionFactory().getCurrentSession()) {
            Transaction t = session.beginTransaction();
            session.save(obj);
            t.commit();
        }
    }

    public Justificatif read(int id) {
        try (Session session = HibernateUtil.getSessionFactory().getCurrentSession()) {
            session.beginTransaction();
            Justificatif obj = session.get(Justificatif.class, id);
            session.getTransaction().commit();
            return obj;
        }
    }

    public void update(Justificatif obj) {
        try (Session session = HibernateUtil.getSessionFactory().getCurrentSession()) {
            Transaction t = session.beginTransaction();
            session.merge(obj);
            t.commit();
        }
    }

    public void delete(int id) {
        try (Session session = HibernateUtil.getSessionFactory().getCurrentSession()) {
            Transaction t = session.beginTransaction();
            Justificatif obj = session.get(Justificatif.class, id);
            if (obj != null) session.delete(obj);
            t.commit();
        }
    }

    public List<Justificatif> list() {
        try (Session session = HibernateUtil.getSessionFactory().getCurrentSession()) {
            session.beginTransaction();
            List<Justificatif> result = session.createQuery(
                "SELECT j FROM Justificatif j LEFT JOIN FETCH j.etudiant",
                Justificatif.class
            ).list();
            session.getTransaction().commit();
            return result;
        }
    }

    public List<Justificatif> listByEtudiant(User etudiant) {
        try (Session session = HibernateUtil.getSessionFactory().getCurrentSession()) {
            session.beginTransaction();
            List<Justificatif> result = session.createQuery(
                "SELECT j FROM Justificatif j WHERE j.etudiant = :etudiant",
                Justificatif.class
            ).setParameter("etudiant", etudiant).list();
            session.getTransaction().commit();
            return result;
        }
    }

    public List<Justificatif> listByValidation(StatutValidation statut) {
        try (Session session = HibernateUtil.getSessionFactory().getCurrentSession()) {
            session.beginTransaction();
            List<Justificatif> result = session.createQuery(
                "SELECT j FROM Justificatif j LEFT JOIN FETCH j.etudiant WHERE j.validation = :statut",
                Justificatif.class
            ).setParameter("statut", statut).list();
            session.getTransaction().commit();
            return result;
        }
    }

    /** Declarations (date-range) for a specific student. */
    public List<Justificatif> listDeclarationsByEtudiant(User etudiant) {
        try (Session session = HibernateUtil.getSessionFactory().getCurrentSession()) {
            session.beginTransaction();
            List<Justificatif> result = session.createQuery(
                "SELECT j FROM Justificatif j WHERE j.etudiant = :etudiant AND j.dateDebut IS NOT NULL ORDER BY j.dateDebut DESC",
                Justificatif.class
            ).setParameter("etudiant", etudiant).list();
            session.getTransaction().commit();
            return result;
        }
    }

    /** All declarations (date-range), regardless of student or status. */
    public List<Justificatif> listAllDeclarations() {
        try (Session session = HibernateUtil.getSessionFactory().getCurrentSession()) {
            session.beginTransaction();
            List<Justificatif> result = session.createQuery(
                "SELECT j FROM Justificatif j LEFT JOIN FETCH j.etudiant WHERE j.dateDebut IS NOT NULL ORDER BY j.dateDepot DESC",
                Justificatif.class
            ).list();
            session.getTransaction().commit();
            return result;
        }
    }
}
```

---

## `src/main/java/miage/dao/PresenceDao.java`
<a id="srcmainjavamiagedaopresencedaojava"></a>

```java
package miage.dao;

import java.util.List;
import miage.metier.Presence;
import miage.metier.Seance;
import miage.metier.StatutValidation;
import miage.metier.User;
import org.hibernate.Session;
import org.hibernate.Transaction;

public class PresenceDao {

    public void create(Presence obj) {
        try (Session session = HibernateUtil.getSessionFactory().getCurrentSession()) {
            Transaction t = session.beginTransaction();
            session.save(obj);
            t.commit();
        }
    }

    public Presence read(int id) {
        try (Session session = HibernateUtil.getSessionFactory().getCurrentSession()) {
            session.beginTransaction();
            Presence obj = session.get(Presence.class, id);
            session.getTransaction().commit();
            return obj;
        }
    }

    public void update(Presence obj) {
        try (Session session = HibernateUtil.getSessionFactory().getCurrentSession()) {
            Transaction t = session.beginTransaction();
            session.merge(obj);
            t.commit();
        }
    }

    public void delete(int id) {
        try (Session session = HibernateUtil.getSessionFactory().getCurrentSession()) {
            Transaction t = session.beginTransaction();
            Presence obj = session.get(Presence.class, id);
            if (obj != null) session.delete(obj);
            t.commit();
        }
    }

    public List<Presence> list() {
        try (Session session = HibernateUtil.getSessionFactory().getCurrentSession()) {
            session.beginTransaction();
            List<Presence> result = session.createQuery(
                "SELECT DISTINCT p FROM Presence p LEFT JOIN FETCH p.etudiant LEFT JOIN FETCH p.seance LEFT JOIN FETCH p.justificatif",
                Presence.class
            ).list();
            session.getTransaction().commit();
            return result;
        }
    }

    public List<Presence> listBySeance(Seance seance) {
        try (Session session = HibernateUtil.getSessionFactory().getCurrentSession()) {
            session.beginTransaction();
            List<Presence> result = session.createQuery(
                "SELECT DISTINCT p FROM Presence p LEFT JOIN FETCH p.etudiant LEFT JOIN FETCH p.justificatif WHERE p.seance = :seance",
                Presence.class
            ).setParameter("seance", seance).list();
            session.getTransaction().commit();
            return result;
        }
    }

    public List<Presence> listByEtudiant(User etudiant) {
        try (Session session = HibernateUtil.getSessionFactory().getCurrentSession()) {
            session.beginTransaction();
            List<Presence> result = session.createQuery(
                "SELECT DISTINCT p FROM Presence p LEFT JOIN FETCH p.seance LEFT JOIN FETCH p.justificatif WHERE p.etudiant = :etudiant",
                Presence.class
            ).setParameter("etudiant", etudiant).list();
            session.getTransaction().commit();
            return result;
        }
    }

    public List<Presence> listByRoleAndMonth(miage.metier.Role role, int year, int month) {
        try (Session session = HibernateUtil.getSessionFactory().getCurrentSession()) {
            session.beginTransaction();
            List<Presence> result = session.createQuery(
                "SELECT DISTINCT p FROM Presence p LEFT JOIN FETCH p.etudiant LEFT JOIN FETCH p.seance LEFT JOIN FETCH p.justificatif " +
                "WHERE p.etudiant.role = :role AND YEAR(p.seance.heureDebut) = :year AND MONTH(p.seance.heureDebut) = :month " +
                "ORDER BY p.etudiant.nom, p.etudiant.prenom, p.seance.heureDebut",
                Presence.class
            )
            .setParameter("role", role)
            .setParameter("year", year)
            .setParameter("month", month)
            .list();
            session.getTransaction().commit();
            return result;
        }
    }

    public List<Presence> listWithJustificatif() {
        try (Session session = HibernateUtil.getSessionFactory().getCurrentSession()) {
            session.beginTransaction();
            List<Presence> result = session.createQuery(
                "SELECT DISTINCT p FROM Presence p " +
                "JOIN FETCH p.justificatif j " +
                "LEFT JOIN FETCH p.etudiant " +
                "LEFT JOIN FETCH p.seance",
                Presence.class
            ).list();
            session.getTransaction().commit();
            result.sort((a, b) -> {
                if (a.getJustificatif().getDateDepot() == null) return 1;
                if (b.getJustificatif().getDateDepot() == null) return -1;
                return b.getJustificatif().getDateDepot().compareTo(a.getJustificatif().getDateDepot());
            });
            return result;
        }
    }

    public List<Presence> listWithJustificatifByStatut(StatutValidation statut) {
        List<Presence> all = listWithJustificatif();
        List<Presence> filtered = new java.util.ArrayList<>();
        for (Presence p : all) {
            if (p.getJustificatif() != null && p.getJustificatif().getValidation() == statut) {
                filtered.add(p);
            }
        }
        return filtered;
    }

    public Presence findBySeanceAndEtudiant(int idSeance, int idEtudiant) {
        try (Session session = HibernateUtil.getSessionFactory().getCurrentSession()) {
            session.beginTransaction();
            Presence result = session.createQuery(
                "FROM Presence p WHERE p.seance.idSeance = :idSeance AND p.etudiant.idUtilisateur = :idEtudiant",
                Presence.class
            )
            .setParameter("idSeance", idSeance)
            .setParameter("idEtudiant", idEtudiant)
            .uniqueResult();
            session.getTransaction().commit();
            return result;
        }
    }

    public void deleteBySeanceAndEtudiant(int idSeance, int idEtudiant) {
        try (Session session = HibernateUtil.getSessionFactory().getCurrentSession()) {
            Transaction t = session.beginTransaction();
            Presence presenceASupprimer = session.createQuery(
                "FROM Presence p WHERE p.seance.idSeance = :idSeance AND p.etudiant.idUtilisateur = :idEtudiant",
                Presence.class
            )
            .setParameter("idSeance", idSeance)
            .setParameter("idEtudiant", idEtudiant)
            .uniqueResult();
            if (presenceASupprimer != null) {
                session.delete(presenceASupprimer);
            }
            t.commit();
        }
    }
}
```

---

## `src/main/java/miage/dao/SeanceDao.java`
<a id="srcmainjavamiagedaoseancedaojava"></a>

```java
package miage.dao;

import java.util.List;

import miage.metier.Cours;
import miage.metier.Seance;
import org.hibernate.Session;
import org.hibernate.Transaction;

public class SeanceDao {

    public void create(Seance obj) {
        try (Session session = HibernateUtil.getSessionFactory().getCurrentSession()) {
        	Transaction t = session.beginTransaction();
            session.save(obj);
            t.commit();
        }
    }

    public Seance read(int id) {
        try (Session session = HibernateUtil.getSessionFactory().getCurrentSession()) {
            session.beginTransaction();
            Seance obj = session.get(Seance.class, id);
            session.getTransaction().commit();
            return obj;
        }
    }

    public void update(Seance obj) {
        try (Session session = HibernateUtil.getSessionFactory().getCurrentSession()) {
            Transaction t = session.beginTransaction();
            
            session.merge(obj);
            t.commit();
        }
    }

    public void setAppelFait(int idSeance, boolean value) {
        try (Session session = HibernateUtil.getSessionFactory().getCurrentSession()) {
            Transaction t = session.beginTransaction();
            Seance s = session.get(Seance.class, idSeance);
            if (s != null) s.setAppelFait(value);
            t.commit();
        }
    }

    public void delete(int id) {
        try (Session session = HibernateUtil.getSessionFactory().getCurrentSession()) {
            Transaction t = session.beginTransaction();
            Seance obj = session.get(Seance.class, id);
            if (obj != null) session.delete(obj);
            t.commit();
        }
    }

    /** Returns all seances in which the given student is enrolled (via their classes). */
    public List<Seance> listForEtudiant(miage.metier.User etudiant) {
        List<Seance> all = list();
        List<Seance> result = new java.util.ArrayList<>();
        for (Seance s : all) {
            outer:
            for (miage.metier.Classe c : s.getClasses()) {
                for (miage.metier.User e : c.getEleves()) {
                    if (e.getId() == etudiant.getId()) {
                        result.add(s);
                        break outer;
                    }
                }
            }
        }
        result.sort((a, b) -> {
            if (a.getHeureDebut() == null) return 1;
            if (b.getHeureDebut() == null) return -1;
            return a.getHeureDebut().compareTo(b.getHeureDebut());
        });
        return result;
    }

    public List<Seance> list() {
        try (Session session = HibernateUtil.getSessionFactory().getCurrentSession()) {
            session.beginTransaction();
            // DISTINCT avoids duplicate rows from the EAGER join on enseignant.
            // classes and groupes (ManyToMany EAGER) are loaded via secondary selects.
            List<Seance> result = session.createQuery(
                "SELECT DISTINCT s FROM Seance s LEFT JOIN FETCH s.enseignant",
                Seance.class
            ).list();
            session.getTransaction().commit();
            return result;
        }
    }
}
```

---

## `src/main/java/miage/dao/TokenDao.java`
<a id="srcmainjavamiagedaotokendaojava"></a>

```java
package miage.dao;

import miage.metier.PasswordResetToken;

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
```

---

## `src/main/java/miage/dao/UserDao.java`
<a id="srcmainjavamiagedaouserdaojava"></a>

```java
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
```

---

## `src/main/java/miage/DataSeeder.java`
<a id="srcmainjavamiagedataseederjava"></a>

```java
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
                u("Adrien",    "Roy",       "adrien.roy@etu.univ-tlse1.fr",        Role.ELEVEFA, "2001-06-28", "Courtney Turner.jpg", sce), // Fallback image
                u("Elisa",     "Aumont",    "elisa.aumont@etu.univ-tlse1.fr",      Role.ELEVEFA, "2000-03-07", "Elisa Nishikawa.jpg", sce),
                u("Florian",   "Boucher",   "florian.boucher@etu.univ-tlse1.fr",   Role.ELEVEFA, "2001-09-22", "Erica Wyatt.jpg", sce), // Fallback image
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
            e.printStackTrace();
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

        // Lundi de la Semaine 15 (06 Avril 2026)
        LocalDate startDate = LocalDate.of(2026, 4, 6);

        // On génère 9 semaines complètes de cours
        for (int w = 0; w < 9; w++) {
            LocalDate mon = startDate.plusWeeks(w);

            // -- Jours Fériés à skip en France en 2026 (Lundi de Pâques)
            if (!mon.equals(LocalDate.of(2026, 4, 13))) {
                // LUNDI
                // Matin : Tronc commun en Amphi pour tout le monde (Superposition 3 classes)
                addAmphiIf(s, archSI, dupre, mon, 9, 0, 12, 0, classIPM, classIDA, classIIS);
                
                // Après-midi : 3 professeurs différents dans 3 classes différentes en même temps ! (Superposition)
                addAmphiIf(s, siEnt, berger, mon, 14, 0, 17, 0, classIPM);
                addAmphiIf(s, bddAdv, barrere, mon, 14, 0, 17, 0, classIDA);
                addAmphiIf(s, devops, garcia, mon, 14, 0, 17, 0, classIIS);
            }

            // MARDI
            LocalDate tue = mon.plusDays(1);
            // Matin : Superposition 2 Amphis + 2 TD qui s'enchaînent
            addAmphiIf(s, condChgt, morel, tue, 9, 0, 12, 0, classIPM);
            addAmphiIf(s, ia, barrere, tue, 9, 0, 12, 0, classIDA);
            addTDIf(s, archSI, dupre, tue, 8, 30, 10, 0, iisTD1);
            addTDIf(s, archSI, dupre, tue, 10, 30, 12, 0, iisTD2);
            
            // Après-midi : Tronc commun
            addAmphiIf(s, gpAgile, berger, tue, 14, 0, 17, 0, classIPM, classIDA, classIIS);

            // MERCREDI
            LocalDate wed = mon.plusDays(2);
            // Matin
            addAmphiIf(s, droitNum, morel, wed, 9, 0, 12, 0, classIPM, classIDA, classIIS);
            
            // Après-midi : Les professeurs enchaînent les TD A et B (Superposition massive)
            addTDIf(s, gpAgile, berger, wed, 13, 30, 15, 0, ipmTD1);
            addTDIf(s, gpAgile, berger, wed, 15, 30, 17, 0, ipmTD2);
            addTDIf(s, bddAdv, barrere, wed, 13, 30, 15, 0, idaTD1);
            addTDIf(s, bddAdv, barrere, wed, 15, 30, 17, 0, idaTD2);
            addTDIf(s, devops, garcia, wed, 13, 30, 15, 0, iisTD1);
            addTDIf(s, devops, garcia, wed, 15, 30, 17, 0, iisTD2);

            // JEUDI
            LocalDate thu = mon.plusDays(3);
            if (!thu.equals(LocalDate.of(2026, 5, 14))) { // Jeudi de l'Ascension
                // Matin : TD parallèles
                addTDIf(s, siEnt, berger, thu, 9, 0, 10, 30, ipmTD1);
                addTDIf(s, siEnt, berger, thu, 10, 30, 12, 0, ipmTD2);
                addTDIf(s, ia, barrere, thu, 9, 0, 10, 30, idaTD1);
                addTDIf(s, ia, barrere, thu, 10, 30, 12, 0, idaTD2);
                
                // Après-midi
                addAmphiIf(s, devops, garcia, thu, 14, 0, 17, 0, classIIS);
            }

            // VENDREDI
            LocalDate fri = mon.plusDays(4);
            if (!fri.equals(LocalDate.of(2026, 5, 1)) && !fri.equals(LocalDate.of(2026, 5, 8))) { // Fête du travail & 8 Mai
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

        // Réalisme : On donne un % de chance qu'un prof ait "oublié" de faire l'appel pour une séance passée
        if (isPassed && RAND.nextInt(100) < 5) {
            appelFait = false;
        }

        // Sur-Réalisme : Les séances d'aujourd'hui après-midi (le 20/05/2026) viennent de finir, le prof ne l'a pas encore fait !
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

    /**
     * Lit directement une image en fonction de son nom dans le dossier assets.
     */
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
        return null; // Tolérant aux erreurs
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
```

---

## `src/main/java/miage/Main.java`
<a id="srcmainjavamiagemainjava"></a>

```java
package miage;

import org.apache.catalina.Context;

import org.apache.catalina.startup.Tomcat;

import java.io.File;
import org.apache.catalina.WebResourceRoot;
import org.apache.catalina.webresources.DirResourceSet;
import org.apache.catalina.webresources.StandardRoot;

import org.apache.catalina.loader.WebappLoader;


public class Main {

    private static final int PORT = 8080;

    public static void main(String[] args) throws Exception {

        Tomcat tomcat = new Tomcat();
        tomcat.setPort(PORT);
        tomcat.getConnector();

        String webappPath = new File("src/main/webapp").getAbsolutePath();
        Context ctx = tomcat.addWebapp("", webappPath);
                
        WebappLoader loader = new WebappLoader();
        loader.setDelegate(true);
        ctx.setLoader(loader);
        ctx.setParentClassLoader(Main.class.getClassLoader());

        WebResourceRoot resources = new StandardRoot(ctx);
        resources.addPreResources(new DirResourceSet(
            resources,
            "/WEB-INF/classes", 
            new File("target/classes").getAbsolutePath(),
            "/"
        ));
        ctx.setResources(resources);

        //ctx.setParentClassLoader(Thread.currentThread().getContextClassLoader());

        System.out.println("===========================================");
        System.out.println("  Application : http://localhost:" + PORT + "/home");
        System.out.println("===========================================");
        
        tomcat.start();
        tomcat.getServer().await();
    }
}
```

---

## `src/main/java/miage/metier/Classe.java`
<a id="srcmainjavamiagemetierclassejava"></a>

```java
package miage.metier;

import java.util.HashSet;
import java.util.Set;
import javax.persistence.Entity;
import javax.persistence.FetchType;
import javax.persistence.GeneratedValue;
import javax.persistence.GenerationType;
import javax.persistence.Id;
import javax.persistence.JoinColumn;
import javax.persistence.JoinTable;
import javax.persistence.ManyToMany;
import javax.persistence.Table;

@Entity
@Table(name = "CLASSE")
public class Classe {

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private int idClasse;

    private String nomClasse;

    @ManyToMany(fetch = FetchType.EAGER)
    @JoinTable(
        name = "CLASSE_ELEVE",
        joinColumns = @JoinColumn(name = "idClasse"),
        inverseJoinColumns = @JoinColumn(name = "idUser")
    )
    private Set<User> eleves = new HashSet<>();

    public Classe() {}

    public Classe(String nomClasse) {
        this.nomClasse = nomClasse;
    }

    public int getIdClasse() { return idClasse; }
    public void setIdClasse(int idClasse) { this.idClasse = idClasse; }

    public String getNomClasse() { return nomClasse; }
    public void setNomClasse(String nomClasse) { this.nomClasse = nomClasse; }

    public Set<User> getEleves() { return eleves; }
    public void setEleves(Set<User> eleves) { this.eleves = eleves; }

    @Override
    public boolean equals(Object o) {
        if (this == o) return true;
        if (!(o instanceof Classe)) return false;
        return idClasse != 0 && idClasse == ((Classe) o).idClasse;
    }

    @Override
    public int hashCode() { return Integer.hashCode(idClasse); }

    @Override
    public String toString() {
        return "Classe{id=" + idClasse + ", nom='" + nomClasse + "'}";
    }
}
```

---

## `src/main/java/miage/metier/Cours.java`
<a id="srcmainjavamiagemetiercoursjava"></a>

```java
package miage.metier;

import javax.persistence.*;

import java.util.ArrayList;
import java.util.List;

@Entity
@Table(name = "COURS")
public class Cours {

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private int idCours;

    private String nomCours;

    @OneToMany(mappedBy = "cours", cascade = CascadeType.ALL)
    private List<Seance> seances = new ArrayList<>();
    
    private boolean actif = true;

	public Cours() {}

    public Cours(String nomCours) {
        this.nomCours = nomCours;
    }

    public int getIdCours() {
        return idCours;
    }

    public void setIdCours(int idCours) {
        this.idCours = idCours;
    }

    public String getNomCours() {
        return nomCours;
    }

    public void setNomCours(String nomCours) {
        this.nomCours = nomCours;
    }

    public List<Seance> getSeances() {
        return seances;
    }

    public void setSeances(List<Seance> seances) {
        this.seances = seances;
    }
    
    public boolean isActif() {
		return actif;
	}

	public void setActif(boolean actif) {
		this.actif = actif;
	}
}
```

---

## `src/main/java/miage/metier/Groupe.java`
<a id="srcmainjavamiagemetiergroupejava"></a>

```java
package miage.metier;

import java.util.HashSet;
import java.util.Set;
import javax.persistence.Entity;
import javax.persistence.FetchType;
import javax.persistence.GeneratedValue;
import javax.persistence.GenerationType;
import javax.persistence.Id;
import javax.persistence.JoinColumn;
import javax.persistence.JoinTable;
import javax.persistence.ManyToMany;
import javax.persistence.ManyToOne;
import javax.persistence.Table;

@Entity
@Table(name = "GROUPE")
public class Groupe {

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private int idGroupe;

    private String nomGroupe;

    @ManyToOne(fetch = FetchType.EAGER)
    @JoinColumn(name = "idClasse")
    private Classe classe;

    @ManyToMany(fetch = FetchType.EAGER)
    @JoinTable(
        name = "GROUPE_ELEVE",
        joinColumns = @JoinColumn(name = "idGroupe"),
        inverseJoinColumns = @JoinColumn(name = "idUser")
    )
    private Set<User> eleves = new HashSet<>();

    public Groupe() {}

    public Groupe(String nomGroupe, Classe classe) {
        this.nomGroupe = nomGroupe;
        this.classe = classe;
    }

    public int getIdGroupe() { return idGroupe; }
    public void setIdGroupe(int idGroupe) { this.idGroupe = idGroupe; }

    public String getNomGroupe() { return nomGroupe; }
    public void setNomGroupe(String nomGroupe) { this.nomGroupe = nomGroupe; }

    public Classe getClasse() { return classe; }
    public void setClasse(Classe classe) { this.classe = classe; }

    public Set<User> getEleves() { return eleves; }
    public void setEleves(Set<User> eleves) { this.eleves = eleves; }

    @Override
    public boolean equals(Object o) {
        if (this == o) return true;
        if (!(o instanceof Groupe)) return false;
        return idGroupe != 0 && idGroupe == ((Groupe) o).idGroupe;
    }

    @Override
    public int hashCode() { return Integer.hashCode(idGroupe); }

    @Override
    public String toString() {
        return "Groupe{id=" + idGroupe + ", nom='" + nomGroupe + "', classe=" + (classe != null ? classe.getNomClasse() : "null") + "}";
    }
}
```

---

## `src/main/java/miage/metier/Justificatif.java`
<a id="srcmainjavamiagemetierjustificatifjava"></a>

```java
package miage.metier;

import java.time.LocalDateTime;
import javax.persistence.Column;
import javax.persistence.Entity;
import javax.persistence.EnumType;
import javax.persistence.Enumerated;
import javax.persistence.FetchType;
import javax.persistence.GeneratedValue;
import javax.persistence.GenerationType;
import javax.persistence.Id;
import javax.persistence.JoinColumn;
import javax.persistence.Lob;
import javax.persistence.ManyToOne;
import javax.persistence.Table;

@Entity
@Table(name = "JUSTIFICATIF")
public class Justificatif {

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private int idJustificatif;

    private String nomFichier;

    @Lob
    @Column(nullable = true)
    private byte[] fichierPdf;

    private LocalDateTime dateDepot;

    // When set, this is a date-range declaration (not tied to a specific Presence)
    private LocalDateTime dateDebut;
    private LocalDateTime dateFin;

    @Enumerated(EnumType.STRING)
    @Column(nullable = false)
    private StatutValidation validation = StatutValidation.EN_COURS_DE_VALIDATION;

    @Column(length = 1000)
    private String commentaire;

    @ManyToOne(fetch = FetchType.EAGER)
    @JoinColumn(name = "idEtudiant", nullable = false)
    private User etudiant;

    public Justificatif() {}

    /** For student uploading a justificatif for an existing absence. */
    public Justificatif(String nomFichier, byte[] fichierPdf, LocalDateTime dateDepot, User etudiant) {
        this.nomFichier = nomFichier;
        this.fichierPdf = fichierPdf;
        this.dateDepot = dateDepot;
        this.etudiant = etudiant;
        this.validation = StatutValidation.EN_COURS_DE_VALIDATION;
    }

    /** For a date-range declaration (by student or scolarité). */
    public Justificatif(User etudiant, LocalDateTime dateDebut, LocalDateTime dateFin,
                        String motif, byte[] fichierPdf, String nomFichier) {
        this.etudiant = etudiant;
        this.dateDebut = dateDebut;
        this.dateFin = dateFin;
        this.commentaire = motif;
        this.fichierPdf = fichierPdf;
        this.nomFichier = nomFichier;
        this.dateDepot = LocalDateTime.now();
        this.validation = StatutValidation.EN_COURS_DE_VALIDATION;
    }

    /** Returns true if this is a date-range declaration (not tied to a specific Presence). */
    public boolean isDeclaration() {
        return dateDebut != null;
    }

    /** Returns true if this declaration covers the given point in time. */
    public boolean coversDate(LocalDateTime date) {
        if (dateDebut == null || dateFin == null || date == null) return false;
        return !date.isBefore(dateDebut) && !date.isAfter(dateFin);
    }

    public int getIdJustificatif() { return idJustificatif; }
    public void setIdJustificatif(int idJustificatif) { this.idJustificatif = idJustificatif; }

    public String getNomFichier() { return nomFichier; }
    public void setNomFichier(String nomFichier) { this.nomFichier = nomFichier; }

    public byte[] getFichierPdf() { return fichierPdf; }
    public void setFichierPdf(byte[] fichierPdf) { this.fichierPdf = fichierPdf; }

    public LocalDateTime getDateDepot() { return dateDepot; }
    public void setDateDepot(LocalDateTime dateDepot) { this.dateDepot = dateDepot; }

    public LocalDateTime getDateDebut() { return dateDebut; }
    public void setDateDebut(LocalDateTime dateDebut) { this.dateDebut = dateDebut; }

    public LocalDateTime getDateFin() { return dateFin; }
    public void setDateFin(LocalDateTime dateFin) { this.dateFin = dateFin; }

    public StatutValidation getValidation() { return validation; }
    public void setValidation(StatutValidation validation) { this.validation = validation; }

    public String getCommentaire() { return commentaire; }
    public void setCommentaire(String commentaire) { this.commentaire = commentaire; }

    public User getEtudiant() { return etudiant; }
    public void setEtudiant(User etudiant) { this.etudiant = etudiant; }

    @Override
    public String toString() {
        return "Justificatif{id=" + idJustificatif + ", nom='" + nomFichier + "', validation=" + validation + "}";
    }
}
```

---

## `src/main/java/miage/metier/PasswordResetToken.java`
<a id="srcmainjavamiagemetierpasswordresettokenjava"></a>

```java
package miage.metier;

import java.time.LocalDateTime;

import javax.persistence.Column;
import javax.persistence.Entity;
import javax.persistence.FetchType;
import javax.persistence.GeneratedValue;
import javax.persistence.GenerationType;
import javax.persistence.Id;
import javax.persistence.JoinColumn;
import javax.persistence.ManyToOne;
import javax.persistence.Table;

@Entity
@Table(name = "PASSWORD_RESET_TOKEN")
public class PasswordResetToken {

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Long id;

    @Column(nullable = false, unique = true)
    private String token;

    @ManyToOne(fetch = FetchType.EAGER)
    @JoinColumn(name = "idUser", nullable = false)
    private User user;

    @Column(nullable = false)
    private LocalDateTime expiresAt;

    private boolean used = false;
    

	public Long getId() {
		return id;
	}

	public void setId(Long id) {
		this.id = id;
	}

	public String getToken() {
		return token;
	}

	public void setToken(String token) {
		this.token = token;
	}

	public User getUser() {
		return user;
	}

	public void setUser(User user) {
		this.user = user;
	}

	public LocalDateTime getExpiresAt() {
		return expiresAt;
	}

	public void setExpiresAt(LocalDateTime expiresAt) {
		this.expiresAt = expiresAt;
	}

	public boolean isUsed() {
		return used;
	}

	public void setUsed(boolean used) {
		this.used = used;
	}    
}
```

---

## `src/main/java/miage/metier/Presence.java`
<a id="srcmainjavamiagemetierpresencejava"></a>

```java
package miage.metier;

import javax.persistence.Column;
import javax.persistence.Entity;
import javax.persistence.EnumType;
import javax.persistence.Enumerated;
import javax.persistence.FetchType;
import javax.persistence.GeneratedValue;
import javax.persistence.GenerationType;
import javax.persistence.Id;
import javax.persistence.JoinColumn;
import javax.persistence.ManyToOne;
import javax.persistence.Table;
import miage.metier.Justificatif;

@Entity
@Table(name = "PRESENCE")
public class Presence {

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private int idPresence;

    @ManyToOne(fetch = FetchType.EAGER)
    @JoinColumn(name = "idEtudiant", nullable = false)
    private User etudiant;

    @ManyToOne(fetch = FetchType.EAGER)
    @JoinColumn(name = "idSeance", nullable = false)
    private Seance seance;

    @ManyToOne(fetch = FetchType.EAGER)
    @JoinColumn(name = "idJustificatif", nullable = true)
    private Justificatif justificatif;

    @Enumerated(EnumType.STRING)
    @Column(nullable = false)
    private StatutPresence statut;

    @Column(length = 512)
    private String annotation;

    public Presence() {}

    public Presence(User etudiant, Seance seance, StatutPresence statut, String annotation, Justificatif justificatif) {
        this.etudiant = etudiant;
        this.seance = seance;
        this.statut = statut;
        this.annotation = annotation;
        this.justificatif = justificatif;
    }

    public int getIdPresence() { return idPresence; }
    public void setIdPresence(int idPresence) { this.idPresence = idPresence; }

    public User getEtudiant() { return etudiant; }
    public void setEtudiant(User etudiant) { this.etudiant = etudiant; }

    public Seance getSeance() { return seance; }
    public void setSeance(Seance seance) { this.seance = seance; }

    public Justificatif getJustificatif() { return justificatif; }
    public void setJustificatif(Justificatif justificatif) { this.justificatif = justificatif; }

    public StatutPresence getStatut() { return statut; }
    public void setStatut(StatutPresence statut) { this.statut = statut; }

    public String getAnnotation() { return annotation; }
    public void setAnnotation(String annotation) { this.annotation = annotation; }

    @Override
    public String toString() {
        return "Presence{id=" + idPresence + ", etudiant=" + (etudiant != null ? etudiant.getPrenom() : "?")
                + ", seance=" + (seance != null ? (seance.getCours() == null ? "" : seance.getCours().getNomCours()) : "?")
                + ", statut=" + statut
                + ", justificatif=" + (justificatif != null ? justificatif.getNomFichier() : "aucun") + "}";
    }
}
```

---

## `src/main/java/miage/metier/Role.java`
<a id="srcmainjavamiagemetierrolejava"></a>

```java
package miage.metier;

public enum Role {
	ELEVEFI("ELEVEFI"),
	ELEVEFA("ELEVEFA"),
	ENSEIGNANT("ENSEIGNANT"),
	SCOLARITE("SCOLARITE"),
	ADMIN("ADMIN");
	
	private String name;
	
	Role(String name) {
        this.name = name;
    }
	
	public String getName() {
        return name;
    }
}
```

---

## `src/main/java/miage/metier/Seance.java`
<a id="srcmainjavamiagemetierseancejava"></a>

```java
package miage.metier;

import java.time.LocalDateTime;
import java.util.HashSet;
import java.util.Set;
import javax.persistence.Entity;
import javax.persistence.FetchType;
import javax.persistence.GeneratedValue;
import javax.persistence.GenerationType;
import javax.persistence.Id;
import javax.persistence.JoinColumn;
import javax.persistence.JoinTable;
import javax.persistence.ManyToMany;
import javax.persistence.ManyToOne;
import javax.persistence.Table;

@Entity
@Table(name = "SEANCE")
public class Seance {

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private int idSeance;

    private boolean appelFait = false;

    private LocalDateTime heureDebut;

    private LocalDateTime heureFin;

    @ManyToOne(fetch = FetchType.EAGER)
    @JoinColumn(name = "idEnseignant")
    private User enseignant;
    
    @ManyToOne(fetch = FetchType.EAGER)
    @JoinColumn(name = "idCours")
    private Cours cours;

	@ManyToMany(fetch = FetchType.EAGER)
    @JoinTable(
        name = "SEANCE_CLASSE",
        joinColumns = @JoinColumn(name = "idSeance"),
        inverseJoinColumns = @JoinColumn(name = "idClasse")
    )
    private Set<Classe> classes = new HashSet<>();

    @ManyToMany(fetch = FetchType.EAGER)
    @JoinTable(
        name = "SEANCE_GROUPE",
        joinColumns = @JoinColumn(name = "idSeance"),
        inverseJoinColumns = @JoinColumn(name = "idGroupe")
    )
    private Set<Groupe> groupes = new HashSet<>();

    public Seance() {}

    public int getIdSeance() { return idSeance; }
    public void setIdSeance(int idSeance) { this.idSeance = idSeance; }

    public boolean isAppelFait() { return appelFait; }
    public void setAppelFait(boolean appelFait) { this.appelFait = appelFait; }

    public LocalDateTime getHeureDebut() { return heureDebut; }
    public void setHeureDebut(LocalDateTime heureDebut) { this.heureDebut = heureDebut; }

    public LocalDateTime getHeureFin() { return heureFin; }
    public void setHeureFin(LocalDateTime heureFin) { this.heureFin = heureFin; }

    public User getEnseignant() { return enseignant; }
    public void setEnseignant(User enseignant) { this.enseignant = enseignant; }

    public Set<Classe> getClasses() { return classes; }
    public void setClasses(Set<Classe> classes) { this.classes = classes; }

    public Set<Groupe> getGroupes() { return groupes; }
    public void setGroupes(Set<Groupe> groupes) { this.groupes = groupes; }

    public Cours getCours() {
		return cours;
	}

	public void setCours(Cours cours) {
		this.cours = cours;
	}

	
    @Override
    public String toString() {
    	Cours c = this.getCours();
    	String nomCours = "";
    	if (c != null) {
    		nomCours = c.getNomCours();
    	}
        return "Seance{id=" + idSeance + ", cours='" + nomCours + "', debut=" + heureDebut + "}";
    }
}
```

---

## `src/main/java/miage/metier/StatutPresence.java`
<a id="srcmainjavamiagemetierstatutpresencejava"></a>

```java
package miage.metier;

public enum StatutPresence {
    PRESENT,
    ABSENT,
    EN_RETARD
}
```

---

## `src/main/java/miage/metier/StatutValidation.java`
<a id="srcmainjavamiagemetierstatutvalidationjava"></a>

```java
package miage.metier;

public enum StatutValidation {
    EN_COURS_DE_VALIDATION,
    VALIDE,
    REFUSE
}
```

---

## `src/main/java/miage/metier/User.java`
<a id="srcmainjavamiagemetieruserjava"></a>

```java
package miage.metier;

import java.sql.Date;

import javax.persistence.Entity;
import javax.persistence.GeneratedValue;
import javax.persistence.GenerationType;
import javax.persistence.Id;
import javax.persistence.Lob;
import javax.persistence.Table;

import miage.utils.Hash;

@Entity
@Table(name = "USER")
public class User {

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private int idUtilisateur;

    private String prenom;
    
    private String nom;
    
    private String mail;
    
    private Date dateNaissance;
    
    @Lob
    private byte[] photo;
    
    private String mdp;

    private Role role = null;

    public User() {}

    public User(String prenom, String nom, String mail, byte[] photo, String motDePasse, Date dateN) {
        this.prenom = prenom;
        this.nom = nom;
        this.mail = mail;
        this.photo = photo;
		this.mdp = Hash.hash(motDePasse);
		this.dateNaissance = dateN;
    }

    public int getId() { return idUtilisateur; }
    public void setId(int id) { this.idUtilisateur = id; }

    public String getPrenom() {
		return prenom;
	}

	public void setPrenom(String prenom) {
		this.prenom = prenom;
	}

	public String getNom() {
		return nom;
	}

	public void setNom(String nom) {
		this.nom = nom;
	}

	public String getMail() {
		return mail;
	}

	public void setMail(String mail) {
		this.mail = mail;
	}

	public byte[] getPhoto() {
		return photo;
	}

	public void setPhoto(byte[] photo) {
		this.photo = photo;
	}

	public String getMdp() {
		return mdp;
	}

	public void setMdp(String newMdp) {
		this.mdp = newMdp;
	}

	public Role getRole() {
		return role;
	}

	public void setRole(Role role) {
		this.role = role;
	}

	public Date getDateNaissance() {
		return dateNaissance;
	}

	public void setDateNaissance(Date dateNaissance) {
		this.dateNaissance = dateNaissance;
	}

	@Override
	public String toString() {
		return "User [id=" + idUtilisateur + ", prenom=" + prenom + ", nom=" + nom + ", mail=" + mail + ", dateNaissance="
				+ dateNaissance + ", photo=" + photo + ", mdp=" + mdp + ", role=" + role + "]";
	}
}
```

---

## `src/main/java/miage/service/EmailService.java`
<a id="srcmainjavamiageserviceemailservicejava"></a>

```java
package miage.service;

import java.io.IOException;
import java.io.InputStream;
import java.io.UnsupportedEncodingException;
import java.util.Date;
import java.util.Properties;

import org.apache.commons.validator.routines.EmailValidator;

import jakarta.mail.Authenticator;
import jakarta.mail.Message;
import jakarta.mail.MessagingException;
import jakarta.mail.PasswordAuthentication;
import jakarta.mail.Session;
import jakarta.mail.Transport;
import jakarta.mail.internet.InternetAddress;
import jakarta.mail.internet.MimeMessage;


public class EmailService {

	private Properties mailProperties;
    private final String host;
    private final String port;
    private final String senderEmail;
    private final String senderName;
    private final String senderPassword;
    private final String senderUser;
   

    public EmailService() {
        this.mailProperties = new Properties();
        
        try (InputStream input = Thread.currentThread().getContextClassLoader().getResourceAsStream("mail.properties")) {
            if (input != null) {
                mailProperties.load(input);
                System.out.println("INIT: mail.properties file load successfully.");
            } else {
                System.err.println("WARNING: mail.properties file not found.");
            }
        } catch (IOException e) {
            e.printStackTrace();
        }

        this.senderEmail = mailProperties.getProperty("mail.smtp.email");
        this.senderName = mailProperties.getProperty("mail.smtp.name");
        this.senderPassword = mailProperties.getProperty("mail.smtp.pass");
        this.senderUser = mailProperties.getProperty("mail.smtp.user");
        this.host =  mailProperties.getProperty("mail.smtp.host");
        this.port =  mailProperties.getProperty("mail.smtp.port");

        if (this.senderEmail == null || this.senderPassword == null || this.senderName == null || this.senderUser == null
        		|| this.host == null || this.port == null) {
            System.err.println("CRITICAL: variable mail.smtp.email or mail.smtp.name or mail.smtp.pass or mail.smtp.user "
            		+ "or mail.smtp.port or mail.smtp.host is missing !");
        } else {
            System.out.println("INIT:  Sender configured -> " + this.senderEmail);
        }
    }
    
    public boolean sendJustificatifValidationMail(String toEmail, String prenomEtudiant,
                                                   boolean valide, String commentaire) {
        String subject = valide ? "Votre justificatif a été validé" : "Votre justificatif a été refusé";
        String color  = valide ? "#155724" : "#721c24";
        String status = valide ? "validé" : "refusé";
        String extra  = (!valide && commentaire != null && !commentaire.isEmpty())
                ? "<p><strong>Motif :</strong> " + commentaire + "</p>" : "";
        String body = "<html><body style=\"font-family:Arial,sans-serif;color:#333\">"
                + "<h2>Justificatif " + status + "</h2>"
                + "<p>Bonjour " + prenomEtudiant + ",</p>"
                + "<p>Votre justificatif a été <span style=\"color:" + color + ";font-weight:bold\">"
                + status + "</span> par la scolarité.</p>"
                + extra
                + "<p>Connectez-vous pour consulter le détail.</p>"
                + "</body></html>";
        return sendEmail(toEmail, subject, body);
    }

    public boolean sendDemandeNotifMail(String toEmail, String prenomEnseignant,
                                         String prenomEtudiant, String nomEtudiant,
                                         String nomSeance, String dateSeance, String motif) {
        String subject = "Demande d'absence — " + prenomEtudiant + " " + nomEtudiant;
        String body = "<html><body style=\"font-family:Arial,sans-serif;color:#333\">"
                + "<h2>Demande d'absence</h2>"
                + "<p>Bonjour " + prenomEnseignant + ",</p>"
                + "<p>L'étudiant(e) <strong>" + prenomEtudiant + " " + nomEtudiant
                + "</strong> vous informe de son absence prévue à :</p>"
                + "<ul><li><strong>Séance :</strong> " + nomSeance + "</li>"
                + "<li><strong>Date :</strong> " + dateSeance + "</li>"
                + "<li><strong>Motif :</strong> " + motif + "</li></ul>"
                + "<p>Cette demande est en cours de validation par la scolarité.</p>"
                + "</body></html>";
        return sendEmail(toEmail, subject, body);
    }

    public boolean sendResetEmail(String toEmail, String resetLink) {
        String subject = "Réinitialisation du mot de passe";
        String body = buildResetEmailBody(resetLink);
        return sendEmail(toEmail, subject, body);
    }
    
    private Session buildSession() {
    	// Create an authenticated session using our properties and environment variables
        Session session = Session.getInstance(this.mailProperties, new Authenticator() {
            @Override
            protected PasswordAuthentication getPasswordAuthentication() {
                return new PasswordAuthentication(senderUser, senderPassword);
            }
        });
		return session;
    }
    
    private boolean sendEmail(String to, String subject, String htmlBody) {
        Session session = buildSession();

        try {
            MimeMessage message = new MimeMessage(session);
            message.setFrom(new InternetAddress(this.senderEmail, this.senderName));
            message.setRecipients(Message.RecipientType.TO, InternetAddress.parse(to));
            message.setSubject(subject, "UTF-8");
            message.setSentDate(new Date());
            message.setContent(htmlBody, "text/html; charset=UTF-8");

            Transport.send(message);
            
            return true;

        } catch (MessagingException | UnsupportedEncodingException e) {
            //throw new RuntimeException("Email sending error : " + to, e);
        	e.printStackTrace();
            return false;
        }
    }

    private String buildResetEmailBody(String resetLink) {
        return "<html>" +
               "<body style=\"font-family: Arial, sans-serif; color: #333;\">" +
                   "<h2>Réinitialisation de votre mot de passe</h2>" +
                   "<p>Vous avez demandé à réinitialiser votre mot de passe.</p>" +
                   "<p>Cliquez sur le bouton ci-dessous (lien valable <strong>1 heure</strong>) :</p>" +
                   "<a href=\"" + resetLink + "\"" +
                      " style=\"display:inline-block; padding:12px 24px; background:#4F46E5;" +
                              " color:#fff; text-decoration:none; border-radius:6px;\">" +
                       "Réinitialiser mon mot de passe" +
                   "</a>" +
                   "<p style=\"margin-top:20px; font-size:12px; color:#888;\">" +
                       "Si vous n'êtes pas à l'origine de cette demande, ignorez cet email.<br>" +
                       "Ce lien expirera automatiquement dans 1 heure." +
                   "</p>" +
               "</body>" +
               "</html>";
    }
    
    public static boolean isAValidEmail(String email) {
    	return EmailValidator.getInstance()
    	      .isValid(email);

    }
}
```

---

## `src/main/java/miage/utils/Hash.java`
<a id="srcmainjavamiageutilshashjava"></a>

```java
package miage.utils;

import java.security.MessageDigest;
import java.security.SecureRandom;
import java.util.Base64;

public class Hash {

    public static byte[] generateSalt() {
        SecureRandom random = new SecureRandom();
        byte[] salt = new byte[16];
        random.nextBytes(salt);
        return salt;
    }

    public static String sha256(String input) {
		try {
	        MessageDigest digest = MessageDigest.getInstance("SHA-256");
	        byte[] hash;
			hash = digest.digest(input.getBytes("UTF-8"));
	        return Base64.getEncoder().encodeToString(hash);
		} catch (Exception e) {
			e.printStackTrace();
		}
		return null;
    }

    public static String hash(String input) {
        String hash = sha256(input);
		return hash;
    }
}
```

---

## `src/main/resources/hibernate.cfg.xml`
<a id="srcmainresourceshibernatecfgxml"></a>

```xml
<?xml version="1.0" encoding="UTF-8"?>

<!DOCTYPE hibernate-configuration PUBLIC "-//Hibernate/Hibernate Configuration DTD 3.0//EN" "http://www.hibernate.org/dtd/hibernate-configuration-3.0.dtd">
<hibernate-configuration>
	<session-factory>
		<property name="hibernate.dialect">org.hibernate.dialect.MySQL8Dialect</property>
		<property name="hibernate.connection.driver_class">com.mysql.cj.jdbc.Driver</property>
		
		<property name="hibernate.connection.url">jdbc:mysql://localhost:3307/app</property>
		<property name="hibernate.connection.username">app</property>
		<property name="hibernate.connection.password">mysqlpwd</property>

		<!-- Parseur HQL -->
		<property name="hibernate.query.factory_class">org.hibernate.hql.internal.classic.ClassicQueryTranslatorFactory</property>
		<property name="hibernate.show_sql">true</property>

		<!-- Gestion des sessions par Hibernate lui-même - Pour getCurrentSession() -->
		<property name="hibernate.current_session_context_class">thread</property>
		
		<!-- Mode de mise à jour de la base de données - create, validate, update, none -->
		<property name="hibernate.hbm2ddl.auto">create</property>

	</session-factory>
</hibernate-configuration>
```

---

## `src/main/webapp/WEB-INF/jsp/appel-print.jsp`
<a id="srcmainwebappweb-infjspappel-printjsp"></a>

```jsp
<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib prefix="c"   uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<%@ taglib prefix="fn"  uri="http://java.sun.com/jsp/jstl/functions" %>
<!DOCTYPE html>
<html lang="fr">
<head>
    <meta charset="UTF-8">
    <title>Fiche d'appel — ${not empty seance.cours ? seance.cours.nomCours : 'Séance sans cours'}</title>
    <style>
        @page { size: A4 portrait; margin: 16mm 14mm; }
        * { box-sizing: border-box; margin: 0; padding: 0; }
        body { font-family: Arial, Helvetica, sans-serif; font-size: 10pt; color: #000; background: #fff; }

        /* ─── En-tête université ─── */
        .univ-header {
            display: flex;
            justify-content: space-between;
            align-items: flex-start;
            padding-bottom: 4mm;
            margin-bottom: 4mm;
            border-bottom: 3px solid #6b1f2e;
        }
        .univ-name { font-size: 14pt; font-weight: bold; color: #6b1f2e; }
        .univ-sub  { font-size: 9pt; color: #444; margin-top: 1mm; }
        .univ-right { text-align: right; font-size: 8.5pt; color: #555; line-height: 1.5; }

        /* ─── Titre document ─── */
        .doc-title {
            text-align: center;
            font-size: 14pt;
            font-weight: bold;
            letter-spacing: 1.5px;
            text-transform: uppercase;
            color: #6b1f2e;
            border: 2.5px solid #6b1f2e;
            padding: 3mm 6mm;
            margin: 4mm 0;
        }

        /* ─── Bloc infos ─── */
        .info-grid {
            display: grid;
            grid-template-columns: 1fr 1fr;
            gap: 2mm 8mm;
            border: 1px solid #bbb;
            padding: 4mm;
            margin-bottom: 5mm;
            background: #fafafa;
            -webkit-print-color-adjust: exact;
            print-color-adjust: exact;
        }
        .info-row   { display: flex; gap: 4px; font-size: 9.5pt; align-items: baseline; }
        .info-label { font-weight: bold; white-space: nowrap; min-width: 78px; }
        .info-value { border-bottom: 1px dotted #999; flex: 1; padding-bottom: 1px; }

        /* ─── Tableau ─── */
        table { width: 100%; border-collapse: collapse; font-size: 9pt; }
        thead tr { background: #6b1f2e; -webkit-print-color-adjust: exact; print-color-adjust: exact; }
        thead th { color: #fff; padding: 2.5mm 2mm; text-align: center; font-weight: bold; font-size: 8pt; letter-spacing: 0.3px; border: 1px solid #4a0f1e; }
        thead th.th-left { text-align: left; padding-left: 3mm; }
        tbody tr { border-bottom: 1px solid #ddd; }
        tbody tr:nth-child(even) { background: #f7f7f7; -webkit-print-color-adjust: exact; print-color-adjust: exact; }
        tbody tr { background: #fff; }
        tbody td { padding: 2mm 2mm; border: 1px solid #ccc; vertical-align: middle; }

        .td-num    { text-align: center; width: 8mm; font-size: 8pt; color: #666; }
        .td-photo  { text-align: center; width: 14mm; padding: 1mm 1mm; }
        .td-nom    { width: 34mm; font-weight: bold; font-size: 9.5pt; }
        .td-prenom { width: 28mm; }
        .td-type   { text-align: center; width: 12mm; font-size: 8pt; font-weight: bold; }
        .td-check  { text-align: center; width: 16mm; font-size: 13pt; line-height: 1; }
        .td-sign   { width: auto; }
        .print-avatar {
            width: 11mm;
            height: 11mm;
            border-radius: 50%;
            object-fit: cover;
            border: 1px solid #888;
            display: block;
            margin: 0 auto;
            -webkit-print-color-adjust: exact;
            print-color-adjust: exact;
        }

        .mark-p  { color: #1a7a1a; font-weight: bold; }
        .mark-a  { color: #cc0000; font-weight: bold; }
        .mark-r  { color: #b06000; font-weight: bold; font-size: 10pt; }

        .row-abj      { background: #e8f4fd !important; -webkit-print-color-adjust: exact; print-color-adjust: exact; }
        .row-ponctuel { background: #fff8e0 !important; -webkit-print-color-adjust: exact; print-color-adjust: exact; }
        .row-absent   { background: rgba(220, 53, 69,  0.30) !important; -webkit-print-color-adjust: exact; print-color-adjust: exact; }
        .row-retard   { background: rgba(255, 140, 0,  0.30) !important; -webkit-print-color-adjust: exact; print-color-adjust: exact; }
        .ponctuel-tag { display: inline-block; font-size: 6.5pt; color: #8a6000; font-weight: bold; border: 1px solid #c8a000; padding: 0 2px; margin-left: 2px; vertical-align: middle; }

        /* ─── Pied de page ─── */
        .footer {
            margin-top: 8mm;
            display: flex;
            justify-content: space-between;
            align-items: flex-end;
        }
        .sign-block { font-size: 8.5pt; }
        .sign-line  { border-top: 1px solid #000; width: 70mm; margin-top: 10mm; padding-top: 1mm; text-align: center; font-size: 8pt; color: #555; }
        .legend { font-size: 7.5pt; color: #666; border-top: 1px solid #ddd; padding-top: 3mm; margin-top: 5mm; }
        .legend-item { display: inline-block; margin-right: 6mm; }
        .footer-stamp { text-align: right; font-size: 8pt; color: #888; line-height: 1.6; }
    </style>
</head>
<body>

<%-- Résolution des dates --%>
<c:if test="${not empty seance.heureDebut}">
    <c:set var="dtDebut" value="${seance.heureDebut}"/>
    <fmt:parseDate value="${dtDebut}" pattern="yyyy-MM-dd'T'HH:mm" var="parsedDebut"/>
</c:if>
<c:if test="${not empty seance.heureFin}">
    <c:set var="dtFin" value="${seance.heureFin}"/>
    <fmt:parseDate value="${dtFin}" pattern="yyyy-MM-dd'T'HH:mm" var="parsedFin"/>
</c:if>

<%-- En-tête université --%>
<div class="univ-header">
    <div>
        <div class="univ-name">Université Toulouse Capitole</div>
        <div class="univ-sub">IAE — Master MIAGE</div>
        <div class="univ-sub">Service de la Scolarité</div>
    </div>
    <div class="univ-right">
        Année universitaire 2025–2026<br>
        <strong>Document officiel — à conserver</strong>
    </div>
</div>

<%-- Titre --%>
<div class="doc-title">Feuille d'Émargement &mdash; Fiche d'Appel</div>

<%-- Informations séance --%>
<div class="info-grid">
    <div class="info-row">
        <span class="info-label">Cours :</span>
        <span class="info-value">${not empty seance.cours ? seance.cours.nomCours : '—'}</span>
    </div>
    <div class="info-row">
        <span class="info-label">Date :</span>
        <span class="info-value">
            <c:choose>
                <c:when test="${not empty parsedDebut}"><fmt:formatDate value="${parsedDebut}" pattern="dd/MM/yyyy"/></c:when>
                <c:otherwise>—</c:otherwise>
            </c:choose>
        </span>
    </div>
    <div class="info-row">
        <span class="info-label">Enseignant :</span>
        <span class="info-value">
            <c:choose>
                <c:when test="${not empty seance.enseignant}">${seance.enseignant.prenom} ${fn:toUpperCase(seance.enseignant.nom)}</c:when>
                <c:otherwise>—</c:otherwise>
            </c:choose>
        </span>
    </div>
    <div class="info-row">
        <span class="info-label">Horaire :</span>
        <span class="info-value">
            <c:if test="${not empty parsedDebut}">
                <fmt:formatDate value="${parsedDebut}" pattern="HH:mm"/>
                <c:if test="${not empty parsedFin}"> &ndash; <fmt:formatDate value="${parsedFin}" pattern="HH:mm"/></c:if>
            </c:if>
        </span>
    </div>
    <div class="info-row">
        <span class="info-label">Classe(s) :</span>
        <span class="info-value">
            <c:forEach var="cl" items="${seance.classes}" varStatus="s">
                ${cl.nomClasse}<c:if test="${!s.last}">, </c:if>
            </c:forEach>
        </span>
    </div>
    <div class="info-row">
        <span class="info-label">Statut appel :</span>
        <span class="info-value">
            <c:choose>
                <c:when test="${seance.appelFait}"><strong>Effectué</strong></c:when>
                <c:otherwise>Non effectué</c:otherwise>
            </c:choose>
        </span>
    </div>
</div>


<%-- Tableau : Absences Justifiées (ABJ) --%>
<c:if test="${not empty declarationMap}">
<div style="margin-bottom: 5mm;">
    <h3 style="font-size: 11pt; color: #6b1f2e; margin-bottom: 2mm;">Absences Justifiées (ABJ)</h3>
    <table>
        <thead>
            <tr>
                <th class="td-num">N°</th>
                <th class="td-photo">Photo</th>
                <th class="th-left td-nom">NOM</th>
                <th class="th-left td-prenom">Prénom</th>
                <th class="td-type">Type</th>
                <th class="td-check">Statut</th>
                <th class="th-left td-sign">Observation</th>
            </tr>
        </thead>
        <tbody>
            <c:set var="abjCount" value="0"/>
            <c:forEach var="e" items="${etudiants}">
                <c:set var="decl" value="${declarationMap[e.id]}"/>
                <c:if test="${not empty decl}">
                    <c:set var="abjCount" value="${abjCount + 1}"/>
                    <tr class="row-abj">
                        <td class="td-num">${abjCount}</td>
                        <td class="td-photo"><img class="print-avatar" src="${pageContext.request.contextPath}/userPhoto?idUser=${e.id}" alt=""/></td>
                        <td class="td-nom">${fn:toUpperCase(e.nom)}</td>
                        <td class="td-prenom">${e.prenom}</td>
                        <td class="td-type">
                            <c:choose>
                                <c:when test="${e.role.name == 'ELEVEFI'}">FI</c:when>
                                <c:when test="${e.role.name == 'ELEVEFA'}">FA</c:when>
                                <c:otherwise>—</c:otherwise>
                            </c:choose>
                        </td>
                        <td class="td-check"><span style="color:#0056b3;font-weight:bold;">ABJ</span></td>
                        <td class="td-sign" style="font-size:8pt;">${not empty decl.commentaire ? decl.commentaire : 'Absence justifiée'}</td>
                    </tr>
                </c:if>
            </c:forEach>
        </tbody>
    </table>
</div>
</c:if>

<%-- Tableau principal : Appel --%>
<h3 style="font-size: 11pt; color: #6b1f2e; margin-bottom: 2mm;">Appel Général</h3>
<table>
    <thead>
        <tr>
            <th class="td-num">N°</th>
            <th class="td-photo">Photo</th>
            <th class="th-left td-nom">NOM</th>
            <th class="th-left td-prenom">Prénom</th>
            <th class="td-type">Type</th>
            <th class="td-check">Présent</th>
            <th class="td-check">Absent</th>
            <th class="td-check">Retard</th>
            <th class="th-left td-sign">Observation</th>
        </tr>
    </thead>
    <tbody>
        <c:set var="mainCount" value="0"/>
        
        <%-- Élèves de la classe sans ABJ --%>
        <c:forEach var="e" items="${etudiants}">
            <c:set var="decl" value="${declarationMap[e.id]}"/>
            <c:if test="${empty decl}">
                <c:set var="mainCount" value="${mainCount + 1}"/>
                <c:set var="p" value="${presenceMap[e.id]}"/>
                <tr class="${p!=null and p.statut=='ABSENT' ? 'row-absent' : (p!=null and p.statut=='EN_RETARD' ? 'row-retard' : '')}">
                    <td class="td-num">${mainCount}</td>
                    <td class="td-photo"><img class="print-avatar" src="${pageContext.request.contextPath}/userPhoto?idUser=${e.id}" alt=""/></td>
                    <td class="td-nom">${fn:toUpperCase(e.nom)}</td>
                    <td class="td-prenom">${e.prenom}</td>
                    <td class="td-type">
                        <c:choose>
                            <c:when test="${e.role.name == 'ELEVEFI'}">FI</c:when>
                            <c:when test="${e.role.name == 'ELEVEFA'}">FA</c:when>
                            <c:otherwise>—</c:otherwise>
                        </c:choose>
                    </td>
                    <td class="td-check">
                        <c:if test="${p == null or p.statut == 'PRESENT'}"><span class="mark-p">&#10003;</span></c:if>
                    </td>
                    <td class="td-check">
                        <c:if test="${p != null and p.statut == 'ABSENT'}"><span class="mark-a">&#10007;</span></c:if>
                    </td>
                    <td class="td-check">
                        <c:if test="${p != null and p.statut == 'EN_RETARD'}"><span class="mark-r">R</span></c:if>
                    </td>
                    <td class="td-sign" style="font-size:8pt;">
                        <c:if test="${p != null and not empty p.annotation}">${p.annotation}</c:if>
                    </td>
                </tr>
            </c:if>
        </c:forEach>
        
        <%-- Élèves ponctuels --%>
        <c:forEach var="e" items="${ponctuels}" varStatus="st">
            <c:set var="p" value="${presenceMap[e.id]}"/>
            <tr class="row-ponctuel ${p!=null and p.statut=='ABSENT' ? 'row-absent' : (p!=null and p.statut=='EN_RETARD' ? 'row-retard' : '')}">
                <td class="td-num">${mainCount + st.count}</td>
                <td class="td-photo"><img class="print-avatar" src="${pageContext.request.contextPath}/userPhoto?idUser=${e.id}" alt=""/></td>
                <td class="td-nom">${fn:toUpperCase(e.nom)} <span class="ponctuel-tag">PONCTUEL</span></td>
                <td class="td-prenom">${e.prenom}</td>
                <td class="td-type">
                    <c:choose>
                        <c:when test="${e.role.name == 'ELEVEFI'}">FI</c:when>
                        <c:when test="${e.role.name == 'ELEVEFA'}">FA</c:when>
                        <c:otherwise>—</c:otherwise>
                    </c:choose>
                </td>
                <td class="td-check">
                    <c:if test="${p == null or p.statut == 'PRESENT'}"><span class="mark-p">&#10003;</span></c:if>
                </td>
                <td class="td-check">
                    <c:if test="${p != null and p.statut == 'ABSENT'}"><span class="mark-a">&#10007;</span></c:if>
                </td>
                <td class="td-check">
                    <c:if test="${p != null and p.statut == 'EN_RETARD'}"><span class="mark-r">R</span></c:if>
                </td>
                <td class="td-sign" style="font-size:8pt;">
                    <c:if test="${p != null and not empty p.annotation}">${p.annotation}</c:if>
                </td>
            </tr>
        </c:forEach>
    </tbody>
</table>

<%-- Légende --%>
<div class="legend">
    <span class="legend-item"><strong style="color:#1a7a1a;">&#10003;</strong> Présent</span>
    <span class="legend-item"><strong style="color:#cc0000;">&#10007;</strong> Absent</span>
    <span class="legend-item"><strong style="color:#b06000;">R</strong> En retard</span>
    <span class="legend-item" style="background:#e8f4fd;padding:0 3px;border:1px solid #0056b3;">Fond bleu = Absence justifiée (ABJ)</span>
    <span class="legend-item" style="background:#fff8e0;padding:0 3px;border:1px solid #c8a000;">Fond jaune = Étudiant ponctuel</span>
</div>

<%-- Pied de page --%>
<div class="footer">
    <div class="sign-block">
        <div class="sign-line">Signature de l'enseignant</div>
    </div>
    <div class="footer-stamp">
        Imprimé le <%= new java.text.SimpleDateFormat("dd/MM/yyyy 'à' HH:mm").format(new java.util.Date()) %><br>
        IPM Scolarité &mdash; Université Toulouse Capitole
    </div>
</div>

<script>
    // Cacher les images cassées et attendre leur chargement pour lancer l'impression
    document.querySelectorAll('img.print-avatar').forEach(function(img) {
        img.addEventListener('error', function() {
            this.style.visibility = 'hidden';
        });
    });
    window.addEventListener('load', function() {
        var imgs = Array.prototype.slice.call(document.images);
        var pending = imgs.filter(function(i){ return !i.complete; });
        if (pending.length === 0) {
            setTimeout(function() { window.print(); }, 100);
            return;
        }
        var remaining = pending.length;
        pending.forEach(function(i) {
            var done = function() { if (--remaining <= 0) setTimeout(function(){ window.print(); }, 100); };
            i.addEventListener('load',  done);
            i.addEventListener('error', done);
        });
    });
</script>
</body>
</html>
```

---

## `src/main/webapp/WEB-INF/jsp/appel.jsp`
<a id="srcmainwebappweb-infjspappeljsp"></a>

```jsp
<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib prefix="c"   uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<%@ taglib prefix="fn"  uri="http://java.sun.com/jsp/jstl/functions" %>
<jsp:useBean id="userDaoAppel"     class="miage.dao.UserDao"     scope="page" />
<jsp:useBean id="presenceDaoAppel" class="miage.dao.PresenceDao" scope="page" />
<!DOCTYPE html>
<html lang="fr">
<head>
    <title>Appel — IPM Scolarité</title>
    <jsp:include page="/WEB-INF/jsp/partials/head.jsp"/>
</head>
<body>
<jsp:include page="/WEB-INF/jsp/partials/navbar.jsp"/>
<div class="page-wrapper">

    <a href="${pageContext.request.contextPath}/seances" class="back-link"><i class="fas fa-arrow-left"></i> Retour aux séances</a>

    <div class="page-header">
        <div>
            <h1 class="page-title"><i class="fas fa-clipboard-list"></i> Fiche d'Appel</h1>
            <div class="appel-meta">
                <c:if test="${not empty seance.heureDebut}">
                    <c:set var="dtDebut" value="${seance.heureDebut}"/>
                    <fmt:parseDate value="${dtDebut}" pattern="yyyy-MM-dd'T'HH:mm" var="parsedDebut"/>
                    <span><i class="fas fa-calendar-day"></i> <fmt:formatDate value="${parsedDebut}" pattern="dd/MM/yyyy"/></span>
                    <span><i class="fas fa-clock"></i> <fmt:formatDate value="${parsedDebut}" pattern="HH:mm"/>
                    <c:if test="${not empty seance.heureFin}">
                        <c:set var="dtFin" value="${seance.heureFin}"/>
                        <fmt:parseDate value="${dtFin}" pattern="yyyy-MM-dd'T'HH:mm" var="parsedFin"/>
                        – <fmt:formatDate value="${parsedFin}" pattern="HH:mm"/>
                    </c:if>
                    </span>
                </c:if>
                <span><i class="fas fa-chalkboard"></i> <strong>${not empty seance.cours ? seance.cours.nomCours : '—'}</strong></span>
                <c:if test="${not empty seance.enseignant}">
                    <span><i class="fas fa-user-tie"></i> ${seance.enseignant.prenom} ${seance.enseignant.nom}</span>
                </c:if>
            </div>
        </div>
        <div style="display:flex;align-items:center;gap:8px;">
            <c:if test="${seance.appelFait}">
                <span class="badge badge-valide" style="font-size:0.9rem;"><i class="fas fa-check-circle"></i> Appel effectué</span>
            </c:if>
                <button type="button" onclick="window.open('${pageContext.request.contextPath}/appel/print?idSeance=${seance.idSeance}', '_blank')" class="btn btn-outline-secondary no-print">
                    <i class="fas fa-print"></i> Imprimer
                </button>
        </div>
    </div>

    <c:choose>
        <c:when test="${empty etudiants}">
            <div class="card-section"><p class="empty-state">Aucun étudiant inscrit dans les classes de cette séance.</p></div>
        </c:when>
        <c:otherwise>

        <form method="post" action="${pageContext.request.contextPath}/appel">
            <input type="hidden" name="idSeance" value="${seance.idSeance}"/>

            <%-- ABJ --%>
            <c:if test="${not empty declarationMap}">
            <div class="appel-section-abj mb-4">
                <h3><i class="fas fa-check-circle"></i> Absences justifiées (ABJ)</h3>
                <p class="text-sm text-muted mb-3">Ces étudiants ont une déclaration validée — statut enregistré automatiquement.</p>
                <table class="miage-table">
                    <thead><tr><th>Photo</th><th>Étudiant</th><th>FI/FA</th><th>Statut</th><th>Motif</th><th>Période</th></tr></thead>
                    <tbody>
                    <c:forEach var="e" items="${etudiants}">
                        <c:set var="decl" value="${declarationMap[e.id]}"/>
                        <c:if test="${not empty decl}">
                            <input type="hidden" name="idEtudiant"         value="${e.id}"/>
                            <input type="hidden" name="statut_${e.id}"     value="ABSENT"/>
                            <input type="hidden" name="annotation_${e.id}" value="ABJ"/>
                            <tr>
                                <td>
                                    <img src="${pageContext.request.contextPath}/userPhoto?idUser=${e.id}" alt="" class="appel-avatar" onerror="this.style.display='none';this.nextElementSibling.style.display='inline-flex';"/>
                                    <span class="appel-avatar-fallback" style="display:none;">${fn:substring(e.prenom,0,1)}${fn:substring(e.nom,0,1)}</span>
                                </td>
                                <td class="text-bold">${e.prenom} ${e.nom}</td>
                                <td>
                                    <c:choose>
                                        <c:when test="${e.role.name == 'ELEVEFI'}"><span class="badge badge-fi">FI</span></c:when>
                                        <c:when test="${e.role.name == 'ELEVEFA'}"><span class="badge badge-fa">FA</span></c:when>
                                        <c:otherwise>—</c:otherwise>
                                    </c:choose>
                                </td>
                                <td><span class="badge badge-abj"><i class="fas fa-check"></i> ABJ</span></td>
                                <td class="text-sm">${not empty decl.commentaire ? decl.commentaire : '—'}</td>
                                <td class="text-sm text-muted">${decl.dateDebut} → ${decl.dateFin}</td>
                            </tr>
                        </c:if>
                    </c:forEach>
                    </tbody>
                </table>
            </div>
            </c:if>

            <%-- Appel normal --%>
            <div class="card-section">
                <div class="section-title"><i class="fas fa-list-ul"></i> Appel</div>
                <div class="table-responsive">
                <table class="miage-table">
                    <thead><tr><th>Étudiant</th><th>Statut</th><th>Annotation</th><th class="no-print"></th></tr></thead>
                    <tbody>
                    <c:forEach var="e" items="${etudiants}">
                        <c:set var="decl" value="${declarationMap[e.id]}"/>
                        <c:if test="${empty decl}">
                            <c:set var="p" value="${presenceMap[e.id]}"/>
                            <c:set var="isPonctuel" value="${p != null and p.annotation == 'changement de groupe'}"/>
                            <input type="hidden" name="idEtudiant" value="${e.id}"/>
                            <tr class="${isPonctuel ? 'ponctuel-row' : ''} ${p!=null and p.statut=='ABSENT' ? 'row-absent' : (p!=null and p.statut=='EN_RETARD' ? 'row-retard' : '')}">
                                <td>
                                    <div class="appel-student">
                                        <img src="${pageContext.request.contextPath}/userPhoto?idUser=${e.id}" alt="" class="appel-avatar" onerror="this.style.display='none';this.nextElementSibling.style.display='inline-flex';"/>
                                        <span class="appel-avatar-fallback" style="display:none;">${fn:substring(e.prenom,0,1)}${fn:substring(e.nom,0,1)}</span>
                                        <span>${e.prenom} ${e.nom}</span>
                                        <c:if test="${isPonctuel}"><span class="ponctuel-badge">Ponctuel</span></c:if>
                                    </div>
                                </td>
                                <td>
                                    <div class="radio-group">
                                        <label><input type="radio" name="statut_${e.id}" value="PRESENT"   ${(p==null or p.statut=='PRESENT')  ?'checked':''}/> <span class="text-success">Présent</span></label>
                                        <label><input type="radio" name="statut_${e.id}" value="EN_RETARD" ${(p!=null and p.statut=='EN_RETARD')?'checked':''}/> <span class="text-warning">Retard</span></label>
                                        <label><input type="radio" name="statut_${e.id}" value="ABSENT"    ${(p!=null and p.statut=='ABSENT')   ?'checked':''}/> <span class="text-danger">Absent</span></label>
                                    </div>
                                    <span class="print-statut"><c:choose><c:when test="${p!=null and p.statut=='EN_RETARD'}">En retard</c:when><c:when test="${p!=null and p.statut=='ABSENT'}">Absent</c:when><c:otherwise>Présent</c:otherwise></c:choose></span>
                                </td>
                                <td>
                                    <input type="text" name="annotation_${e.id}" value="${p!=null?p.annotation:''}" class="form-control" style="width:220px;" placeholder="Commentaire…"/>
                                    <span class="print-annot">${p!=null?p.annotation:''}</span>
                                </td>
                                <td class="no-print">
                                    <c:if test="${isPonctuel}">
                                        <button type="submit"
                                                formaction="${pageContext.request.contextPath}/appel/etudiant-ponctuel?idSeance=${seance.idSeance}&amp;idEtudiant=${e.id}&amp;actionPonctuelle=retirerPonctuel"
                                                formmethod="post" class="btn btn-outline-danger btn-sm"
                                                onclick="return confirm('Retirer ?');"><i class="fas fa-times"></i></button>
                                    </c:if>
                                </td>
                            </tr>
                        </c:if>
                    </c:forEach>
                    <%-- Ponctuels = présences avec annotation 'changement de groupe' --%>
                    <c:forEach var="pres" items="${presenceDaoAppel.listBySeance(seance)}">
                        <c:if test="${pres.annotation eq 'changement de groupe'}">
                            <c:set var="ep" value="${pres.etudiant}"/>
                            <input type="hidden" name="idEtudiant" value="${ep.id}"/>
                            <tr class="ponctuel-row ${pres.statut=='ABSENT' ? 'row-absent' : (pres.statut=='EN_RETARD' ? 'row-retard' : '')}">
                                <td>
                                    <div class="appel-student">
                                        <img src="${pageContext.request.contextPath}/userPhoto?idUser=${ep.id}" alt="" class="appel-avatar" onerror="this.style.display='none';this.nextElementSibling.style.display='inline-flex';"/>
                                        <span class="appel-avatar-fallback" style="display:none;">${fn:substring(ep.prenom,0,1)}${fn:substring(ep.nom,0,1)}</span>
                                        <span>${ep.prenom} ${ep.nom}</span>
                                        <span class="ponctuel-badge">Ponctuel</span>
                                    </div>
                                </td>
                                <td>
                                    <div class="radio-group">
                                        <label><input type="radio" name="statut_${ep.id}" value="PRESENT"   ${pres.statut=='PRESENT'   ?'checked':''}/> <span class="text-success">Présent</span></label>
                                        <label><input type="radio" name="statut_${ep.id}" value="EN_RETARD" ${pres.statut=='EN_RETARD' ?'checked':''}/> <span class="text-warning">Retard</span></label>
                                        <label><input type="radio" name="statut_${ep.id}" value="ABSENT"    ${pres.statut=='ABSENT'    ?'checked':''}/> <span class="text-danger">Absent</span></label>
                                    </div>
                                    <span class="print-statut"><c:choose><c:when test="${pres.statut=='EN_RETARD'}">En retard</c:when><c:when test="${pres.statut=='ABSENT'}">Absent</c:when><c:otherwise>Présent</c:otherwise></c:choose></span>
                                </td>
                                <td>
                                    <input type="text" name="annotation_${ep.id}" value="${not empty pres.annotation ? pres.annotation : 'changement de groupe'}" class="form-control" style="width:220px;"/>
                                    <span class="print-annot">${not empty pres.annotation ? pres.annotation : 'changement de groupe'}</span>
                                </td>
                                <td class="no-print"><button type="submit"
                                        formaction="${pageContext.request.contextPath}/appel/etudiant-ponctuel?idSeance=${seance.idSeance}&amp;idEtudiant=${ep.id}&amp;actionPonctuelle=retirerPonctuel"
                                        formmethod="post" class="btn btn-outline-danger btn-sm"
                                        onclick="return confirm('Retirer ?');"><i class="fas fa-times"></i></button></td>
                            </tr>
                        </c:if>
                    </c:forEach>
                    </tbody>
                </table>
                </div>
                <div class="mt-16 no-print">
                    <button type="submit" class="btn btn-primary"><i class="fas fa-save"></i> Valider l'appel</button>
                </div>
            </div>
        </form>

        <%-- Ajout ponctuel (changement de groupe) — calcul inline pour rester compatible main --%>
        <div class="card-section appel-ponctuel-section">
            <div class="section-title"><i class="fas fa-user-plus"></i> Ajouter ponctuellement <small class="text-muted">(changement de groupe)</small></div>
            <form method="post" action="${pageContext.request.contextPath}/appel/etudiant-ponctuel" class="form-inline">
                <input type="hidden" name="actionPonctuelle" value="ajouterPonctuel"/>
                <input type="hidden" name="idSeance" value="${seance.idSeance}"/>
                <div class="form-group" style="flex:1;max-width:360px;">
                    <select name="idEtudiant" class="form-control" required>
                        <option value="">— Sélectionner un étudiant —</option>
                        <c:forEach var="u" items="${userDaoAppel.list()}">
                            <c:if test="${u.role.name() eq 'ELEVEFI' or u.role.name() eq 'ELEVEFA'}">
                                <c:set var="dejaInscrit" value="false"/>
                                <c:forEach var="officiel" items="${etudiants}">
                                    <c:if test="${officiel.id == u.id}"><c:set var="dejaInscrit" value="true"/></c:if>
                                </c:forEach>
                                <c:set var="dejaPresence" value="${presenceDaoAppel.findBySeanceAndEtudiant(seance.idSeance, u.id)}"/>
                                <c:if test="${not dejaInscrit and empty dejaPresence}">
                                    <option value="${u.id}">${fn:toUpperCase(u.nom)} ${u.prenom} (${u.role.name() eq 'ELEVEFI' ? 'FI' : 'FA'})</option>
                                </c:if>
                            </c:if>
                        </c:forEach>
                    </select>
                </div>
                <button type="submit" class="btn btn-primary"><i class="fas fa-plus"></i> Ajouter</button>
            </form>
        </div>

        </c:otherwise>
    </c:choose>
</div>
<jsp:include page="/WEB-INF/jsp/partials/scripts.jsp"/>
</body>
</html>
```

---

## `src/main/webapp/WEB-INF/jsp/calendrier.jsp`
<a id="srcmainwebappweb-infjspcalendrierjsp"></a>

```jsp
<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib prefix="c"   uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<%@ taglib prefix="fn"  uri="http://java.sun.com/jsp/jstl/functions" %>
<!DOCTYPE html>
<html lang="fr">
<head>
    <title>Calendrier — IPM Scolarité</title>
    <jsp:include page="/WEB-INF/jsp/partials/head.jsp"/>
</head>
<body>
<jsp:include page="/WEB-INF/jsp/partials/navbar.jsp"/>

<%-- Padding dédié calendrier (variable --cal-page-side dans miage.css) --%>
<div class="page-wrapper-cal">

    <div class="page-header">
        <h1 class="page-title"><i class="fas fa-calendar-alt"></i> Calendrier des séances</h1>
    </div>

    <%-- Layout : grille | panneau latéral --%>
    <div class="cal-layout">

        <%-- ══ Grille calendrier ══════════════════════════════════════════ --%>
        <div class="card-section">
            <div class="cal-nav">
                <a href="?semaine=${semainePrev}" class="btn btn-outline-primary btn-sm">
                    <i class="fas fa-chevron-left"></i> Préc.
                </a>
                <span class="cal-nav-title">
                    Semaine du ${lundi.dayOfMonth}/${lundi.monthValue}
                    au ${vendredi.dayOfMonth}/${vendredi.monthValue}/${vendredi.year}
                </span>
                <a href="?semaine=${semaineNext}" class="btn btn-outline-primary btn-sm">
                    Suiv. <i class="fas fa-chevron-right"></i>
                </a>
            </div>

            <div class="cal-outer">
                <div id="cal-container"
                     data-week-start="${lundi}"
                     data-week-end="${vendredi}"
                     style="display:flex;flex-direction:column;width:100%;">

                    <%-- En-tête jours --%>
                    <div style="display:flex;">
                        <div style="width:52px;flex-shrink:0;border:1px solid #eee;border-right:none;border-bottom:none;background:#f5f5f5;"></div>
                        <div class="cal-day-header">Lun ${jour1.dayOfMonth}/${jour1.monthValue}</div>
                        <div class="cal-day-header">Mar ${jour2.dayOfMonth}/${jour2.monthValue}</div>
                        <div class="cal-day-header">Mer ${jour3.dayOfMonth}/${jour3.monthValue}</div>
                        <div class="cal-day-header">Jeu ${jour4.dayOfMonth}/${jour4.monthValue}</div>
                        <div class="cal-day-header">Ven ${jour5.dayOfMonth}/${jour5.monthValue}</div>
                    </div>

                    <%-- Corps --%>
                    <div class="cal-grid">

                        <div class="cal-time-col">
                            <c:forEach var="h" begin="8" end="18">
                                <div class="cal-hour-label" style="top:${(h-8)*60}px">${h}h</div>
                                <div class="cal-grid-line"  style="top:${(h-8)*60}px"></div>
                            </c:forEach>
                        </div>

                        <%-- Macro : colonne de jour 1 --%>
                        <div class="cal-day-col">
                            <c:forEach var="h" begin="8" end="18"><div class="cal-grid-line" style="top:${(h-8)*60}px"></div></c:forEach>
                            <c:forEach var="seance" items="${day1}">
                                <div class="cal-seance ${seance.appelFait?'done':''}"
                                     data-id-seance="${seance.idSeance}"
                                     data-nom-seance="<c:out value='${not empty seance.cours ? seance.cours.nomCours : "—"}'/>"
                                     data-date-seance="${seance.heureDebut.dayOfMonth}/${seance.heureDebut.monthValue}/${seance.heureDebut.year} à ${seance.heureDebut.hour}h${seance.heureDebut.minute < 10 ? '0' : ''}${seance.heureDebut.minute}"
                                     style="top:${(seance.heureDebut.hour-8)*60+seance.heureDebut.minute}px;height:${seance.heureFin.hour*60+seance.heureFin.minute-seance.heureDebut.hour*60-seance.heureDebut.minute-2}px;">
                                    <div class="cal-seance-name">${not empty seance.cours ? seance.cours.nomCours : '—'}</div>
                                    <div class="cal-seance-time">${seance.heureDebut.hour}h–${seance.heureFin.hour}h</div>
                                    <c:if test="${seance.appelFait}"><div style="color:var(--color-success);font-size:0.7rem;"><i class="fas fa-check"></i> fait</div></c:if>
                                </div>
                            </c:forEach>
                        </div>

                        <%-- Colonne de jour 2 --%>
                        <div class="cal-day-col">
                            <c:forEach var="h" begin="8" end="18"><div class="cal-grid-line" style="top:${(h-8)*60}px"></div></c:forEach>
                            <c:forEach var="seance" items="${day2}">
                                <div class="cal-seance ${seance.appelFait?'done':''}"
                                     data-id-seance="${seance.idSeance}"
                                     data-nom-seance="<c:out value='${not empty seance.cours ? seance.cours.nomCours : "—"}'/>"
                                     data-date-seance="${seance.heureDebut.dayOfMonth}/${seance.heureDebut.monthValue}/${seance.heureDebut.year} à ${seance.heureDebut.hour}h${seance.heureDebut.minute < 10 ? '0' : ''}${seance.heureDebut.minute}"
                                     style="top:${(seance.heureDebut.hour-8)*60+seance.heureDebut.minute}px;height:${seance.heureFin.hour*60+seance.heureFin.minute-seance.heureDebut.hour*60-seance.heureDebut.minute-2}px;">
                                    <div class="cal-seance-name">${not empty seance.cours ? seance.cours.nomCours : '—'}</div>
                                    <div class="cal-seance-time">${seance.heureDebut.hour}h–${seance.heureFin.hour}h</div>
                                    <c:if test="${seance.appelFait}"><div style="color:var(--color-success);font-size:0.7rem;"><i class="fas fa-check"></i> fait</div></c:if>
                                </div>
                            </c:forEach>
                        </div>

                        <%-- Colonne de jour 3 --%>
                        <div class="cal-day-col">
                            <c:forEach var="h" begin="8" end="18"><div class="cal-grid-line" style="top:${(h-8)*60}px"></div></c:forEach>
                            <c:forEach var="seance" items="${day3}">
                                <div class="cal-seance ${seance.appelFait?'done':''}"
                                     data-id-seance="${seance.idSeance}"
                                     data-nom-seance="<c:out value='${not empty seance.cours ? seance.cours.nomCours : "—"}'/>"
                                     data-date-seance="${seance.heureDebut.dayOfMonth}/${seance.heureDebut.monthValue}/${seance.heureDebut.year} à ${seance.heureDebut.hour}h${seance.heureDebut.minute < 10 ? '0' : ''}${seance.heureDebut.minute}"
                                     style="top:${(seance.heureDebut.hour-8)*60+seance.heureDebut.minute}px;height:${seance.heureFin.hour*60+seance.heureFin.minute-seance.heureDebut.hour*60-seance.heureDebut.minute-2}px;">
                                    <div class="cal-seance-name">${not empty seance.cours ? seance.cours.nomCours : '—'}</div>
                                    <div class="cal-seance-time">${seance.heureDebut.hour}h–${seance.heureFin.hour}h</div>
                                    <c:if test="${seance.appelFait}"><div style="color:var(--color-success);font-size:0.7rem;"><i class="fas fa-check"></i> fait</div></c:if>
                                </div>
                            </c:forEach>
                        </div>

                        <%-- Colonne de jour 4 --%>
                        <div class="cal-day-col">
                            <c:forEach var="h" begin="8" end="18"><div class="cal-grid-line" style="top:${(h-8)*60}px"></div></c:forEach>
                            <c:forEach var="seance" items="${day4}">
                                <div class="cal-seance ${seance.appelFait?'done':''}"
                                     data-id-seance="${seance.idSeance}"
                                     data-nom-seance="<c:out value='${not empty seance.cours ? seance.cours.nomCours : "—"}'/>"
                                     data-date-seance="${seance.heureDebut.dayOfMonth}/${seance.heureDebut.monthValue}/${seance.heureDebut.year} à ${seance.heureDebut.hour}h${seance.heureDebut.minute < 10 ? '0' : ''}${seance.heureDebut.minute}"
                                     style="top:${(seance.heureDebut.hour-8)*60+seance.heureDebut.minute}px;height:${seance.heureFin.hour*60+seance.heureFin.minute-seance.heureDebut.hour*60-seance.heureDebut.minute-2}px;">
                                    <div class="cal-seance-name">${not empty seance.cours ? seance.cours.nomCours : '—'}</div>
                                    <div class="cal-seance-time">${seance.heureDebut.hour}h–${seance.heureFin.hour}h</div>
                                    <c:if test="${seance.appelFait}"><div style="color:var(--color-success);font-size:0.7rem;"><i class="fas fa-check"></i> fait</div></c:if>
                                </div>
                            </c:forEach>
                        </div>

                        <%-- Colonne de jour 5 --%>
                        <div class="cal-day-col">
                            <c:forEach var="h" begin="8" end="18"><div class="cal-grid-line" style="top:${(h-8)*60}px"></div></c:forEach>
                            <c:forEach var="seance" items="${day5}">
                                <div class="cal-seance ${seance.appelFait?'done':''}"
                                     data-id-seance="${seance.idSeance}"
                                     data-nom-seance="<c:out value='${not empty seance.cours ? seance.cours.nomCours : "—"}'/>"
                                     data-date-seance="${seance.heureDebut.dayOfMonth}/${seance.heureDebut.monthValue}/${seance.heureDebut.year} à ${seance.heureDebut.hour}h${seance.heureDebut.minute < 10 ? '0' : ''}${seance.heureDebut.minute}"
                                     style="top:${(seance.heureDebut.hour-8)*60+seance.heureDebut.minute}px;height:${seance.heureFin.hour*60+seance.heureFin.minute-seance.heureDebut.hour*60-seance.heureDebut.minute-2}px;">
                                    <div class="cal-seance-name">${not empty seance.cours ? seance.cours.nomCours : '—'}</div>
                                    <div class="cal-seance-time">${seance.heureDebut.hour}h–${seance.heureFin.hour}h</div>
                                    <c:if test="${seance.appelFait}"><div style="color:var(--color-success);font-size:0.7rem;"><i class="fas fa-check"></i> fait</div></c:if>
                                </div>
                            </c:forEach>
                        </div>

                    </div><%-- end cal-grid --%>
                </div>
            </div>

            <div class="cal-legend mt-3">
                <span><span class="cal-legend-dot" style="background:var(--cal-seance-bg);border:1px solid var(--cal-seance-border);"></span> Appel à faire / Cours à venir</span>
                <span><span class="cal-legend-dot" style="background:var(--cal-done-bg);border:1px solid var(--cal-done-border);"></span> Appel effectué</span>
            </div>
        </div><%-- end .card-section calendrier --%>

        <%-- ══ Panneau latéral ════════════════════════════════════════════ --%>
        <div class="cal-side-panel" id="side-panel">
            <div class="cal-side-panel-header">
                <span class="cal-side-panel-title" id="panel-title">
                    <i class="fas fa-clipboard-list"></i> Détail de la séance
                </span>
                <button class="btn btn-link btn-sm" id="close-panel"
                        style="color:var(--color-muted);padding:0;">
                    <i class="fas fa-times fa-lg"></i>
                </button>
            </div>
            <div class="cal-side-panel-body" id="side-panel-body">
                <p class="empty-state">Cliquez sur une séance pour afficher les détails.</p>
            </div>
        </div>

    </div><%-- end .cal-layout --%>
</div><%-- end .page-wrapper-cal --%>

<jsp:include page="/WEB-INF/jsp/partials/scripts.jsp"/>
<script>
var CTX = '${pageContext.request.contextPath}';
var USER_ROLE = '${sessionScope.user.role.name}'; // Récupération du rôle

/* ── Ligne rouge heure courante ───────────────────────────────── */
(function() {
    var container = document.getElementById('cal-container');
    if (!container) return;
    function localDate(s) { var p=s.split('-'); return new Date(+p[0],+p[1]-1,+p[2]); }
    var ws = localDate(container.dataset.weekStart);
    var we = localDate(container.dataset.weekEnd);
    we.setHours(23,59,59,999);
    var now = new Date();
    if (now < ws || now > we) return;
    var h = now.getHours(), m = now.getMinutes();
    if (h < 8 || h >= 18) return;
    var top = (h - 8) * 60 + m;
    var jd  = now.getDay();
    if (jd < 1 || jd > 5) return;
    var cols = document.querySelectorAll('.cal-day-col');
    if (jd - 1 >= cols.length) return;
    var line = document.createElement('div');
    line.className = 'cal-time-now';
    line.style.top  = top + 'px';
    cols[jd - 1].appendChild(line);
})();

/* ── Panneau latéral de détail ───────────────────────────────── */
document.querySelectorAll('.cal-seance').forEach(function(el) {
    el.addEventListener('click', function(e) {
        e.stopPropagation();
        var id   = this.dataset.idSeance;
        var name = this.dataset.nomSeance || (this.querySelector('.cal-seance-name') ? this.querySelector('.cal-seance-name').textContent.trim() : 'Séance');
        var date = this.dataset.dateSeance || '';
        openPanel(id, name, date);
    });
});

document.getElementById('close-panel').addEventListener('click', function() {
    document.getElementById('side-panel').classList.remove('open');
});

function openPanel(idSeance, nomSeance, dateSeance) {
    var panel = document.getElementById('side-panel');
    var body  = document.getElementById('side-panel-body');
    var title = document.getElementById('panel-title');

    // Comportement ÉTUDIANT (Déclaration d'absence)
    if (USER_ROLE === 'ELEVEFI' || USER_ROLE === 'ELEVEFA') {
        title.innerHTML = '<i class="fas fa-calendar-plus"></i> Déclarer une absence';
        panel.classList.add('open');
        
        var htmlForm = '<div style="padding:16px;">' +
            '<p class="text-muted text-sm mb-3">Sélectionnez le motif pour déclarer votre absence à ce cours. Votre demande sera envoyée à la scolarité et l\'enseignant sera notifié.</p>' +
            '<div class="alert alert-info" style="font-size:0.95rem; padding:10px 14px; margin-bottom:20px; background-color:#e8f4fd; border-left:4px solid #0056b3; border-radius:4px;">' +
                '<strong style="color:#0056b3;">' + nomSeance + '</strong><br/>' +
                '<i class="far fa-clock" style="color:#0056b3; margin-top:6px;"></i> ' + dateSeance +
            '</div>' +
            '<form method="post" action="' + CTX + '/justificatif" enctype="multipart/form-data">' +
                '<input type="hidden" name="action" value="demande_seance"/>' +
                '<input type="hidden" name="idSeance" value="' + idSeance + '"/>' +
                '<div class="form-group">' +
                    '<label class="form-label">Motif de l\'absence <span class="text-danger">*</span></label>' +
                    '<input type="text" name="motif" class="form-control" placeholder="Ex : Maladie, Transport, Convocation..." required/>' +
                '</div>' +
                '<div class="form-group">' +
                    '<label class="form-label">Justificatif PDF <small class="text-muted">(Optionnel)</small></label>' +
                    '<input type="file" name="fichierPdf" class="form-control" accept=".pdf"/>' +
                '</div>' +
                '<button type="submit" class="btn btn-primary btn-block mt-4"><i class="fas fa-paper-plane"></i> Envoyer la demande</button>' +
            '</form>' +
        '</div>';
        
        body.innerHTML = htmlForm;
        return;
    }

    // Comportement STAFF & ENSEIGNANT (Faire l'appel)
    title.innerHTML = '<i class="fas fa-clipboard-list"></i> ' +
        nomSeance.replace(/</g,'&lt;').replace(/>/g,'&gt;');
    panel.classList.add('open');
    body.innerHTML  = '<div style="text-align:center;padding:40px 16px;color:#aaa;">' +
        '<i class="fas fa-spinner fa-spin fa-2x"></i>' +
        '<p style="margin-top:12px;">Chargement…</p></div>';

    /* Récupère la page /appel et extrait .page-wrapper (réutilisation totale) */
    fetch(CTX + '/appel?idSeance=' + encodeURIComponent(idSeance), { credentials: 'same-origin' })
        .then(function(r) {
            if (!r.ok) throw new Error('HTTP ' + r.status);
            /* Détecte un redirect vers /home ou /connection (rôle non autorisé) */
            var finalPath = new URL(r.url).pathname;
            if (finalPath === CTX + '/home' || finalPath === '/home' ||
                finalPath === CTX + '/connection' || finalPath === '/connection') {
                body.innerHTML =
                    '<div style="text-align:center;padding:32px 16px;color:var(--color-muted);">' +
                    '<i class="fas fa-eye-slash fa-2x"></i>' +
                    '<p style="margin-top:12px;">Vous n\'avez pas accès à la fiche d\'appel.</p>' +
                    '<a href="' + CTX + '/appel?idSeance=' + idSeance + '" class="btn btn-outline-primary btn-sm mt-8">' +
                    '<i class="fas fa-external-link-alt"></i> Ouvrir en plein écran</a>' +
                    '</div>';
                return Promise.resolve(null);
            }
            return r.text();
        })
        .then(function(html) {
            if (!html) return;
            var doc     = new DOMParser().parseFromString(html, 'text/html');
            var wrapper = doc.querySelector('.page-wrapper');
            body.innerHTML = wrapper
                ? wrapper.innerHTML
                : '<p class="text-danger">Contenu non disponible.</p>';
        })
        .catch(function(err) {
            body.innerHTML = '<p class="text-danger"><i class="fas fa-exclamation-triangle"></i> ' +
                'Erreur : ' + err.message + '</p>';
        });
}
</script>
</body>
</html>
```

---

## `src/main/webapp/WEB-INF/jsp/classeDetail.jsp`
<a id="srcmainwebappweb-infjspclassedetailjsp"></a>

```jsp
<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html lang="fr">
<head>
    <title>${classe.nomClasse} — IPM Scolarité</title>
    <jsp:include page="/WEB-INF/jsp/partials/head.jsp"/>
</head>
<body>
<jsp:include page="/WEB-INF/jsp/partials/navbar.jsp"/>
<div class="page-wrapper">
    <a href="${pageContext.request.contextPath}/classes" class="back-link"><i class="fas fa-arrow-left"></i> Retour aux classes</a>
    <div class="page-header">
        <h1 class="page-title"><i class="fas fa-chalkboard"></i> ${classe.nomClasse}</h1>
        <form method="post" action="${pageContext.request.contextPath}/classe" class="form-inline">
            <input type="hidden" name="action" value="rename-class"/>
            <input type="hidden" name="idClasse" value="${classe.idClasse}"/>
            <input type="text" name="nomClasse" value="${classe.nomClasse}" class="form-control" style="width:200px;" required/>
            <button type="submit" class="btn btn-secondary btn-sm ml-2"><i class="fas fa-save"></i> Renommer</button>
        </form>
    </div>

    <%-- Section élèves --%>
    <div class="card-section">
        <div class="section-title"><i class="fas fa-user-graduate"></i> Élèves inscrits (${classe.eleves.size()})</div>
        <form method="post" action="${pageContext.request.contextPath}/classe" class="form-inline mb-4">
            <input type="hidden" name="action" value="add-eleve"/>
            <input type="hidden" name="idClasse" value="${classe.idClasse}"/>
            <div class="form-group" style="flex:1;max-width:320px;">
                <select name="idUser" class="form-control" required>
                    <option value="">— Choisir un étudiant à ajouter —</option>
                    <%-- CORRECTION ICI : On utilise notEnrolled (envoyé par le Controller) --%>
                    <c:forEach var="u" items="${notEnrolled}">
                        <option value="${u.id}">${u.prenom} ${u.nom} (${u.role.name})</option>
                    </c:forEach>
                </select>
            </div>
            <button type="submit" class="btn btn-primary"><i class="fas fa-user-plus"></i> Ajouter</button>
        </form>
        <c:choose>
            <c:when test="${empty classe.eleves}"><p class="empty-state">Aucun élève inscrit.</p></c:when>
            <c:otherwise>
            <div class="table-responsive">
            <table class="miage-table">
                <thead><tr><th>Prénom</th><th>Nom</th><th>E-mail</th><th class="text-center">Retirer</th></tr></thead>
                <tbody>
                <c:forEach var="e" items="${classe.eleves}">
                    <tr>
                        <td>${e.prenom}</td><td>${e.nom}</td><td class="text-muted text-sm">${e.mail}</td>
                        <td class="text-center">
                            <form method="post" action="${pageContext.request.contextPath}/classe">
                                <input type="hidden" name="action" value="remove-eleve"/>
                                <input type="hidden" name="idClasse" value="${classe.idClasse}"/>
                                <input type="hidden" name="idUser" value="${e.id}"/>
                                <button type="submit" class="btn btn-outline-danger btn-sm"><i class="fas fa-times"></i></button>
                            </form>
                        </td>
                    </tr>
                </c:forEach>
                </tbody>
            </table>
            </div>
            </c:otherwise>
        </c:choose>
    </div>

    <%-- Section groupes --%>
    <div class="card-section">
        <div class="section-title"><i class="fas fa-sitemap"></i> Groupes de TD (${classe.groupes.size()})</div>
        <form method="post" action="${pageContext.request.contextPath}/classe" class="form-inline mb-4">
            <input type="hidden" name="action" value="create-groupe"/>
            <input type="hidden" name="idClasse" value="${classe.idClasse}"/>
            <div class="form-group" style="flex:1;max-width:220px;">
                <input type="text" name="nomGroupe" class="form-control" placeholder="Ex : TD1" required/>
            </div>
            <button type="submit" class="btn btn-primary"><i class="fas fa-plus"></i> Créer</button>
        </form>
        <c:choose>
            <c:when test="${empty classe.groupes}"><p class="empty-state">Aucun groupe créé.</p></c:when>
            <c:otherwise>
            <div class="table-responsive">
            <table class="miage-table">
                <thead><tr><th>Nom</th><th class="text-center">Élèves</th><th></th><th></th></tr></thead>
                <tbody>
                <c:forEach var="g" items="${classe.groupes}">
                    <tr>
                        <td>
                            <form method="post" action="${pageContext.request.contextPath}/classe" style="display:flex;gap:6px;">
                                <input type="hidden" name="action" value="rename-groupe"/>
                                <input type="hidden" name="idGroupe" value="${g.idGroupe}"/>
                                <input type="hidden" name="idClasse" value="${classe.idClasse}"/>
                                <input type="text" name="nomGroupe" value="${g.nomGroupe}" class="form-control" style="width:130px;" required/>
                                <button type="submit" class="btn btn-secondary btn-sm"><i class="fas fa-save"></i></button>
                            </form>
                        </td>
                        <td class="text-center"><span class="badge badge-abj">${g.eleves.size()}</span></td>
                        <td><a href="${pageContext.request.contextPath}/groupe-eleves?idGroupe=${g.idGroupe}" class="btn btn-outline-primary btn-sm"><i class="fas fa-user-friends"></i> Élèves</a></td>
                        <td><form method="post" action="${pageContext.request.contextPath}/classe">
                            <input type="hidden" name="action" value="delete-groupe"/>
                            <input type="hidden" name="idGroupe" value="${g.idGroupe}"/>
                            <input type="hidden" name="idClasse" value="${classe.idClasse}"/>
                            <button type="submit" class="btn btn-outline-danger btn-sm" onclick="return confirm('Supprimer ?');"><i class="fas fa-trash"></i></button>
                        </form></td>
                    </tr>
                </c:forEach>
                </tbody>
            </table>
            </div>
            </c:otherwise>
        </c:choose>
    </div>
</div>
<jsp:include page="/WEB-INF/jsp/partials/scripts.jsp"/>
</body>
</html>
```

---

## `src/main/webapp/WEB-INF/jsp/classeEleves.jsp`
<a id="srcmainwebappweb-infjspclasseelevesjsp"></a>

```jsp
<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html lang="fr">
<head>
    <title>Élèves de la classe — IPM Scolarité</title>
    <jsp:include page="/WEB-INF/jsp/partials/head.jsp"/>
</head>
<body>
<jsp:include page="/WEB-INF/jsp/partials/navbar.jsp"/>
<div class="page-wrapper">
    <a href="${pageContext.request.contextPath}/classes" class="back-link"><i class="fas fa-arrow-left"></i> Retour aux classes</a>
    <div class="page-header">
        <h1 class="page-title"><i class="fas fa-users"></i> Élèves — ${classe.nomClasse}</h1>
    </div>
    <div class="card-section">
        <div class="table-responsive">
        <table class="miage-table">
            <thead><tr><th>Prénom</th><th>Nom</th><th>E-mail</th><th class="text-center">Statut</th><th class="text-center">Action</th></tr></thead>
            <tbody>
            <c:forEach var="u" items="${utilisateurs}">
                <c:set var="inscrit" value="false"/>
                <c:forEach var="e" items="${classe.eleves}">
                    <c:if test="${e.id == u.id}"><c:set var="inscrit" value="true"/></c:if>
                </c:forEach>
                <tr>
                    <td>${u.prenom}</td><td>${u.nom}</td><td class="text-sm text-muted">${u.mail}</td>
                    <td class="text-center">
                        <c:choose>
                            <c:when test="${inscrit}"><span class="badge badge-valide">Dans la classe</span></c:when>
                            <c:otherwise><span class="badge badge-refuse">Non inscrit</span></c:otherwise>
                        </c:choose>
                    </td>
                    <td class="text-center">
                        <c:choose>
                            <c:when test="${inscrit}">
                                <form method="post" action="${pageContext.request.contextPath}/classe-eleves">
                                    <input type="hidden" name="action" value="remove"/>
                                    <input type="hidden" name="idClasse" value="${classe.idClasse}"/>
                                    <input type="hidden" name="idUser" value="${u.id}"/>
                                    <button type="submit" class="btn btn-outline-danger btn-sm"><i class="fas fa-times"></i> Retirer</button>
                                </form>
                            </c:when>
                            <c:otherwise>
                                <form method="post" action="${pageContext.request.contextPath}/classe-eleves">
                                    <input type="hidden" name="action" value="add"/>
                                    <input type="hidden" name="idClasse" value="${classe.idClasse}"/>
                                    <input type="hidden" name="idUser" value="${u.id}"/>
                                    <button type="submit" class="btn btn-outline-primary btn-sm"><i class="fas fa-plus"></i> Ajouter</button>
                                </form>
                            </c:otherwise>
                        </c:choose>
                    </td>
                </tr>
            </c:forEach>
            </tbody>
        </table>
        </div>
    </div>
</div>
<jsp:include page="/WEB-INF/jsp/partials/scripts.jsp"/>
</body>
</html>
```

---

## `src/main/webapp/WEB-INF/jsp/classes.jsp`
<a id="srcmainwebappweb-infjspclassesjsp"></a>

```jsp
<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html lang="fr">
<head>
    <title>Classes — IPM Scolarité</title>
    <jsp:include page="/WEB-INF/jsp/partials/head.jsp"/>
</head>
<body>
<jsp:include page="/WEB-INF/jsp/partials/navbar.jsp"/>
<div class="page-wrapper">
    <div class="page-header">
        <h1 class="page-title"><i class="fas fa-chalkboard"></i> Gestion des classes</h1>
    </div>
    <div class="card-section">
        <c:if test="${not readOnly}">
        <div class="section-title"><i class="fas fa-plus-circle"></i> Nouvelle classe</div>
        <form method="post" action="${pageContext.request.contextPath}/classes" class="form-inline mb-4">
            <input type="hidden" name="action" value="create"/>
            <div class="form-group" style="flex:1;max-width:320px;">
                <input type="text" name="nomClasse" class="form-control" placeholder="Ex : M2 MIAGE FI" required/>
            </div>
            <button type="submit" class="btn btn-primary"><i class="fas fa-plus"></i> Créer</button>
        </form>
        <hr class="divider">
        </c:if>
        <div class="section-title"><i class="fas fa-list"></i> Classes existantes</div>
        <c:choose>
            <c:when test="${empty classes}"><p class="empty-state">Aucune classe créée.</p></c:when>
            <c:otherwise>
            <div class="table-responsive">
            <table class="miage-table">
                <thead><tr><th>Nom</th><th class="text-center">Élèves</th><th></th><c:if test="${not readOnly}"><th></th></c:if></tr></thead>
                <tbody>
                <c:forEach var="cl" items="${classes}">
                    <tr>
                        <td class="text-bold">${cl.nomClasse}</td>
                        <td class="text-center"><span class="badge badge-abj">${cl.eleves.size()}</span></td>
                        <td><a href="${pageContext.request.contextPath}/classe?idClasse=${cl.idClasse}" class="btn btn-outline-primary btn-sm"><i class="fas fa-users"></i> Gérer</a></td>
                        <c:if test="${not readOnly}">
                        <td><form method="post" action="${pageContext.request.contextPath}/classes">
                            <input type="hidden" name="action" value="delete"/><input type="hidden" name="id" value="${cl.idClasse}"/>
                            <button type="submit" class="btn btn-outline-danger btn-sm" onclick="return confirm('Supprimer ?');"><i class="fas fa-trash"></i></button>
                        </form></td>
                        </c:if>
                    </tr>
                </c:forEach>
                </tbody>
            </table>
            </div>
            </c:otherwise>
        </c:choose>
    </div>
</div>
<jsp:include page="/WEB-INF/jsp/partials/scripts.jsp"/>
</body>
</html>
```

---

## `src/main/webapp/WEB-INF/jsp/connectionForm.jsp`
<a id="srcmainwebappweb-infjspconnectionformjsp"></a>

```jsp
<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html lang="fr">
<head>
    <title>Connexion — IPM Scolarité</title>
    <jsp:include page="/WEB-INF/jsp/partials/head.jsp"/>
</head>
<body style="padding-top:0;">
<div class="auth-page">
    <div class="auth-card">
        <div class="text-center mb-4">
            <i class="fas fa-university fa-2x text-primary"></i>
            <h1 class="auth-title mt-2">IPM Scolarité</h1>
            <p class="auth-subtitle">Connectez-vous à votre espace</p>
        </div>

        <c:if test="${not empty sessionScope.error_msg}">
            <div class="alert alert-danger">
                <i class="fas fa-exclamation-circle"></i> ${sessionScope.error_msg}
            </div>
        </c:if>

        <form method="post" action="${pageContext.request.contextPath}/connection">
            <div class="form-group">
                <label class="form-label"><i class="fas fa-envelope text-primary"></i> Adresse e-mail</label>
                <input type="email" name="email" class="form-control"
                       placeholder="prenom.nom@universite.fr" required autofocus/>
            </div>
            <div class="form-group">
                <label class="form-label"><i class="fas fa-lock text-primary"></i> Mot de passe</label>
                <input type="password" name="pwd" class="form-control" placeholder="••••••••" required/>
            </div>
            <button type="submit" class="btn btn-primary btn-block mt-3">
                <i class="fas fa-sign-in-alt"></i> Se connecter
            </button>
        </form>

        <hr class="auth-divider">
        <div class="auth-footer">
            <a href="${pageContext.request.contextPath}/forgot-password">Mot de passe oublié ?</a>
            &nbsp;·&nbsp;
            <a href="${pageContext.request.contextPath}/registration">Créer un compte</a>
        </div>
    </div>
</div>
<jsp:include page="/WEB-INF/jsp/partials/scripts.jsp"/>
</body>
</html>
```

---

## `src/main/webapp/WEB-INF/jsp/cours.jsp`
<a id="srcmainwebappweb-infjspcoursjsp"></a>

```jsp
<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/functions" prefix="fn" %>
<!DOCTYPE html>
<html lang="fr">
<head>
    <meta charset="UTF-8">
    <title>Gestion des cours</title>
    <style>
        details > summary { cursor: pointer; user-select: none; }
        details[open] > summary { font-weight: bold; }
        .seances-list { margin: 6px 0 0 16px; padding: 0; list-style: disc; }
        .seances-list li { padding: 2px 0; font-size: 0.92em; color: #333; }
        .btn-edit-toggle { background: none; border: none; cursor: pointer; color: #2980b9; text-decoration: underline; font-size: 0.95em; }
        .edit-form { display: none; margin-top: 4px; }
        .edit-form.active { display: flex; gap: 6px; align-items: center; }
        .edit-form input[type=text] { padding: 3px 6px; font-size: 0.95em; border: 1px solid #aaa; border-radius: 3px; }
        .edit-form button { padding: 3px 10px; font-size: 0.9em; border-radius: 3px; cursor: pointer; }
        tr.inactif td { opacity: 0.55; }
    </style>
</head>
<body style="padding: 24px;">

    <nav>
        <a href="${pageContext.request.contextPath}/home">← Accueil</a> |
        <a href="${pageContext.request.contextPath}/classes">Classes</a> |
        <a href="${pageContext.request.contextPath}/groupes">Groupes</a> |
        <a href="${pageContext.request.contextPath}/utilisateurs">Utilisateurs</a> |
        <a href="${pageContext.request.contextPath}/seances">Séances</a>
    </nav>

    <h2>Gestion des cours</h2>

    <%-- ===== Formulaire de création ===== --%>
    <form method="post" action="${pageContext.request.contextPath}/cours">
        <input type="hidden" name="action" value="create"/>
        <p>
            <label>Nom du cours<br/>
                <input type="text" name="nomCours" placeholder="ex: Algorithmique" required/>
            </label>
            &nbsp;
            <button type="submit">Ajouter le cours</button>
        </p>
    </form>

    <%-- ===== Tableau des cours ===== --%>
    <h3>Cours existants</h3>
    <table border="1" cellpadding="8">
        <thead>
            <tr>
                <th>Séances associées</th>
                <th>Statut</th>
            </tr>
        </thead>
        <tbody>
            <c:forEach var="c" items="${cours}">
                <tr class="${c.actif ? '' : 'inactif'}">

                    <%-- ===== Nom + formulaire de modification inline ===== --%>
                    <td>
                        <span id="label-${c.idCours}">${c.nomCours}</span>
                        <br/>
                        <button class="btn-edit-toggle" onclick="toggleEdit(${c.idCours})">✏ Modifier</button>

                        <form method="post" action="${pageContext.request.contextPath}/cours"
                              class="edit-form" id="edit-form-${c.idCours}">
                            <input type="hidden" name="action"  value="update"/>
                            <input type="hidden" name="idCours" value="${c.idCours}"/>
                            <input type="text"   name="nomCours" value="${c.nomCours}" required/>
                            <button type="submit">Valider</button>
                            <button type="button" onclick="toggleEdit(${c.idCours})">Annuler</button>
                        </form>
                    </td>

                    <%-- ===== Liste déroulante des séances ===== --%>
                    <td>
                        <c:choose>
                            <c:when test="${not empty c.seances}">
                                <details>
                                    <summary>${fn:length(c.seances)} séance(s) — cliquer pour afficher</summary>
                                    <ul class="seances-list">
                                        <c:forEach var="s" items="${c.seances}">
                                            <li>
                                                ${s.heureDebut} → ${s.heureFin}
                                                <c:if test="${not empty s.enseignant}">
                                                    (${s.enseignant.prenom} ${s.enseignant.nom})
                                                </c:if>
                                            </li>
                                        </c:forEach>
                                    </ul>
                                </details>
                            </c:when>
                            <c:otherwise>
                                <em style="color: #999;">Aucune séance</em>
                            </c:otherwise>
                        </c:choose>
                    </td>

                    <%-- ===== Activation / Désactivation ===== --%>
                    <td>
                        <c:choose>
                            <c:when test="${c.actif}">
                                <span style="color: green;">✔ Actif</span>
                                &nbsp;
                                <form method="post" action="${pageContext.request.contextPath}/cours" style="display:inline;">
                                    <input type="hidden" name="action"  value="desactiver"/>
                                    <input type="hidden" name="idCours" value="${c.idCours}"/>
                                    <button type="submit" style="color: #c0392b; cursor: pointer;">Désactiver</button>
                                </form>
                            </c:when>
                            <c:otherwise>
                                <span style="color: #999;">✘ Inactif</span>
                                &nbsp;
                                <form method="post" action="${pageContext.request.contextPath}/cours" style="display:inline;">
                                    <input type="hidden" name="action"  value="activer"/>
                                    <input type="hidden" name="idCours" value="${c.idCours}"/>
                                    <button type="submit" style="color: green; cursor: pointer;">Activer</button>
                                </form>
                            </c:otherwise>
                        </c:choose>
                    </td>

                </tr>
            </c:forEach>
            <c:if test="${empty cours}">
                <tr><td colspan="3">Aucun cours créé.</td></tr>
            </c:if>
        </tbody>
    </table>

    <script>
        function toggleEdit(id) {
            var form = document.getElementById('edit-form-' + id);
            form.classList.toggle('active');
        }
    </script>
</body>
</html>
```

---

## `src/main/webapp/WEB-INF/jsp/createUserForm.jsp`
<a id="srcmainwebappweb-infjspcreateuserformjsp"></a>

```jsp
<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html lang="fr">
<head>
    <title>Inscription — IPM Scolarité</title>
    <jsp:include page="/WEB-INF/jsp/partials/head.jsp"/>
</head>
<body style="padding-top:0;">
<div class="auth-page">
    <div class="auth-card auth-card-wide">
        <div class="text-center mb-4">
            <i class="fas fa-user-plus fa-2x text-primary"></i>
            <h1 class="auth-title mt-2">Créer un compte</h1>
            <p class="auth-subtitle">Rejoignez la plateforme IPM Scolarité</p>
        </div>

        <c:if test="${not empty sessionScope.error_msg}">
            <div class="alert alert-danger">
                <i class="fas fa-exclamation-circle"></i> ${sessionScope.error_msg}
            </div>
        </c:if>

        <form method="post" action="${pageContext.request.contextPath}/registration"
              enctype="multipart/form-data">
            <div class="form-row form-row-2">
                <div class="form-group">
                    <label class="form-label">Prénom</label>
                    <input type="text" name="prenom" class="form-control" placeholder="Jean" required/>
                </div>
                <div class="form-group">
                    <label class="form-label">Nom</label>
                    <input type="text" name="nom" class="form-control" placeholder="Dupont" required/>
                </div>
            </div>
            <div class="form-row form-row-2">
                <div class="form-group">
                    <label class="form-label"><i class="fas fa-envelope text-primary"></i> E-mail</label>
                    <input type="email" name="email" class="form-control"
                           placeholder="prenom.nom@universite.fr" required/>
                </div>
                <div class="form-group">
                    <label class="form-label"><i class="fas fa-calendar text-primary"></i> Date de naissance</label>
                    <input type="date" name="birthdate" class="form-control" required/>
                </div>
            </div>
            <div class="form-row form-row-2">
                <div class="form-group">
                    <label class="form-label"><i class="fas fa-lock text-primary"></i> Mot de passe <small class="text-muted">(8 car. min.)</small></label>
                    <input type="password" name="pwd" class="form-control"
                           placeholder="••••••••" minlength="8" required/>
                </div>
                <div class="form-group">
                    <label class="form-label"><i class="fas fa-image text-primary"></i> Photo de profil</label>
                    <input type="file" name="picture" class="form-control"
                           accept="image/png, image/jpeg"/>
                </div>
            </div>

            <hr class="auth-divider">
            <div class="d-flex gap-8">
                <button type="submit" class="btn btn-primary flex-1">
                    <i class="fas fa-user-plus"></i> Créer le compte
                </button>
                <a href="${pageContext.request.contextPath}/connection" class="btn btn-secondary">
                    Annuler
                </a>
            </div>
        </form>

        <div class="auth-footer">
            Déjà un compte ? <a href="${pageContext.request.contextPath}/connection">Se connecter</a>
        </div>
    </div>
</div>
<jsp:include page="/WEB-INF/jsp/partials/scripts.jsp"/>
</body>
</html>
```

---

## `src/main/webapp/WEB-INF/jsp/enseignantStats.jsp`
<a id="srcmainwebappweb-infjspenseignantstatsjsp"></a>

```jsp
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
    <%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
        <%@ taglib uri="http://java.sun.com/jsp/jstl/fmt" prefix="fmt" %>
            <!DOCTYPE html>
            <html lang="fr">

            <head>
                <meta charset="UTF-8" />
                <title>Statistiques d'Absences</title>
            </head>

            <body style="padding:24px; font-family:Arial,sans-serif; max-width:800px;">
                <h2>Statistiques d'Absences d'un Étudiant</h2>

                <form action="${pageContext.request.contextPath}/enseignant/statistiques-absences" method="GET"
                    style="margin-bottom: 24px; padding: 12px; border: 1px solid #ccc;">
                    <div style="margin-bottom: 12px;">
                        <label for="etudiantId">Étudiant :</label><br>
                        <select name="etudiantId" id="etudiantId" style="width: 100%; padding: 4px;" required>
                            <option value="">-- Sélectionner un étudiant --</option>
                            <c:forEach var="etudiant" items="${etudiants}">
                                <option value="${etudiant.id}" ${etudiant.id==selectedEtudiantId ? 'selected' : '' }>
                                    ${etudiant.nom} ${etudiant.prenom}</option>
                            </c:forEach>
                        </select>
                    </div>

                    <div style="margin-bottom: 12px;">
                        <label for="cours">Cours :</label><br>
                        <select name="cours" id="cours" style="width: 100%; padding: 4px;">
                            <option value="">-- Tous les cours --</option>
                            <c:forEach var="c" items="${cours}">
                                <option value="${c}" ${c==selectedCours ? 'selected' : '' }>${c}</option>
                            </c:forEach>
                        </select>
                    </div>

                    <button type="submit"
                        style="padding: 8px 16px; background-color: #007bff; color: white; border: none; cursor: pointer;">
                        Rechercher
                    </button>
                    <a href="${pageContext.request.contextPath}/"
                        style="margin-left: 12px; text-decoration: none;">Retour au tableau de bord</a>
                </form>

                <c:if test="${not empty selectedEtudiant}">
                    <h3>Résultats pour ${selectedEtudiant.nom} ${selectedEtudiant.prenom}
                        <c:if test="${not empty selectedCours}"> en ${selectedCours}</c:if>
                    </h3>

                    <div style="background-color: #f8f9fa; padding: 16px; margin-bottom: 24px; border-radius: 4px;">
                        <p><strong>Taux d'absence : </strong>
                            <fmt:formatNumber value="${tauxAbsence}" maxFractionDigits="2" /> %
                        </p>
                        <p style="font-size: 0.9em; color: #555;">(Basé sur ${totalAbsences} absence(s) sur
                            ${totalAppels} appel(s) effectué(s))</p>
                        <p><strong>Taux de retard : </strong>
                            <fmt:formatNumber value="${tauxRetard}" maxFractionDigits="2" /> %
                        </p>
                        <p style="font-size: 0.9em; color: #555;">(Basé sur ${totalRetards} retard(s) sur ${totalAppels}
                            appel(s) effectué(s))</p>
                    </div>

                    <h4>Liste des Absences et Retards</h4>
                    <c:choose>
                        <c:when test="${empty infractions}">
                            <p>Aucune absence ou retard pour cet étudiant.</p>
                        </c:when>
                        <c:otherwise>
                            <table border="1" cellpadding="8" style="border-collapse: collapse; width: 100%;">
                                <thead>
                                    <tr>
                                        <th>Séance</th>
                                        <th>Date</th>
                                        <th>Statut</th>
                                        <th>Annotation</th>
                                    </tr>
                                </thead>
                                <tbody>
                                    <c:forEach var="infraction" items="${infractions}">
                                        <tr>
                                            <td>${infraction.seance.cours.nomCours}</td>
                                            <td>
                                                <fmt:formatNumber pattern="00"
                                                    value="${infraction.seance.heureDebut.dayOfMonth}" />/
                                                <fmt:formatNumber pattern="00"
                                                    value="${infraction.seance.heureDebut.monthValue}" />
                                                /${infraction.seance.heureDebut.year} à
                                                <fmt:formatNumber pattern="00"
                                                    value="${infraction.seance.heureDebut.hour}" /> h
                                            </td>
                                            <td>${infraction.statut}</td>
                                            <td>${infraction.annotation}</td>
                                        </tr>
                                    </c:forEach>
                                </tbody>
                            </table>
                        </c:otherwise>
                    </c:choose>
                </c:if>
            </body>

            </html>
```

---

## `src/main/webapp/WEB-INF/jsp/error.jsp`
<a id="srcmainwebappweb-infjsperrorjsp"></a>

```jsp
<%@ page contentType="text/html;charset=UTF-8" %>
<!DOCTYPE html>
<html lang="fr">
<head>
    <title>Erreur — IPM Scolarité</title>
    <jsp:include page="/WEB-INF/jsp/partials/head.jsp"/>
</head>
<body style="padding-top:0;">
<div class="error-page">
    <div>
        <i class="fas fa-exclamation-triangle fa-3x text-primary mb-3"></i>
        <h1>Oups !</h1>
        <p>Une erreur inattendue s'est produite.</p>
        <a href="javascript:history.back()" class="btn btn-outline-primary mr-2">
            <i class="fas fa-arrow-left"></i> Retour
        </a>
        <a href="${pageContext.request.contextPath}/home" class="btn btn-primary">
            <i class="fas fa-home"></i> Accueil
        </a>
    </div>
</div>
<jsp:include page="/WEB-INF/jsp/partials/scripts.jsp"/>
</body>
</html>
```

---

## `src/main/webapp/WEB-INF/jsp/forgot-password.jsp`
<a id="srcmainwebappweb-infjspforgot-passwordjsp"></a>

```jsp
<%@ page contentType="text/html;charset=UTF-8" %>
<!DOCTYPE html>
<html lang="fr">
<head>
    <title>Mot de passe oublié — IPM Scolarité</title>
    <jsp:include page="/WEB-INF/jsp/partials/head.jsp"/>
</head>
<body style="padding-top:0;">
<div class="auth-page">
    <div class="auth-card">
        <div class="text-center mb-4">
            <i class="fas fa-key fa-2x text-primary"></i>
            <h1 class="auth-title mt-2">Mot de passe oublié</h1>
            <p class="auth-subtitle">Saisissez votre adresse e-mail pour recevoir un lien de réinitialisation.</p>
        </div>

        <form method="post" action="${pageContext.request.contextPath}/forgot-password">
            <div class="form-group">
                <label class="form-label"><i class="fas fa-envelope text-primary"></i> Adresse e-mail</label>
                <input type="email" name="email" class="form-control"
                       placeholder="prenom.nom@universite.fr" required autofocus/>
            </div>
            <button type="submit" class="btn btn-primary btn-block">
                <i class="fas fa-paper-plane"></i> Envoyer le lien
            </button>
        </form>

        <div class="auth-footer">
            <a href="${pageContext.request.contextPath}/connection">
                <i class="fas fa-arrow-left"></i> Retour à la connexion
            </a>
        </div>
    </div>
</div>
<jsp:include page="/WEB-INF/jsp/partials/scripts.jsp"/>
</body>
</html>
```

---

## `src/main/webapp/WEB-INF/jsp/gestionJustificatifs.jsp`
<a id="srcmainwebappweb-infjspgestionjustificatifsjsp"></a>

```jsp
<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html lang="fr">
<head>
    <title>Gestion des justificatifs — IPM Scolarité</title>
    <jsp:include page="/WEB-INF/jsp/partials/head.jsp"/>
    <style>
        .filter-panel {
            background: #fafafa;
            border: 1px solid #e3e3e3;
            border-radius: 4px;
            padding: 15px;
            margin-bottom: 20px;
        }
    </style>
</head>
<body>
<jsp:include page="/WEB-INF/jsp/partials/navbar.jsp"/>
<div class="page-wrapper">
    <div class="page-header">
        <h1 class="page-title"><i class="fas fa-file-contract"></i> Traitement des Justificatifs</h1>
    </div>

    <%-- Section 1 : Filtres Avancés --%>
    <div class="card-section mb-4">
        <div class="section-title"><i class="fas fa-search"></i> Filtres de Recherche Dynamiques</div>
        <div class="filter-panel">
            <div class="form-row form-row-3">
                <div class="form-group">
                    <label class="form-label">Étudiant ou Motif</label>
                    <input type="text" id="justifSearch" class="form-control" placeholder="Rechercher étudiant, motif..." onkeyup="filterJustificatifs()"/>
                </div>
                <div class="form-group">
                    <label class="form-label">Statut Validation (Enum)</label>
                    <select id="justifStatus" class="form-control" onchange="filterJustificatifs()">
                        <option value="ALL">Tous les statuts</option>
                        <option value="EN_ATTENTE">En attente</option>
                        <option value="VALIDE">Validé</option>
                        <option value="REFUSE">Refusé</option>
                    </select>
                </div>
                <div class="form-group">
                    <label class="form-label">Date Début Absence</label>
                    <input type="date" id="justifDate" class="form-control" onchange="filterJustificatifs()"/>
                </div>
            </div>
        </div>
    </div>

    <%-- Section 2 : Tableau Principal --%>
    <div class="card-section">
        <div class="section-title"><i class="fas fa-list-ul"></i> Demandes reçues</div>
        <c:choose>
            <c:when test="${empty justificatifs}">
                <p class="empty-state">Aucun justificatif déposé pour le moment.</p>
            </c:when>
            <c:otherwise>
                <div class="table-responsive">
                    <table class="miage-table" id="justifTable">
                        <thead>
                        <tr>
                            <th>Étudiant</th>
                            <th>Période / Séance</th>
                            <th>Motif</th>
                            <th>Fichier</th>
                            <th>Validation</th>
                            <th>Actions</th>
                        </tr>
                        </thead>
                        <tbody>
                        <c:forEach var="d" items="${justificatifs}">
                            <tr class="justif-row" data-student="${d.etudiant.prenom} ${d.etudiant.nom}" data-motif="${d.motif}" data-status="${d.validation}" data-start="${d.dateDebut}">
                                <td>
                                    <span class="text-bold">${d.etudiant.nom} ${d.etudiant.prenom}</span><br/>
                                    <small class="text-muted">${d.etudiant.role}</small>
                                </td>
                                <td class="text-sm">
                                    <c:choose>
                                        <c:when test="${not empty d.seance}">
                                            <span class="badge badge-pending">Séance unique</span><br/>
                                            ${d.seance.cours.nomCours} du ${d.seance.heureDebut}
                                        </c:when>
                                        <c:otherwise>
                                            <span class="badge badge-valide">Période libre</span><br/>
                                            Du : ${d.dateDebut}<br/>Au : ${d.dateFin}
                                        </c:otherwise>
                                    </c:choose>
                                </td>
                                <td><i class="text-muted">"${d.motif}"</i></td>
                                <td>
                                    <c:choose>
                                        <c:when test="${d.hasFichier}">
                                            <a href="${pageContext.request.contextPath}/justificatif/pdf?id=${d.idJustificatif}" target="_blank" class="btn btn-outline-secondary btn-sm">
                                                <i class="fas fa-file-pdf text-danger"></i> Voir le PDF
                                            </a>
                                        </c:when>
                                        <c:otherwise><span class="text-muted">Aucun fichier</span></c:otherwise>
                                    </c:choose>
                                </td>
                                <td>
                                    <span class="badge ${d.validation == 'VALIDE' ? 'badge-valide' : (d.validation == 'REFUSE' ? 'badge-danger' : 'badge-pending')}">
                                        ${d.validation}
                                    </span>
                                </td>
                                <td>
                                    <div style="display:flex; gap:4px;">
                                        <form method="post" action="${pageContext.request.contextPath}/justificatifs/gestion" style="margin:0;">
                                            <input type="hidden" name="idJustificatif" value="${d.idJustificatif}"/>
                                            <input type="hidden" name="action" value="valider"/>
                                            <button type="submit" class="btn btn-success btn-sm" title="Valider"><i class="fas fa-check"></i></button>
                                        </form>
                                        <form method="post" action="${pageContext.request.contextPath}/justificatifs/gestion" style="margin:0;">
                                            <input type="hidden" name="idJustificatif" value="${d.idJustificatif}"/>
                                            <input type="hidden" name="action" value="refuser"/>
                                            <button type="submit" class="btn btn-danger btn-sm" title="Refuser"><i class="fas fa-times"></i></button>
                                        </form>
                                        <form method="post" action="${pageContext.request.contextPath}/justificatifs/gestion" style="margin:0;" onclick="return confirm('Supprimer cette demande ?');">
                                            <input type="hidden" name="idJustificatif" value="${d.idJustificatif}"/>
                                            <input type="hidden" name="action" value="supprimer_declaration"/>
                                            <button type="submit" class="btn btn-outline-danger btn-sm" title="Supprimer"><i class="fas fa-trash"></i></button>
                                        </form>
                                    </div>
                                </td>
                            </tr>
                        </c:forEach>
                        </tbody>
                    </table>
                </div>
            </c:otherwise>
        </c:choose>
    </div>

    <%-- Section 3 : Création manuelle par l'administration --%>
    <div class="card-section mt-4">
        <div class="section-title"><i class="fas fa-plus-circle"></i> Créer une absence justifiée d'office</div>
        <div class="justif-demande-form">
            <form method="post" action="${pageContext.request.contextPath}/justificatifs/gestion" enctype="multipart/form-data">
                <input type="hidden" name="action" value="creer_d_office"/>
                <div class="form-row form-row-2">
                    <div class="form-group">
                        <label class="form-label">Sélectionner l'Étudiant *</label>
                        <select name="idEtudiant" class="form-control" required>
                            <option value="">— Choisir —</option>
                            <c:forEach var="e" items="${tousEtudiants}">
                                <option value="${e.id}">${e.nom} ${e.prenom} (${e.role})</option>
                            </c:forEach>
                        </select>
                    </div>
                    <div class="form-group">
                        <label class="form-label">Motif de l'absence *</label>
                        <input type="text" name="motif" class="form-control" placeholder="Ex : Convocation officielle, Maladie..." required/>
                    </div>
                </div>
                <div class="form-row form-row-2">
                    <div class="form-group">
                        <label class="form-label">Date et Heure Début *</label>
                        <input type="datetime-local" name="dateDebut" class="form-control" required/>
                    </div>
                    <div class="form-group">
                        <label class="form-label">Date et Heure Fin *</label>
                        <input type="datetime-local" name="dateFin" class="form-control" required/>
                    </div>
                </div>
                <div class="form-group">
                    <label class="form-label">Pièce jointe PDF (optionnel)</label>
                    <input type="file" name="fichierPdf" class="form-control" accept=".pdf"/>
                </div>
                <button type="submit" class="btn btn-primary"><i class="fas fa-plus"></i> Créer l'absence justifiée</button>
            </form>
        </div>
    </div>
</div>

<jsp:include page="/WEB-INF/jsp/partials/scripts.jsp"/>
<script>
function filterJustificatifs() {
    const textQuery = document.getElementById('justifSearch').value.toLowerCase();
    const statusQuery = document.getElementById('justifStatus').value;
    const dateQuery = document.getElementById('justifDate').value; // Format: YYYY-MM-DD

    const rows = document.querySelectorAll('.justif-row');
    rows.forEach(row => {
        const student = row.getAttribute('data-student').toLowerCase();
        const motif = row.getAttribute('data-motif').toLowerCase();
        const status = row.getAttribute('data-status');
        const startStr = row.getAttribute('data-start'); // Chaîne de date complète ou partielle

        const matchesText = student.includes(textQuery) || motif.includes(textQuery);
        const matchesStatus = (statusQuery === 'ALL') || (status === statusQuery);
        
        let matchesDate = true;
        if (dateQuery && startStr) {
            matchesDate = startStr.startsWith(dateQuery);
        }

        if (matchesText && matchesStatus && matchesDate) {
            row.style.display = '';
        } else {
            row.style.display = 'none';
        }
    });
}
</script>
</body>
</html>
```

---

## `src/main/webapp/WEB-INF/jsp/groupeEleves.jsp`
<a id="srcmainwebappweb-infjspgroupeelevesjsp"></a>

```jsp
<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html lang="fr">
<head>
    <title>${groupe.nomGroupe} — IPM Scolarité</title>
    <jsp:include page="/WEB-INF/jsp/partials/head.jsp"/>
</head>
<body>
<jsp:include page="/WEB-INF/jsp/partials/navbar.jsp"/>
<div class="page-wrapper">
    <a href="${pageContext.request.contextPath}/classe?idClasse=${groupe.classe.idClasse}" class="back-link"><i class="fas fa-arrow-left"></i> Retour à ${groupe.classe.nomClasse}</a>
    <div class="page-header">
        <h1 class="page-title"><i class="fas fa-users"></i> ${groupe.nomGroupe}</h1>
        <form method="post" action="${pageContext.request.contextPath}/groupe-eleves" class="form-inline">
            <input type="hidden" name="action" value="rename"/>
            <input type="hidden" name="idGroupe" value="${groupe.idGroupe}"/>
            <input type="text" name="nomGroupe" value="${groupe.nomGroupe}" class="form-control" style="width:160px;" required/>
            <button type="submit" class="btn btn-secondary btn-sm ml-2"><i class="fas fa-save"></i> Renommer</button>
        </form>
    </div>
    <p class="text-muted text-sm mb-3">
        <i class="fas fa-info-circle"></i> Classe parente : <strong>${groupe.classe.nomClasse}</strong>
        — Seuls les élèves de la classe peuvent être ajoutés à ce groupe.
    </p>
    <div class="card-section">
        <div class="table-responsive">
        <table class="miage-table">
            <thead><tr><th>Prénom</th><th>Nom</th><th>E-mail</th><th class="text-center">Statut</th><th class="text-center">Action</th></tr></thead>
            <tbody>
            <c:forEach var="e" items="${classeEleves}">
                <c:set var="dansGroupe" value="false"/>
                <c:forEach var="ge" items="${groupe.eleves}">
                    <c:if test="${ge.id == e.id}"><c:set var="dansGroupe" value="true"/></c:if>
                </c:forEach>
                <tr>
                    <td>${e.prenom}</td><td>${e.nom}</td><td class="text-sm text-muted">${e.mail}</td>
                    <td class="text-center">
                        <c:choose>
                            <c:when test="${dansGroupe}"><span class="badge badge-valide">Dans le groupe</span></c:when>
                            <c:otherwise><span class="badge badge-pending">Non assigné</span></c:otherwise>
                        </c:choose>
                    </td>
                    <td class="text-center">
                        <c:choose>
                            <c:when test="${dansGroupe}">
                                <form method="post" action="${pageContext.request.contextPath}/groupe-eleves">
                                    <input type="hidden" name="action" value="remove"/>
                                    <input type="hidden" name="idGroupe" value="${groupe.idGroupe}"/>
                                    <input type="hidden" name="idUser" value="${e.id}"/>
                                    <button type="submit" class="btn btn-outline-danger btn-sm"><i class="fas fa-times"></i> Retirer</button>
                                </form>
                            </c:when>
                            <c:otherwise>
                                <form method="post" action="${pageContext.request.contextPath}/groupe-eleves">
                                    <input type="hidden" name="action" value="add"/>
                                    <input type="hidden" name="idGroupe" value="${groupe.idGroupe}"/>
                                    <input type="hidden" name="idUser" value="${e.id}"/>
                                    <button type="submit" class="btn btn-success btn-sm"><i class="fas fa-plus"></i> Ajouter</button>
                                </form>
                            </c:otherwise>
                        </c:choose>
                    </td>
                </tr>
            </c:forEach>
            </tbody>
        </table>
        </div>
    </div>
</div>
<jsp:include page="/WEB-INF/jsp/partials/scripts.jsp"/>
</body>
</html>
```

---

## `src/main/webapp/WEB-INF/jsp/groupes.jsp`
<a id="srcmainwebappweb-infjspgroupesjsp"></a>

```jsp
<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html lang="fr">
<head>
    <title>Groupes — IPM Scolarité</title>
    <jsp:include page="/WEB-INF/jsp/partials/head.jsp"/>
</head>
<body>
<jsp:include page="/WEB-INF/jsp/partials/navbar.jsp"/>
<div class="page-wrapper">
    <div class="page-header">
        <h1 class="page-title"><i class="fas fa-users"></i> Groupes de TD</h1>
    </div>
    <div class="card-section">
        <c:if test="${not readOnly}">
        <div class="section-title"><i class="fas fa-plus-circle"></i> Nouveau groupe</div>
        <form method="post" action="${pageContext.request.contextPath}/groupes" class="form-inline mb-4">
            <input type="hidden" name="action" value="create"/>
            <div class="form-group" style="flex:1;max-width:220px;">
                <input type="text" name="nomGroupe" class="form-control" placeholder="Ex : TD1" required/>
            </div>
            <div class="form-group" style="flex:1;max-width:260px;">
                <select name="idClasse" class="form-control" required>
                    <option value="">— Choisir une classe —</option>
                    <c:forEach var="cl" items="${classes}">
                        <option value="${cl.idClasse}">${cl.nomClasse}</option>
                    </c:forEach>
                </select>
            </div>
            <button type="submit" class="btn btn-primary"><i class="fas fa-plus"></i> Créer</button>
        </form>
        <hr class="divider">
        </c:if>
        <div class="section-title"><i class="fas fa-list"></i> Groupes existants</div>
        <c:choose>
            <c:when test="${empty groupes}"><p class="empty-state">Aucun groupe créé.</p></c:when>
            <c:otherwise>
            <div class="table-responsive">
            <table class="miage-table">
                <thead><tr>
                    <th>Nom</th><th>Classe</th><th class="text-center">Élèves</th>
                    <c:if test="${not readOnly}"><th></th></c:if>
                    <th></th>
                    <c:if test="${not readOnly}"><th></th></c:if>
                </tr></thead>
                <tbody>
                <c:forEach var="g" items="${groupes}">
                    <tr>
                        <td class="text-bold">${g.nomGroupe}</td>
                        <td><span class="badge badge-abj">${g.classe.nomClasse}</span></td>
                        <td class="text-center">${g.eleves.size()}</td>
                        <c:if test="${not readOnly}">
                        <td><form method="post" action="${pageContext.request.contextPath}/groupes" style="display:flex;gap:6px;">
                            <input type="hidden" name="action" value="update"/><input type="hidden" name="id" value="${g.idGroupe}"/>
                            <input type="text" name="nomGroupe" value="${g.nomGroupe}" class="form-control" style="width:130px;" required/>
                            <button type="submit" class="btn btn-secondary btn-sm"><i class="fas fa-save"></i></button>
                        </form></td>
                        </c:if>
                        <td><a href="${pageContext.request.contextPath}/groupe-eleves?idGroupe=${g.idGroupe}" class="btn btn-outline-primary btn-sm"><i class="fas fa-user-friends"></i> Élèves</a></td>
                        <c:if test="${not readOnly}">
                        <td><form method="post" action="${pageContext.request.contextPath}/groupes">
                            <input type="hidden" name="action" value="delete"/><input type="hidden" name="id" value="${g.idGroupe}"/>
                            <button type="submit" class="btn btn-outline-danger btn-sm" onclick="return confirm('Supprimer ?');"><i class="fas fa-trash"></i></button>
                        </form></td>
                        </c:if>
                    </tr>
                </c:forEach>
                </tbody>
            </table>
            </div>
            </c:otherwise>
        </c:choose>
    </div>
</div>
<jsp:include page="/WEB-INF/jsp/partials/scripts.jsp"/>
</body>
</html>
```

---

## `src/main/webapp/WEB-INF/jsp/index.jsp`
<a id="srcmainwebappweb-infjspindexjsp"></a>

```jsp
<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html lang="fr">
<head>
    <title>Accueil — IPM Scolarité</title>
    <jsp:include page="/WEB-INF/jsp/partials/head.jsp"/>
</head>
<body>
<jsp:include page="/WEB-INF/jsp/partials/navbar.jsp"/>

<div class="page-wrapper">

<c:choose>
<%-- ── Non connecté ── --%>
<c:when test="${empty sessionScope.user}">
    <div class="row justify-content-center mt-5">
        <div class="col-md-8 text-center">
            <div class="card-section py-5">
                <i class="fas fa-university fa-3x text-primary mb-3"></i>
                <h1 style="font-size:2rem; font-weight:700;">IPM Scolarité</h1>
                <p class="text-muted mb-4">Plateforme de gestion de la scolarité, des absences et des justificatifs.</p>
                <a href="${pageContext.request.contextPath}/connection"   class="btn btn-primary mr-2"><i class="fas fa-sign-in-alt"></i> Se connecter</a>
                <a href="${pageContext.request.contextPath}/registration" class="btn btn-outline-primary"><i class="fas fa-user-plus"></i> S'inscrire</a>
            </div>
        </div>
    </div>
</c:when>

<%-- ── Connecté ── --%>
<c:otherwise>

<%-- ════ ADMIN ════ --%>
<c:if test="${roleName == 'ADMIN'}">
    <div class="page-header">
        <h1 class="page-title"><i class="fas fa-tachometer-alt"></i> Tableau de bord</h1>
    </div>
    <div class="stat-grid">
        <div class="stat-card">
            <span class="stat-card-label"><i class="fas fa-users"></i> Utilisateurs</span>
            <span class="stat-card-value">${nbUsers}</span>
            <div class="stat-card-link"><a href="${pageContext.request.contextPath}/utilisateurs">Gérer →</a></div>
        </div>
        <div class="stat-card">
            <span class="stat-card-label"><i class="fas fa-clock"></i> Séances</span>
            <span class="stat-card-value">${nbSeances}</span>
            <div class="stat-card-link"><a href="${pageContext.request.contextPath}/seances">Gérer →</a></div>
        </div>
        <div class="stat-card">
            <span class="stat-card-label"><i class="fas fa-file-medical"></i> Justificatifs en attente</span>
            <span class="stat-card-value">${nbJustifEnAttente}</span>
            <div class="stat-card-link"><a href="${pageContext.request.contextPath}/gestion-justificatifs?filtre=en_cours">Traiter →</a></div>
        </div>
        <div class="stat-card">
            <span class="stat-card-label"><i class="fas fa-calendar-times"></i> Déclarations en attente</span>
            <span class="stat-card-value">${nbDeclEnAttente}</span>
            <div class="stat-card-link"><a href="${pageContext.request.contextPath}/gestion-justificatifs">Voir →</a></div>
        </div>
    </div>
    <div class="shortcut-grid">
        <div class="shortcut-card">
            <i class="fas fa-chalkboard"></i>
            <h4>Classes & Groupes</h4>
            <p>Gérer les promotions et les groupes de TD</p>
            <a href="${pageContext.request.contextPath}/classes" class="btn btn-outline-primary btn-sm">Accéder</a>
        </div>
        <div class="shortcut-card">
            <i class="fas fa-calendar-alt"></i>
            <h4>Séances</h4>
            <p>Planifier et gérer les séances de cours</p>
            <a href="${pageContext.request.contextPath}/seances" class="btn btn-outline-primary btn-sm">Accéder</a>
        </div>
        <div class="shortcut-card">
            <i class="fas fa-user-cog"></i>
            <h4>Utilisateurs</h4>
            <p>Gérer les comptes et les rôles</p>
            <a href="${pageContext.request.contextPath}/utilisateurs" class="btn btn-outline-primary btn-sm">Accéder</a>
        </div>
    </div>
</c:if>

<%-- ════ SCOLARITE ════ --%>
<c:if test="${roleName == 'SCOLARITE'}">
    <div class="page-header">
        <h1 class="page-title"><i class="fas fa-tachometer-alt"></i> Tableau de bord</h1>
    </div>
    <div class="stat-grid">
        <div class="stat-card">
            <span class="stat-card-label"><i class="fas fa-hourglass-half"></i> Justificatifs en attente</span>
            <span class="stat-card-value">${nbJustifEnAttente}</span>
            <div class="stat-card-link"><a href="${pageContext.request.contextPath}/gestion-justificatifs?filtre=en_cours">Traiter →</a></div>
        </div>
        <div class="stat-card">
            <span class="stat-card-label"><i class="fas fa-calendar-times"></i> Demandes d'absence en attente</span>
            <span class="stat-card-value">${nbDeclEnAttente}</span>
            <div class="stat-card-link"><a href="${pageContext.request.contextPath}/gestion-justificatifs">Voir →</a></div>
        </div>
    </div>
    <div class="shortcut-grid">
        <div class="shortcut-card">
            <i class="fas fa-file-medical-alt"></i>
            <h4>Gestion des justificatifs</h4>
            <p>Valider ou refuser les justificatifs déposés</p>
            <a href="${pageContext.request.contextPath}/gestion-justificatifs" class="btn btn-outline-primary btn-sm">Accéder</a>
        </div>
        <div class="shortcut-card">
            <i class="fas fa-calendar-alt"></i>
            <h4>Calendrier</h4>
            <p>Voir le calendrier hebdomadaire des séances</p>
            <a href="${pageContext.request.contextPath}/calendrier" class="btn btn-outline-primary btn-sm">Accéder</a>
        </div>
    </div>
</c:if>

<%-- ════ ENSEIGNANT ════ --%>
<c:if test="${roleName == 'ENSEIGNANT'}">
    <div class="page-header">
        <h1 class="page-title"><i class="fas fa-chalkboard-teacher"></i> Mes séances</h1>
    </div>
    <c:if test="${not empty appelAFaire}">
        <div class="card-section mb-3">
            <div class="section-title"><i class="fas fa-bell text-danger"></i> Appel en attente (${appelAFaire.size()})</div>
            <table class="miage-table">
                <thead><tr><th>Séance</th><th>Date</th><th></th></tr></thead>
                <tbody>
                <c:forEach var="s" items="${appelAFaire}">
                    <tr>
                        <td class="text-bold">${not empty s.cours ? s.cours.nomCours : '—'}</td>
                        <td>${s.heureDebut}</td>
                        <td class="text-right">
                            <a href="${pageContext.request.contextPath}/appel?idSeance=${s.idSeance}"
                               class="btn btn-primary btn-sm">
                                <i class="fas fa-clipboard-list"></i> Faire l'appel
                            </a>
                        </td>
                    </tr>
                </c:forEach>
                </tbody>
            </table>
        </div>
    </c:if>
    <div class="card-section">
        <div class="section-title"><i class="fas fa-calendar-alt"></i> Séances à venir</div>
        <c:choose>
            <c:when test="${empty seancesAVenir}">
                <p class="empty-state">Aucune séance à venir.</p>
            </c:when>
            <c:otherwise>
                <table class="miage-table">
                    <thead><tr><th>Séance</th><th>Début</th><th>Fin</th></tr></thead>
                    <tbody>
                    <c:forEach var="s" items="${seancesAVenir}">
                        <tr>
                            <td class="text-bold">${not empty s.cours ? s.cours.nomCours : '—'}</td>
                            <td>${s.heureDebut}</td>
                            <td>${s.heureFin}</td>
                        </tr>
                    </c:forEach>
                    </tbody>
                </table>
            </c:otherwise>
        </c:choose>
        <div class="mt-16">
            <a href="${pageContext.request.contextPath}/seances" class="btn btn-outline-primary btn-sm">
                <i class="fas fa-list"></i> Toutes mes séances
            </a>
        </div>
    </div>
</c:if>

<%-- ════ ÉLÈVE (FI / FA) ════ --%>
<c:if test="${roleName == 'ELEVEFI' or roleName == 'ELEVEFA'}">
    <div class="page-header">
        <h1 class="page-title"><i class="fas fa-user-graduate"></i> Mon espace</h1>
    </div>
    <div class="stat-grid">
        <div class="stat-card">
            <span class="stat-card-label"><i class="fas fa-times-circle text-danger"></i> Absences</span>
            <span class="stat-card-value">${nbAbsent}</span>
        </div>
        <div class="stat-card">
            <span class="stat-card-label"><i class="fas fa-clock text-warning"></i> Retards</span>
            <span class="stat-card-value">${nbEnRetard}</span>
        </div>
        <div class="stat-card">
            <span class="stat-card-label"><i class="fas fa-hourglass-half"></i> Justificatifs en attente</span>
            <span class="stat-card-value">${nbJustifEnAttente}</span>
        </div>
        <div class="stat-card">
            <span class="stat-card-label"><i class="fas fa-check-circle text-success"></i> Validés</span>
            <span class="stat-card-value">${nbJustifValide}</span>
        </div>
        <div class="stat-card">
            <span class="stat-card-label"><i class="fas fa-ban text-danger"></i> Refusés</span>
            <span class="stat-card-value">${nbJustifRefuse}</span>
        </div>
        <div class="stat-card">
            <span class="stat-card-label"><i class="fas fa-calendar-times"></i> Demandes en attente</span>
            <span class="stat-card-value">${nbDeclEnAttente}</span>
        </div>
    </div>
    <div class="shortcut-grid">
        <div class="shortcut-card">
            <i class="fas fa-file-medical-alt"></i>
            <h4>Mes absences</h4>
            <p>Consulter vos absences et déposer des justificatifs</p>
            <a href="${pageContext.request.contextPath}/justificatif" class="btn btn-outline-primary btn-sm">Accéder</a>
        </div>
        <div class="shortcut-card">
            <i class="fas fa-calendar-alt"></i>
            <h4>Calendrier</h4>
            <p>Voir le calendrier des séances</p>
            <a href="${pageContext.request.contextPath}/calendrier" class="btn btn-outline-primary btn-sm">Accéder</a>
        </div>
    </div>
</c:if>

</c:otherwise>
</c:choose>

</div><%-- end page-wrapper --%>
<jsp:include page="/WEB-INF/jsp/partials/scripts.jsp"/>
</body>
</html>
```

---

## `src/main/webapp/WEB-INF/jsp/justificatif.jsp`
<a id="srcmainwebappweb-infjspjustificatifjsp"></a>

```jsp
<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html lang="fr">
<head>
    <title>Mes absences — IPM Scolarité</title>
    <jsp:include page="/WEB-INF/jsp/partials/head.jsp"/>
</head>
<body>
<jsp:include page="/WEB-INF/jsp/partials/navbar.jsp"/>
<div class="page-wrapper">

    <div class="page-header">
        <h1 class="page-title"><i class="fas fa-file-medical-alt"></i> Mes absences &amp; justificatifs</h1>
    </div>

    <%-- Section 1 : absences enregistrées --%>
    <div class="card-section justif-section">
        <div class="section-title"><i class="fas fa-calendar-times"></i> Absences enregistrées</div>

        <%-- Filtre Mois / Année --%>
        <form method="get" action="${pageContext.request.contextPath}/justificatif" class="form-inline mb-4" style="gap:12px;align-items:flex-end;">
            <div class="form-group" style="margin:0;">
                <label class="form-label" for="filterMonth">Mois</label>
                <select name="filterMonth" id="filterMonth" class="form-control">
                    <option value="0"  ${filterMonth==0  ? 'selected' : ''}>Tous les mois</option>
                    <option value="1"  ${filterMonth==1  ? 'selected' : ''}>Janvier</option>
                    <option value="2"  ${filterMonth==2  ? 'selected' : ''}>Février</option>
                    <option value="3"  ${filterMonth==3  ? 'selected' : ''}>Mars</option>
                    <option value="4"  ${filterMonth==4  ? 'selected' : ''}>Avril</option>
                    <option value="5"  ${filterMonth==5  ? 'selected' : ''}>Mai</option>
                    <option value="6"  ${filterMonth==6  ? 'selected' : ''}>Juin</option>
                    <option value="7"  ${filterMonth==7  ? 'selected' : ''}>Juillet</option>
                    <option value="8"  ${filterMonth==8  ? 'selected' : ''}>Août</option>
                    <option value="9"  ${filterMonth==9  ? 'selected' : ''}>Septembre</option>
                    <option value="10" ${filterMonth==10 ? 'selected' : ''}>Octobre</option>
                    <option value="11" ${filterMonth==11 ? 'selected' : ''}>Novembre</option>
                    <option value="12" ${filterMonth==12 ? 'selected' : ''}>Décembre</option>
                </select>
            </div>
            <div class="form-group" style="margin:0;">
                <label class="form-label" for="filterYear">Année</label>
                <select name="filterYear" id="filterYear" class="form-control">
                    <option value="0" ${filterYear==0 ? 'selected' : ''}>Toutes les années</option>
                    <c:forEach var="year" items="${availableYears}">
                        <option value="${year}" ${filterYear==year ? 'selected' : ''}>${year}</option>
                    </c:forEach>
                </select>
            </div>
            <button type="submit" class="btn btn-primary btn-sm"><i class="fas fa-filter"></i> Filtrer</button>
        </form>

        <c:choose>
            <c:when test="${empty presences}">
                <p class="empty-state">Aucune absence enregistrée.</p>
            </c:when>
            <c:otherwise>
            <div class="table-responsive">
            <table class="miage-table">
                <thead><tr><th>Séance</th><th>Date</th><th>Statut</th><th>Annotation</th><th>Justificatif</th></tr></thead>
                <tbody>
                <c:forEach var="p" items="${presences}">
                    <tr>
                        <td class="text-bold">${not empty p.seance.cours ? p.seance.cours.nomCours : '—'}</td>
                        <td class="text-sm">${p.seance.heureDebut}</td>
                        <td>
                            <c:choose>
                                <c:when test="${p.statut=='PRESENT'}"><span class="badge badge-present"><i class="fas fa-check"></i> Présent</span></c:when>
                                <c:when test="${p.statut=='EN_RETARD'}"><span class="badge badge-retard"><i class="fas fa-clock"></i> En retard</span></c:when>
                                <c:otherwise><span class="badge badge-absent"><i class="fas fa-times"></i> Absent</span></c:otherwise>
                            </c:choose>
                        </td>
                        <td class="text-sm text-muted">${not empty p.annotation ? p.annotation : '—'}</td>
                        <td>
                            <c:choose>
                                <c:when test="${p.justificatif != null}">
                                    <c:choose>
                                        <c:when test="${p.justificatif.validation=='EN_COURS_DE_VALIDATION'}">
                                            <span class="badge badge-pending"><i class="fas fa-hourglass-half"></i> En attente</span>
                                            <div class="text-sm text-muted mt-8">${p.justificatif.nomFichier}</div>
                                        </c:when>
                                        <c:when test="${p.justificatif.validation=='VALIDE'}">
                                            <span class="badge badge-valide"><i class="fas fa-check-circle"></i> Validé</span>
                                            <div class="text-sm text-muted mt-8">${p.justificatif.nomFichier}</div>
                                        </c:when>
                                        <c:otherwise>
                                            <span class="badge badge-refuse"><i class="fas fa-times-circle"></i> Refusé</span>
                                            <div class="text-sm text-muted mt-8">${p.justificatif.nomFichier}</div>
                                            <c:if test="${not empty p.justificatif.commentaire}">
                                                <div class="text-sm mt-8"><i class="fas fa-comment text-danger"></i> ${p.justificatif.commentaire}</div>
                                            </c:if>
                                            <form method="post" action="${pageContext.request.contextPath}/justificatif" enctype="multipart/form-data" class="mt-8">
                                                <input type="hidden" name="idPresence" value="${p.idPresence}"/>
                                                <div class="form-inline">
                                                    <input type="file" name="fichierPdf" accept=".pdf" required class="form-control" style="width:auto;"/>
                                                    <button type="submit" class="btn btn-primary btn-sm"><i class="fas fa-upload"></i> Renvoyer</button>
                                                </div>
                                            </form>
                                        </c:otherwise>
                                    </c:choose>
                                </c:when>
                                <c:when test="${p.statut=='ABSENT' or p.statut=='EN_RETARD'}">
                                    <form method="post" action="${pageContext.request.contextPath}/justificatif" enctype="multipart/form-data">
                                        <input type="hidden" name="idPresence" value="${p.idPresence}"/>
                                        <div class="form-inline">
                                            <input type="file" name="fichierPdf" accept=".pdf" required class="form-control" style="width:auto;"/>
                                            <button type="submit" class="btn btn-outline-primary btn-sm"><i class="fas fa-upload"></i> Déposer</button>
                                        </div>
                                    </form>
                                </c:when>
                                <c:otherwise><span class="text-muted">—</span></c:otherwise>
                            </c:choose>
                        </td>
                    </tr>
                </c:forEach>
                </tbody>
            </table>
            </div>
            </c:otherwise>
        </c:choose>
    </div>

    <%-- Section 2 : demandes d'absence --%>
    <div class="card-section justif-section">
        <div class="section-title"><i class="fas fa-calendar-plus"></i> Mes demandes d'absence</div>
        <c:choose>
            <c:when test="${empty declarations}">
                <p class="empty-state">Aucune demande d'absence.</p>
            </c:when>
            <c:otherwise>
            <div class="table-responsive">
            <table class="miage-table">
                <thead><tr><th>Du</th><th>Au</th><th>Motif</th><th>Déposé le</th><th>Fichier</th><th>Statut</th></tr></thead>
                <tbody>
                <c:forEach var="d" items="${declarations}">
                    <tr>
                        <td class="text-sm">${d.dateDebut}</td>
                        <td class="text-sm">${d.dateFin}</td>
                        <td class="text-sm">${not empty d.commentaire ? d.commentaire : '—'}</td>
                        <td class="text-sm text-muted">${d.dateDepot}</td>
                        <td>
                            <c:if test="${not empty d.nomFichier}">
                                <a href="${pageContext.request.contextPath}/justificatif-pdf?id=${d.idJustificatif}" target="_blank" class="btn btn-link btn-sm"><i class="fas fa-file-pdf text-danger"></i> ${d.nomFichier}</a>
                            </c:if>
                        </td>
                        <td>
                            <c:choose>
                                <c:when test="${d.validation=='EN_COURS_DE_VALIDATION'}"><span class="badge badge-pending"><i class="fas fa-hourglass-half"></i> En attente</span></c:when>
                                <c:when test="${d.validation=='VALIDE'}"><span class="badge badge-valide"><i class="fas fa-check-circle"></i> Validée</span></c:when>
                                <c:otherwise><span class="badge badge-refuse"><i class="fas fa-times-circle"></i> Refusée</span></c:otherwise>
                            </c:choose>
                        </td>
                    </tr>
                </c:forEach>
                </tbody>
            </table>
            </div>
            </c:otherwise>
        </c:choose>
    </div>

    <%-- Section 3a : prévenir pour une séance --%>
    <div class="card-section justif-section">
        <div class="section-title"><i class="fas fa-bell"></i> Prévenir d'une absence à un cours</div>
        <c:choose>
            <c:when test="${empty seancesAVenir}">
                <p class="empty-state">Aucune séance à venir trouvée pour votre classe.</p>
            </c:when>
            <c:otherwise>
            <div class="justif-demande-form">
                <p class="text-sm text-muted mb-3"><i class="fas fa-info-circle"></i> L'enseignant sera notifié par e-mail.</p>
                <form method="post" action="${pageContext.request.contextPath}/justificatif" enctype="multipart/form-data">
                    <input type="hidden" name="action" value="demande_seance"/>
                    <div class="form-group">
                        <label class="form-label">Séance concernée *</label>
                        <select name="idSeance" class="form-control" required>
                            <option value="">— Choisir —</option>
                            <c:forEach var="s" items="${seancesAVenir}">
                                <option value="${s.idSeance}">${not empty s.cours ? s.cours.nomCours : '—'} — ${s.heureDebut}</option>
                            </c:forEach>
                        </select>
                    </div>
                    <div class="form-group">
                        <label class="form-label">Motif *</label>
                        <input type="text" name="motif" class="form-control" placeholder="Ex : rendez-vous médical…" required/>
                    </div>
                    <div class="form-group">
                        <label class="form-label">Justificatif PDF (optionnel)</label>
                        <input type="file" name="fichierPdf" class="form-control" accept=".pdf"/>
                    </div>
                    <button type="submit" class="btn btn-primary"><i class="fas fa-paper-plane"></i> Envoyer</button>
                </form>
            </div>
            </c:otherwise>
        </c:choose>
    </div>

    <%-- Section 3b : déclaration sur une période --%>
    <div class="card-section justif-section">
        <div class="section-title"><i class="fas fa-calendar-week"></i> Déclarer une absence sur une période</div>
        <div class="justif-demande-form">
            <p class="text-sm text-muted mb-3"><i class="fas fa-info-circle"></i> Pour une absence couvrant plusieurs jours (hospitalisation, etc.).</p>
            <form method="post" action="${pageContext.request.contextPath}/justificatif" enctype="multipart/form-data">
                <input type="hidden" name="action" value="demande"/>
                <div class="form-row form-row-2">
                    <div class="form-group"><label class="form-label">Date et heure de début *</label><input type="datetime-local" name="dateDebut" class="form-control" required/></div>
                    <div class="form-group"><label class="form-label">Date et heure de fin *</label><input type="datetime-local" name="dateFin" class="form-control" required/></div>
                </div>
                <div class="form-group"><label class="form-label">Motif</label><input type="text" name="motif" class="form-control" placeholder="Ex : hospitalisation…"/></div>
                <div class="form-group"><label class="form-label">Justificatif PDF (optionnel)</label><input type="file" name="fichierPdf" class="form-control" accept=".pdf"/></div>
                <button type="submit" class="btn btn-primary"><i class="fas fa-paper-plane"></i> Soumettre</button>
            </form>
        </div>
    </div>

</div>
<jsp:include page="/WEB-INF/jsp/partials/scripts.jsp"/>
</body>
</html>
```

---

## `src/main/webapp/WEB-INF/jsp/new-password.jsp`
<a id="srcmainwebappweb-infjspnew-passwordjsp"></a>

```jsp
<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html lang="fr">
<head>
    <title>Nouveau mot de passe — IPM Scolarité</title>
    <jsp:include page="/WEB-INF/jsp/partials/head.jsp"/>
</head>
<body style="padding-top:0;">
<div class="auth-page">
    <div class="auth-card">
        <div class="text-center mb-4">
            <i class="fas fa-lock fa-2x text-primary"></i>
            <h1 class="auth-title mt-2">Nouveau mot de passe</h1>
            <p class="auth-subtitle">Choisissez un mot de passe sécurisé (8 caractères minimum).</p>
        </div>

        <c:if test="${not empty error}">
            <div class="alert alert-danger">
                <i class="fas fa-exclamation-circle"></i> ${error}
            </div>
        </c:if>

        <form method="post" action="${pageContext.request.contextPath}/reset-password">
            <input type="hidden" name="token" value="${token}"/>
            <div class="form-group">
                <label class="form-label"><i class="fas fa-lock text-primary"></i> Nouveau mot de passe</label>
                <input type="password" name="password" class="form-control"
                       placeholder="••••••••" minlength="8" required/>
            </div>
            <div class="form-group">
                <label class="form-label"><i class="fas fa-lock text-primary"></i> Confirmer le mot de passe</label>
                <input type="password" name="confirmPassword" class="form-control"
                       placeholder="••••••••" minlength="8" required/>
            </div>
            <button type="submit" class="btn btn-primary btn-block">
                <i class="fas fa-save"></i> Enregistrer le mot de passe
            </button>
        </form>
    </div>
</div>
<jsp:include page="/WEB-INF/jsp/partials/scripts.jsp"/>
</body>
</html>
```

---

## `src/main/webapp/WEB-INF/jsp/partials/head.jsp`
<a id="srcmainwebappweb-infjsppartialsheadjsp"></a>

```jsp
<%@ page pageEncoding="UTF-8" %>
<%-- Inclure dans <head> de chaque page --%>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<link rel="stylesheet" href="https://maxcdn.bootstrapcdn.com/bootstrap/4.6.2/css/bootstrap.min.css">
<link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/5.15.4/css/all.min.css">
<link href="https://fonts.googleapis.com/css2?family=Open+Sans:wght@300;400;600;700&display=swap" rel="stylesheet">
<link rel="stylesheet" href="${pageContext.request.contextPath}/css/miage.css">
```

---

## `src/main/webapp/WEB-INF/jsp/partials/navbar.jsp`
<a id="srcmainwebappweb-infjsppartialsnavbarjsp"></a>

```jsp
<%@ page pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%-- Barre de navigation fixe — inclure juste après <body> --%>
<nav class="miage-navbar">

    <a href="${pageContext.request.contextPath}/home" class="miage-brand">
        <i class="fas fa-university"></i> IPM Scolarité
    </a>

    <c:choose>
        <c:when test="${not empty sessionScope.user}">

            <div class="miage-nav">
                <a href="${pageContext.request.contextPath}/calendrier" class="miage-nav-item">
                    <i class="fas fa-calendar-alt"></i> Calendrier
                </a>

                <c:choose>
                    <c:when test="${sessionScope.user.role.name == 'ADMIN'}">
                        <a href="${pageContext.request.contextPath}/seances"            class="miage-nav-item"><i class="fas fa-clock"></i> Séances</a>
                        <a href="${pageContext.request.contextPath}/classes"             class="miage-nav-item"><i class="fas fa-chalkboard"></i> Classes</a>
                        <a href="${pageContext.request.contextPath}/groupes"             class="miage-nav-item"><i class="fas fa-users"></i> Groupes</a>
                        <a href="${pageContext.request.contextPath}/utilisateurs"        class="miage-nav-item"><i class="fas fa-user-cog"></i> Utilisateurs</a>
                        <a href="${pageContext.request.contextPath}/gestion-justificatifs" class="miage-nav-item"><i class="fas fa-file-medical"></i> Justificatifs</a>
                    </c:when>
                    <c:when test="${sessionScope.user.role.name == 'SCOLARITE'}">
                        <a href="${pageContext.request.contextPath}/gestion-justificatifs" class="miage-nav-item"><i class="fas fa-file-medical"></i> Justificatifs</a>
                        <a href="${pageContext.request.contextPath}/scolarite/listing"   class="miage-nav-item"><i class="fas fa-file-pdf"></i> Listing FCV2A</a>
                    </c:when>
                    <c:when test="${sessionScope.user.role.name == 'ENSEIGNANT'}">
                        <a href="${pageContext.request.contextPath}/seances" class="miage-nav-item"><i class="fas fa-clock"></i> Mes séances</a>
                    </c:when>
                    <c:when test="${sessionScope.user.role.name == 'ELEVEFI' or sessionScope.user.role.name == 'ELEVEFA'}">
                        <a href="${pageContext.request.contextPath}/justificatif" class="miage-nav-item"><i class="fas fa-file-alt"></i> Mes absences</a>
                    </c:when>
                </c:choose>
            </div>

            <div class="miage-nav-user">
                <span>
                    <i class="fas fa-user-circle"></i>
                    <strong>${sessionScope.user.prenom} ${sessionScope.user.nom}</strong>
                </span>
                <a href="${pageContext.request.contextPath}/profil" title="Profil"><i class="fas fa-id-card"></i></a>
                <a href="${pageContext.request.contextPath}/deconnection" title="Déconnexion"><i class="fas fa-sign-out-alt"></i></a>
            </div>

        </c:when>
        <c:otherwise>
            <div class="miage-nav">
                <a href="${pageContext.request.contextPath}/connection" class="miage-nav-item">
                    <i class="fas fa-sign-in-alt"></i> Connexion
                </a>
                <a href="${pageContext.request.contextPath}/registration" class="miage-nav-item">
                    <i class="fas fa-user-plus"></i> Inscription
                </a>
            </div>
        </c:otherwise>
    </c:choose>

</nav>
```

---

## `src/main/webapp/WEB-INF/jsp/partials/scripts.jsp`
<a id="srcmainwebappweb-infjsppartialsscriptsjsp"></a>

```jsp
<%@ page pageEncoding="UTF-8" %>
<%-- Scripts Bootstrap — inclure avant </body> --%>
<script src="https://code.jquery.com/jquery-3.6.4.slim.min.js"></script>
<script src="https://cdnjs.cloudflare.com/ajax/libs/popper.js/1.16.1/umd/popper.min.js"></script>
<script src="https://maxcdn.bootstrapcdn.com/bootstrap/4.6.2/js/bootstrap.min.js"></script>
```

---

## `src/main/webapp/WEB-INF/jsp/pdfForm.jsp`
<a id="srcmainwebappweb-infjsppdfformjsp"></a>

```jsp
<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html lang="fr">
<head>
    <title>Listing FCV2A — IPM Scolarité</title>
    <jsp:include page="/WEB-INF/jsp/partials/head.jsp"/>
</head>
<body>
<jsp:include page="/WEB-INF/jsp/partials/navbar.jsp"/>
<div class="page-wrapper">

    <div class="page-header">
        <h1 class="page-title"><i class="fas fa-file-pdf"></i> Listing mensuel FCV2A</h1>
    </div>

    <div class="card-section" style="max-width:520px;">
        <div class="section-title"><i class="fas fa-filter"></i> Paramètres du listing</div>
        <form method="get" action="${pageContext.request.contextPath}/scolarite/listing-pdf">
            <div class="form-row form-row-2">
                <div class="form-group">
                    <label class="form-label">Année</label>
                    <input type="number" name="year"  class="form-control" value="<%=java.time.LocalDateTime.now().getYear()%>"  min="2020" max="2099" required/>
                </div>
                <div class="form-group">
                    <label class="form-label">Mois</label>
                    <input type="number" name="month" class="form-control" value="<%=java.time.LocalDateTime.now().getMonthValue()%>" min="1" max="12" required/>
                </div>
            </div>
            <p class="text-muted text-sm mb-4">
                <i class="fas fa-info-circle"></i>
                Ce listing génère la liste de présence des alternants (ELEVEFA) pour le mois sélectionné, au format PDF.
            </p>
            <div class="d-flex gap-8">
                <button type="submit" class="btn btn-primary">
                    <i class="fas fa-download"></i> Générer le PDF
                </button>
                <a href="${pageContext.request.contextPath}/home" class="btn btn-secondary">
                    <i class="fas fa-times"></i> Annuler
                </a>
            </div>
        </form>
    </div>

</div>
<jsp:include page="/WEB-INF/jsp/partials/scripts.jsp"/>
</body>
</html>
```

---

## `src/main/webapp/WEB-INF/jsp/seances.jsp`
<a id="srcmainwebappweb-infjspseancesjsp"></a>

```jsp
<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html lang="fr">
<head>
    <title>Séances — IPM Scolarité</title>
    <jsp:include page="/WEB-INF/jsp/partials/head.jsp"/>
    <style>
        .filter-panel {
            background: #fafafa;
            border: 1px solid #e3e3e3;
            border-radius: 4px;
            padding: 15px;
            margin-bottom: 20px;
        }
    </style>
</head>
<body>
<jsp:include page="/WEB-INF/jsp/partials/navbar.jsp"/>
<div class="page-wrapper">
    <div class="page-header">
        <h1 class="page-title"><i class="fas fa-calendar-alt"></i> Séances</h1>
    </div>

    <div class="row">
        <c:if test="${not readOnly}">
        <div class="col-lg-4 mb-4">
        <div class="card-section h-100">
            <div class="section-title"><i class="fas fa-plus-circle"></i> Nouvelle séance</div>
            <form method="post" action="${pageContext.request.contextPath}/seances">
                <input type="hidden" name="action" value="create"/>
                <div class="form-group"><label class="form-label">Cours</label>
                    <select name="idCours" class="form-control">
                        <option value="">— Aucun —</option>
                        <c:forEach var="c" items="${cours}"><option value="${c.idCours}">${c.nomCours}</option></c:forEach>
                    </select>
                </div>
                <div class="form-row form-row-2">
                    <div class="form-group"><label class="form-label">Début</label><input type="datetime-local" name="heureDebut" class="form-control" required/></div>
                    <div class="form-group"><label class="form-label">Fin</label><input type="datetime-local" name="heureFin" class="form-control" required/></div>
                </div>
                <div class="form-group"><label class="form-label">Enseignant</label>
                    <select name="idEnseignant" class="form-control">
                        <option value="">— Aucun —</option>
                        <c:forEach var="u" items="${utilisateurs}"><option value="${u.id}">${u.prenom} ${u.nom}</option></c:forEach>
                    </select>
                </div>
                <div class="form-group"><label class="form-label">Classes</label>
                    <div style="display:flex;flex-wrap:wrap;gap:8px;">
                    <c:forEach var="cl" items="${classes}">
                        <label style="display:flex;align-items:center;gap:4px;font-weight:normal;">
                            <input type="checkbox" name="idClasses" value="${cl.idClasse}" data-classe-id="${cl.idClasse}" class="classe-cb" onchange="syncGroupes()"/>
                            ${cl.nomClasse}
                        </label>
                    </c:forEach>
                    </div>
                </div>
                <div class="form-group"><label class="form-label">Groupes <small class="text-muted">(filtrés par classe)</small></label>
                    <div style="display:flex;flex-wrap:wrap;gap:8px;">
                    <c:forEach var="g" items="${groupes}">
                        <label class="groupe-item" data-classe-id="${g.classe.idClasse}" style="display:flex;align-items:center;gap:4px;font-weight:normal;">
                            <input type="checkbox" name="idGroupes" value="${g.idGroupe}" data-classe-id="${g.classe.idClasse}" class="groupe-cb" onchange="syncClasses(this)"/>
                            ${g.nomGroupe} <small class="text-muted">(${g.classe.nomClasse})</small>
                        </label>
                    </c:forEach>
                    </div>
                </div>
                <button type="submit" class="btn btn-primary btn-block"><i class="fas fa-save"></i> Créer la séance</button>
            </form>
        </div>
        </div>
        </c:if>

        <div class="${readOnly ? 'col-12' : 'col-lg-8'} mb-4">
        <div class="card-section">
            <div class="section-title"><i class="fas fa-list"></i> Séances existantes</div>
            
            <div class="filter-panel">
                <div class="form-row form-row-3">
                    <div class="form-group">
                        <label class="form-label">Rechercher un cours / enseignant</label>
                        <input type="text" id="searchBar" class="form-control" placeholder="Ex: Java, Nom..." onkeyup="filterSeances()"/>
                    </div>
                    <div class="form-group">
                        <label class="form-label">Statut Appel</label>
                        <select id="statusFilter" class="form-control" onchange="filterSeances()">
                            <option value="ALL">Tous les statuts</option>
                            <option value="FAIT">Fait</option>
                            <option value="AFAIRE">À faire</option>
                        </select>
                    </div>
                    <div class="form-group">
                        <label class="form-label">Filtrer par Date</label>
                        <input type="date" id="dateFilter" class="form-control" onchange="filterSeances()"/>
                    </div>
                </div>
            </div>

            <c:choose>
                <c:when test="${empty seances}"><p class="empty-state">Aucune séance créée.</p></c:when>
                <c:otherwise>
                <div class="table-responsive">
                <table class="miage-table" id="seancesTable">
                    <thead><tr><th>Cours</th><th>Début</th><th>Fin</th><th>Enseignant</th><th>Classes</th><th class="text-center">Appel</th><th></th></tr></thead>
                    <tbody>
                    <c:forEach var="s" items="${seances}">
                        <tr class="seance-row" data-cours="${not empty s.cours ? s.cours.nomCours : ''}" data-enseignant="${not empty s.enseignant ? s.enseignant.prenom.concat(' ').concat(s.enseignant.nom) : ''}" data-date="${s.heureDebut}" data-status="${s.appelFait ? 'FAIT' : 'AFAIRE'}">
                            <td class="text-bold row-cours">${not empty s.cours ? s.cours.nomCours : '—'}</td>
                            <td class="text-sm row-debut">${s.heureDebut}</td>
                            <td class="text-sm row-fin">${s.heureFin}</td>
                            <td class="text-sm row-enseignant">${not empty s.enseignant ? s.enseignant.prenom.concat(' ').concat(s.enseignant.nom) : '—'}</td>
                            <td class="text-sm">
                                <c:forEach var="cl" items="${s.classes}" varStatus="st">${cl.nomClasse}<c:if test="${!st.last}">, </c:if></c:forEach>
                            </td>
                            <td class="text-center">
                                <c:choose>
                                    <c:when test="${s.appelFait}"><span class="badge badge-valide"><i class="fas fa-check"></i> Fait</span></c:when>
                                    <c:otherwise><span class="badge badge-pending">À faire</span></c:otherwise>
                                </c:choose>
                            </td>
                            <td class="actions">
                                <a href="${pageContext.request.contextPath}/appel?idSeance=${s.idSeance}" class="btn btn-outline-primary btn-sm">
                                    <i class="fas fa-clipboard-list"></i> ${s.appelFait ? 'Modifier' : 'Appel'}
                                </a>
                                <c:if test="${not readOnly}">
                                <form method="post" action="${pageContext.request.contextPath}/seances" style="display:inline;">
                                    <input type="hidden" name="action" value="delete"/>
                                    <input type="hidden" name="id" value="${s.idSeance}"/>
                                    <button type="submit" class="btn btn-outline-danger btn-sm" onclick="return confirm('Supprimer ?');"><i class="fas fa-trash"></i></button>
                                </form>
                                </c:if>
                            </td>
                        </tr>
                    </c:forEach>
                    </tbody>
                </table>
                </div>
                </c:otherwise>
            </c:choose>
        </div>
        </div>
    </div>
</div>
<jsp:include page="/WEB-INF/jsp/partials/scripts.jsp"/>
<script>
function getSelectedClasseIds(){return Array.from(document.querySelectorAll('.classe-cb:checked')).map(cb=>cb.dataset.classeId);}
function syncGroupes(){const s=getSelectedClasseIds();document.querySelectorAll('.groupe-item').forEach(item=>{item.style.opacity=(s.length===0||s.includes(item.dataset.classeId))?'1':'0.3';});}
function syncClasses(cb){if(cb.checked){const c=document.querySelector('.classe-cb[data-classe-id="'+cb.dataset.classeId+'"]');if(c)c.checked=true;syncGroupes();}}

function filterSeances() {
    const textValue = document.getElementById('searchBar').value.toLowerCase();
    const statusValue = document.getElementById('statusFilter').value;
    const dateValue = document.getElementById('dateFilter').value; // YYYY-MM-DD

    const rows = document.querySelectorAll('.seance-row');
    rows.forEach(row => {
        const cours = row.getAttribute('data-cours').toLowerCase();
        const enseignant = row.getAttribute('data-enseignant').toLowerCase();
        const fullDateStr = row.getAttribute('data-date'); // Souvent YYYY-MM-DD HH:MM ou similaire
        const status = row.getAttribute('data-status');

        const matchesText = cours.includes(textValue) || enseignant.includes(textValue);
        const matchesStatus = (statusValue === 'ALL') || (status === statusValue);
        
        let matchesDate = true;
        if (dateValue) {
            matchesDate = fullDateStr.startsWith(dateValue);
        }

        if (matchesText && matchesStatus && matchesDate) {
            row.style.display = '';
        } else {
            row.style.display = 'none';
        }
    });
}
</script>
</body>
</html>
```

---

## `src/main/webapp/WEB-INF/jsp/test.jsp`
<a id="srcmainwebappweb-infjsptestjsp"></a>

```jsp
<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>CRUD - TestTable</title>
    <style>
        body { font-family: Arial, sans-serif; max-width: 700px; margin: 40px auto; }
        table { width: 100%; border-collapse: collapse; margin-top: 20px; }
        th, td { border: 1px solid #ccc; padding: 8px 12px; text-align: left; }
        th { background: #f0f0f0; }
        input[type=text] { padding: 6px; width: 200px; }
        button { padding: 6px 12px; cursor: pointer; }
        .add-form { margin-top: 20px; display: flex; gap: 8px; }
    </style>
</head>
<body>
    <h2>CRUD - TestTable</h2>

    <!-- ADD -->
    <form method="post" action="${pageContext.request.contextPath}/test" class="add-form">
        <input type="hidden" name="action" value="create"/>
        <input type="text" name="testAttribute" placeholder="Nouvelle valeur" required/>
        <button type="submit">Ajouter</button>
    </form>

    <!-- LIST -->
    <table>
        <tr><th>ID</th><th>testAttribute</th><th>Actions</th></tr>
        <c:forEach var="item" items="${items}">
            <tr>
                <td>${item.id}</td>
                <td>
                    <form method="post" action="${pageContext.request.contextPath}/test" style="display:flex;gap:6px;">
                        <input type="hidden" name="action" value="update"/>
                        <input type="hidden" name="id" value="${item.id}"/>
                        <input type="text" name="testAttribute" value="${item.testAttribute}"/>
                        <button type="submit">Modifier</button>
                    </form>
                </td>
                <td>
                    <form method="post" action="${pageContext.request.contextPath}/test">
                        <input type="hidden" name="action" value="delete"/>
                        <input type="hidden" name="id" value="${item.id}"/>
                        <button type="submit">Supprimer</button>
                    </form>
                </td>
            </tr>
        </c:forEach>
    </table>
</body>
</html>
```

---

## `src/main/webapp/WEB-INF/jsp/unauthorized.jsp`
<a id="srcmainwebappweb-infjspunauthorizedjsp"></a>

```jsp
<%@ page contentType="text/html;charset=UTF-8" %>
<!DOCTYPE html>
<html lang="fr">
<head>
    <title>Accès interdit — IPM Scolarité</title>
    <jsp:include page="/WEB-INF/jsp/partials/head.jsp"/>
</head>
<body style="padding-top:0;">
<div class="error-page">
    <div>
        <i class="fas fa-ban fa-3x text-primary mb-3"></i>
        <h1>403</h1>
        <p>Vous n'avez pas les droits pour accéder à cette page.</p>
        <button onclick="window.history.back()" class="btn btn-outline-primary mr-2">
            <i class="fas fa-arrow-left"></i> Retour
        </button>
        <a href="${pageContext.request.contextPath}/home" class="btn btn-primary">
            <i class="fas fa-home"></i> Accueil
        </a>
    </div>
</div>
<jsp:include page="/WEB-INF/jsp/partials/scripts.jsp"/>
</body>
</html>
```

---

## `src/main/webapp/WEB-INF/jsp/userProfile.jsp`
<a id="srcmainwebappweb-infjspuserprofilejsp"></a>

```jsp
<%@ page pageEncoding="UTF-8" contentType="text/html; charset=UTF-8" %>
<%@ page import="miage.metier.User, java.text.SimpleDateFormat" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html lang="fr">
<head>
    <title>Mon profil — IPM Scolarité</title>
    <jsp:include page="/WEB-INF/jsp/partials/head.jsp"/>
</head>
<body>
<jsp:include page="/WEB-INF/jsp/partials/navbar.jsp"/>
<div class="page-wrapper">

    <div class="page-header">
        <h1 class="page-title"><i class="fas fa-id-card"></i> Mon profil</h1>
    </div>

    <%
        /* Prefer request attribute (set by controller on error forward), else session */
        User u = (User) request.getAttribute("user");
        if (u == null) u = (User) session.getAttribute("user");
        if (u == null) { response.sendRedirect(request.getContextPath() + "/connection"); return; }

        String dateVal = "";
        if (u.getDateNaissance() != null) {
            dateVal = new SimpleDateFormat("yyyy-MM-dd").format(u.getDateNaissance());
        }
    %>

    <div class="card-section" style="max-width:640px;">

        <div class="profile-header">
            <% if (u.getPhoto() != null && u.getPhoto().length > 0) { %>
                <img src="${pageContext.request.contextPath}/userPhoto" alt="Photo profil" class="profile-avatar"/>
            <% } else { %>
                <div class="profile-avatar-placeholder"><i class="fas fa-user"></i></div>
            <% } %>
            <div>
                <h2 style="margin:0;font-size:1.3rem;"><%= u.getPrenom() %> <%= u.getNom() %></h2>
                <span class="badge badge-abj mt-8"><%= u.getRole() != null ? u.getRole().name() : "" %></span>
                <p class="text-muted text-sm mt-8"><%= u.getMail() %></p>
            </div>
        </div>

        <%-- Error display (controller sets request attribute "error_msg") --%>
        <% String errMsg = (String) request.getAttribute("error_msg");
           if (errMsg != null && !errMsg.isEmpty()) { %>
            <div class="alert alert-danger"><i class="fas fa-exclamation-circle"></i> <%= errMsg %></div>
        <% } %>

        <form id="profileForm" method="post" action="${pageContext.request.contextPath}/profil" enctype="multipart/form-data">
            <input type="hidden" name="action" value="update"/>

            <div class="section-title mt-16"><i class="fas fa-user-edit"></i> Informations personnelles</div>
            <div class="form-row form-row-2">
                <div class="form-group">
                    <label class="form-label">Prénom</label>
                    <input type="text" id="prenom" name="prenom" value="<%= u.getPrenom() %>"
                           class="form-control" disabled required/>
                </div>
                <div class="form-group">
                    <label class="form-label">Nom</label>
                    <input type="text" id="nom" name="nom" value="<%= u.getNom() %>"
                           class="form-control" disabled required/>
                </div>
            </div>
            <div class="form-row form-row-2">
                <div class="form-group">
                    <label class="form-label">E-mail</label>
                    <input type="email" id="mail" name="mail" value="<%= u.getMail() %>"
                           class="form-control" disabled required/>
                </div>
                <div class="form-group">
                    <label class="form-label">Date de naissance</label>
                    <input type="date" id="dateNaissance" name="dateNaissance" value="<%= dateVal %>"
                           class="form-control" disabled/>
                </div>
            </div>
            <div class="form-group">
                <label class="form-label">Photo de profil</label>
                <input type="file" id="photo" name="photo" class="form-control"
                       accept="image/png,image/jpeg" disabled/>
            </div>

            <div id="passwordSection" style="display:none;">
                <div class="section-title mt-16"><i class="fas fa-lock"></i> Changer le mot de passe</div>
                <div class="form-row form-row-2">
                    <div class="form-group">
                        <label class="form-label">Nouveau mot de passe</label>
                        <input type="password" id="newPassword" name="newPassword"
                               class="form-control" minlength="8" placeholder="••••••••" disabled/>
                    </div>
                    <div class="form-group">
                        <label class="form-label">Confirmer</label>
                        <input type="password" id="confirmPassword" name="confirmPassword"
                               class="form-control" minlength="8" placeholder="••••••••" disabled/>
                    </div>
                </div>
            </div>

            <div class="divider"></div>
            <div class="d-flex gap-8">
                <button type="button" id="editBtn"   class="btn btn-primary"
                        onclick="editProfile()"><i class="fas fa-edit"></i> Modifier</button>
                <button type="submit" id="saveBtn"   class="btn btn-success"
                        style="display:none;"><i class="fas fa-save"></i> Enregistrer</button>
                <button type="button" id="cancelBtn" class="btn btn-secondary"
                        style="display:none;" onclick="cancelEdit()"><i class="fas fa-times"></i> Annuler</button>
                <button type="button" id="pwdBtn"    class="btn btn-outline-primary"
                        style="display:none;" onclick="togglePasswordSection()"><i class="fas fa-lock"></i> Mot de passe</button>
            </div>
        </form>
    </div>

</div>
<jsp:include page="/WEB-INF/jsp/partials/scripts.jsp"/>
<script>
var allFields = ['prenom','nom','mail','dateNaissance','photo'];

/* Safety net: enable everything just before the form submits */
document.getElementById('profileForm').addEventListener('submit', function() {
    allFields.forEach(function(id) {
        var el = document.getElementById(id);
        if (el) el.disabled = false;
    });
    var np = document.getElementById('newPassword');
    var cp = document.getElementById('confirmPassword');
    if (np) np.disabled = false;
    if (cp) cp.disabled = false;
});

function editProfile() {
    allFields.forEach(function(id) {
        var el = document.getElementById(id); if (el) el.disabled = false;
    });
    document.getElementById('editBtn').style.display  = 'none';
    document.getElementById('saveBtn').style.display  = '';
    document.getElementById('cancelBtn').style.display = '';
    document.getElementById('pwdBtn').style.display   = '';
}

function cancelEdit() {
    allFields.forEach(function(id) {
        var el = document.getElementById(id); if (el) el.disabled = true;
    });
    var np = document.getElementById('newPassword');
    var cp = document.getElementById('confirmPassword');
    if (np) { np.disabled = true; np.value = ''; }
    if (cp) { cp.disabled = true; cp.value = ''; }
    document.getElementById('editBtn').style.display  = '';
    document.getElementById('saveBtn').style.display  = 'none';
    document.getElementById('cancelBtn').style.display = 'none';
    document.getElementById('pwdBtn').style.display   = 'none';
    document.getElementById('passwordSection').style.display = 'none';
}

function togglePasswordSection() {
    var s = document.getElementById('passwordSection');
    var np = document.getElementById('newPassword');
    var cp = document.getElementById('confirmPassword');
    var visible = s.style.display !== 'none';
    s.style.display = visible ? 'none' : '';
    if (np) np.disabled = visible;
    if (cp) cp.disabled = visible;
    if (!visible && np) np.focus();
}
</script>
</body>
</html>
```

---

## `src/main/webapp/WEB-INF/jsp/utilisateurs.jsp`
<a id="srcmainwebappweb-infjsputilisateursjsp"></a>

```jsp
<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html lang="fr">
<head>
    <title>Utilisateurs — IPM Scolarité</title>
    <jsp:include page="/WEB-INF/jsp/partials/head.jsp"/>
    <style>
        .filter-panel {
            background: #fafafa;
            border: 1px solid #e3e3e3;
            border-radius: 4px;
            padding: 15px;
            margin-bottom: 20px;
        }
    </style>
</head>
<body>
<jsp:include page="/WEB-INF/jsp/partials/navbar.jsp"/>
<div class="page-wrapper">
    <div class="page-header">
        <h1 class="page-title"><i class="fas fa-users"></i> Gestion des Utilisateurs</h1>
    </div>

    <div class="card-section mb-4">
        <div class="section-title"><i class="fas fa-filter"></i> Filtres et Recherche</div>
        <div class="filter-panel">
            <div class="form-row form-row-2">
                <div class="form-group">
                    <label class="form-label">Recherche par texte</label>
                    <input type="text" id="userSearchInput" class="form-control" placeholder="Rechercher par nom, prénom, email..." onkeyup="filterUsers()"/>
                </div>
                <div class="form-group">
                    <label class="form-label">Filtrer par Rôle (Enum)</label>
                    <select id="userRoleFilter" class="form-control" onchange="filterUsers()">
                        <option value="ALL">Tous les rôles</option>
                        <option value="ADMIN">Administrateur</option>
                        <option value="SECRETARIAT">Secrétariat</option>
                        <option value="ENSEIGNANT">Enseignant</option>
                        <option value="ELEVEFI">Élève Formation Initiale</option>
                        <option value="ELEVEFA">Élève Formation Alternance</option>
                    </select>
                </div>
            </div>
        </div>
    </div>

    <div class="card-section">
        <div class="section-title"><i class="fas fa-list"></i> Liste des utilisateurs</div>
        <div class="table-responsive">
        <table class="miage-table" id="usersTable">
            <thead>
            <tr>
                <th>Photo</th>
                <th>Nom & Prénom</th>
                <th>Identifiant / Email</th>
                <th>Rôle</th>
                <th>Nouveau mdp</th>
                <th>Actions</th>
            </tr>
            </thead>
            <tbody>
            <c:forEach var="u" items="${utilisateurs}">
            <tr class="user-row" data-name="${u.prenom} ${u.nom}" data-email="${u.login}" data-role="${u.role}">
                <td style="width:50px; text-align:center;">
                    <img src="${pageContext.request.contextPath}/user/photo?id=${u.id}" alt="Avatar" style="width:35px; height:35px; border-radius:50%; object-fit:cover; border:1px solid #ccc;"/>
                </td>
                <td class="text-bold">${u.nom} ${u.prenom}</td>
                <td><span class="text-muted">${u.login}</span></td>
                <td>
                    <span class="badge ${u.role == 'ADMIN' ? 'badge-valide' : 'badge-pending'}">${u.role}</span>
                </td>
                <td>
                <form method="post" action="${pageContext.request.contextPath}/utilisateurs" style="margin:0;">
                    <input type="hidden" name="action" value="update_password"/>
                    <input type="hidden" name="id" value="${u.id}"/>
                    <div style="display:flex; gap:5px;">
                        <input type="password" name="newPassword" class="form-control form-control-sm" style="max-width:120px;" placeholder="Nouveau mdp" required/>
                        <button type="submit" class="btn btn-secondary btn-sm"><i class="fas fa-save"></i></button>
                    </div>
                </form>
                </td>
                <td>
                    <form method="post" action="${pageContext.request.contextPath}/utilisateurs" style="margin:0;">
                        <input type="hidden" name="action" value="delete"/>
                        <input type="hidden" name="id" value="${u.id}"/>
                        <button type="submit" class="btn btn-outline-danger btn-sm" onclick="return confirm('Supprimer définitivement cet utilisateur ?');"><i class="fas fa-trash"></i></button>
                    </form>
                </td>
            </tr>
            </c:forEach>
            </tbody>
        </table>
        </div>
    </div>
</div>
<jsp:include page="/WEB-INF/jsp/partials/scripts.jsp"/>
<script>
function filterUsers() {
    const textQuery = document.getElementById('userSearchInput').value.toLowerCase();
    const roleQuery = document.getElementById('userRoleFilter').value;

    const rows = document.querySelectorAll('.user-row');
    rows.forEach(row => {
        const name = row.getAttribute('data-name').toLowerCase();
        const email = row.getAttribute('data-email').toLowerCase();
        const role = row.getAttribute('data-role');

        const matchesText = name.includes(textQuery) || email.includes(textQuery);
        const matchesRole = (roleQuery === 'ALL') || (role === roleQuery);

        if (matchesText && matchesRole) {
            row.style.display = '';
        } else {
            row.style.display = 'none';
        }
    });
}
</script>
</body>
</html>
```

---

## `src/main/webapp/WEB-INF/web.xml`
<a id="srcmainwebappweb-infwebxml"></a>

```xml
<?xml version="1.0" encoding="UTF-8"?>
<web-app xmlns="http://xmlns.jcp.org/xml/ns/javaee"
         xmlns:xsi="http://www.w3.org/2001/XMLSchema-instance"
         xsi:schemaLocation="http://xmlns.jcp.org/xml/ns/javaee 
                             http://xmlns.jcp.org/xml/ns/javaee/web-app_3_1.xsd"
         version="3.1"
         metadata-complete="false">
    <welcome-file-list>
        <welcome-file>home</welcome-file>
    </welcome-file-list>
</web-app>
```

---

