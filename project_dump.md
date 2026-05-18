# Project Dump — `m2-ipm-projet-dai`

Total files: **38**

---

## Table of Contents

- [`pom.xml`](#pomxml)
- [`src/main/java/miage/controler/ClasseController.java`](#srcmainjavamiagecontrolerclassecontrollerjava)
- [`src/main/java/miage/controler/ClasseDetailController.java`](#srcmainjavamiagecontrolerclassedetailcontrollerjava)
- [`src/main/java/miage/controler/ClasseElevesController.java`](#srcmainjavamiagecontrolerclasseelevescontrollerjava)
- [`src/main/java/miage/controler/CreateMessageController.java`](#srcmainjavamiagecontrolercreatemessagecontrollerjava)
- [`src/main/java/miage/controler/GroupeController.java`](#srcmainjavamiagecontrolergroupecontrollerjava)
- [`src/main/java/miage/controler/GroupeElevesController.java`](#srcmainjavamiagecontrolergroupeelevescontrollerjava)
- [`src/main/java/miage/controler/HomeController.java`](#srcmainjavamiagecontrolerhomecontrollerjava)
- [`src/main/java/miage/controler/SeanceController.java`](#srcmainjavamiagecontrolerseancecontrollerjava)
- [`src/main/java/miage/controler/TestController.java`](#srcmainjavamiagecontrolertestcontrollerjava)
- [`src/main/java/miage/controler/UserConnectionController.java`](#srcmainjavamiagecontroleruserconnectioncontrollerjava)
- [`src/main/java/miage/controler/UserRegistrationController.java`](#srcmainjavamiagecontroleruserregistrationcontrollerjava)
- [`src/main/java/miage/dao/ClasseDao.java`](#srcmainjavamiagedaoclassedaojava)
- [`src/main/java/miage/dao/GroupeDao.java`](#srcmainjavamiagedaogroupedaojava)
- [`src/main/java/miage/dao/HibernateUtil.java`](#srcmainjavamiagedaohibernateutiljava)
- [`src/main/java/miage/dao/SeanceDao.java`](#srcmainjavamiagedaoseancedaojava)
- [`src/main/java/miage/dao/TestTableDao.java`](#srcmainjavamiagedaotesttabledaojava)
- [`src/main/java/miage/dao/UserDao.java`](#srcmainjavamiagedaouserdaojava)
- [`src/main/java/miage/Main.java`](#srcmainjavamiagemainjava)
- [`src/main/java/miage/metier/Classe.java`](#srcmainjavamiagemetierclassejava)
- [`src/main/java/miage/metier/Groupe.java`](#srcmainjavamiagemetiergroupejava)
- [`src/main/java/miage/metier/Role.java`](#srcmainjavamiagemetierrolejava)
- [`src/main/java/miage/metier/Seance.java`](#srcmainjavamiagemetierseancejava)
- [`src/main/java/miage/metier/TestTable.java`](#srcmainjavamiagemetiertesttablejava)
- [`src/main/java/miage/metier/User.java`](#srcmainjavamiagemetieruserjava)
- [`src/main/java/miage/utils/Hash.java`](#srcmainjavamiageutilshashjava)
- [`src/main/resources/hibernate.cfg.xml`](#srcmainresourceshibernatecfgxml)
- [`src/main/webapp/WEB-INF/jsp/classeDetail.jsp`](#srcmainwebappweb-infjspclassedetailjsp)
- [`src/main/webapp/WEB-INF/jsp/classeEleves.jsp`](#srcmainwebappweb-infjspclasseelevesjsp)
- [`src/main/webapp/WEB-INF/jsp/classes.jsp`](#srcmainwebappweb-infjspclassesjsp)
- [`src/main/webapp/WEB-INF/jsp/connectionForm.jsp`](#srcmainwebappweb-infjspconnectionformjsp)
- [`src/main/webapp/WEB-INF/jsp/createUserForm.jsp`](#srcmainwebappweb-infjspcreateuserformjsp)
- [`src/main/webapp/WEB-INF/jsp/groupeEleves.jsp`](#srcmainwebappweb-infjspgroupeelevesjsp)
- [`src/main/webapp/WEB-INF/jsp/groupes.jsp`](#srcmainwebappweb-infjspgroupesjsp)
- [`src/main/webapp/WEB-INF/jsp/index.jsp`](#srcmainwebappweb-infjspindexjsp)
- [`src/main/webapp/WEB-INF/jsp/seances.jsp`](#srcmainwebappweb-infjspseancesjsp)
- [`src/main/webapp/WEB-INF/jsp/test.jsp`](#srcmainwebappweb-infjsptestjsp)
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

## `src/main/java/miage/controler/ClasseController.java`
<a id="srcmainjavamiagecontrolerclassecontrollerjava"></a>

```java
package miage.controler;

import java.io.IOException;
import java.util.List;
import javax.servlet.ServletException;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import miage.dao.ClasseDao;
import miage.metier.Classe;

public class ClasseController extends HttpServlet {

    private final ClasseDao dao = new ClasseDao();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        List<Classe> classes = dao.list();
        request.setAttribute("classes", classes);
        request.getRequestDispatcher("/WEB-INF/jsp/classes.jsp").forward(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        String action = request.getParameter("action");

        if ("create".equals(action)) {
            String nom = request.getParameter("nomClasse");
            dao.create(new Classe(nom));

        } else if ("update".equals(action)) {
            int id = Integer.parseInt(request.getParameter("id"));
            String nom = request.getParameter("nomClasse");
            Classe obj = dao.read(id);
            if (obj != null) {
                obj.setNomClasse(nom);
                dao.update(obj);
            }

        } else if ("delete".equals(action)) {
            int id = Integer.parseInt(request.getParameter("id"));
            dao.delete(id);
        }

        response.sendRedirect(request.getContextPath() + "/classes");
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
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import miage.dao.ClasseDao;
import miage.dao.GroupeDao;
import miage.dao.HibernateUtil;
import miage.metier.Classe;
import miage.metier.Groupe;
import miage.metier.User;
import org.hibernate.Session;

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
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import miage.dao.ClasseDao;
import miage.dao.HibernateUtil;
import miage.metier.Classe;
import miage.metier.User;
import org.hibernate.Session;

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

## `src/main/java/miage/controler/CreateMessageController.java`
<a id="srcmainjavamiagecontrolercreatemessagecontrollerjava"></a>

```java
package miage.controler;

import java.io.IOException;
import java.util.List;
import javax.servlet.RequestDispatcher;
import javax.servlet.ServletException;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import miage.dao.TestTableDao;
import miage.metier.TestTable;

public class CreateMessageController extends HttpServlet {

    private final TestTableDao dao = new TestTableDao();

    @Override
    public void init() throws ServletException {
        // Seed initial data on first load (hbm2ddl.auto=create resets on each start)
        dao.create(new TestTable("valeur_1"));
        dao.create(new TestTable("valeur_2"));
        dao.create(new TestTable("valeur_3"));
    }

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        List<TestTable> items = dao.list();
        System.out.println("----- TestTable CRUD -----");
        items.forEach(System.out::println);

        request.setAttribute("items", items);
        RequestDispatcher dispatcher = request.getRequestDispatcher("/WEB-INF/jsp/index.jsp");
        dispatcher.forward(request, response);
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
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import miage.dao.ClasseDao;
import miage.dao.GroupeDao;
import miage.metier.Classe;
import miage.metier.Groupe;

public class GroupeController extends HttpServlet {

    private final GroupeDao groupeDao = new GroupeDao();
    private final ClasseDao classeDao = new ClasseDao();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        request.setAttribute("groupes", groupeDao.list());
        request.setAttribute("classes", classeDao.list());
        request.getRequestDispatcher("/WEB-INF/jsp/groupes.jsp").forward(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        String action = request.getParameter("action");

        if ("create".equals(action)) {
            String nom = request.getParameter("nomGroupe");
            int idClasse = Integer.parseInt(request.getParameter("idClasse"));
            Classe classe = classeDao.read(idClasse);
            if (classe != null) {
                groupeDao.create(new Groupe(nom, classe));
            }

        } else if ("update".equals(action)) {
            int id = Integer.parseInt(request.getParameter("id"));
            String nom = request.getParameter("nomGroupe");
            Groupe obj = groupeDao.read(id);
            if (obj != null) {
                obj.setNomGroupe(nom);
                groupeDao.update(obj);
            }

        } else if ("delete".equals(action)) {
            int id = Integer.parseInt(request.getParameter("id"));
            groupeDao.delete(id);
        }

        response.sendRedirect(request.getContextPath() + "/groupes");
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
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import miage.dao.ClasseDao;
import miage.dao.GroupeDao;
import miage.metier.Classe;
import miage.metier.Groupe;
import miage.metier.User;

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

import javax.servlet.RequestDispatcher;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

@WebServlet(
		name = "Home", 
		urlPatterns = "/home")
public class HomeController extends HttpServlet {

	@Override
	protected void 
	doGet(HttpServletRequest request, HttpServletResponse response) 
			throws ServletException, IOException {

		RequestDispatcher dispatcher = request.getRequestDispatcher("/WEB-INF/jsp/index.jsp");
		dispatcher.forward(request, response);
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
import javax.servlet.ServletException;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import miage.dao.ClasseDao;
import miage.dao.HibernateUtil;
import miage.dao.SeanceDao;
import miage.metier.Classe;
import miage.metier.Seance;
import miage.metier.User;
import org.hibernate.Session;

public class SeanceController extends HttpServlet {

    private static final DateTimeFormatter FMT = DateTimeFormatter.ofPattern("yyyy-MM-dd'T'HH:mm");

    private final SeanceDao seanceDao = new SeanceDao();
    private final ClasseDao classeDao = new ClasseDao();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        request.setAttribute("seances", seanceDao.list());
        request.setAttribute("classes", classeDao.list());
        request.setAttribute("utilisateurs", listUsers());
        request.getRequestDispatcher("/WEB-INF/jsp/seances.jsp").forward(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        String action = request.getParameter("action");

        if ("create".equals(action)) {
            Seance s = new Seance();
            s.setNomSeance(request.getParameter("nomSeance"));
            s.setHeureDebut(parseDateTime(request.getParameter("heureDebut")));
            s.setHeureFin(parseDateTime(request.getParameter("heureFin")));

            String idEnseignant = request.getParameter("idEnseignant");
            if (idEnseignant != null && !idEnseignant.isEmpty()) {
                s.setEnseignant(getUser(Integer.parseInt(idEnseignant)));
            }

            String idClasse = request.getParameter("idClasse");
            if (idClasse != null && !idClasse.isEmpty()) {
                s.setClasse(classeDao.read(Integer.parseInt(idClasse)));
            }

            seanceDao.create(s);

        } else if ("delete".equals(action)) {
            int id = Integer.parseInt(request.getParameter("id"));
            seanceDao.delete(id);
        }

        response.sendRedirect(request.getContextPath() + "/seances");
    }

    private LocalDateTime parseDateTime(String value) {
        if (value == null || value.isEmpty()) return null;
        String normalized = value.length() == 16 ? value : value.substring(0, 16);
        return LocalDateTime.parse(normalized, FMT);
    }

    private List<User> listUsers() {
        try (Session session = HibernateUtil.getSessionFactory().getCurrentSession()) {
            session.beginTransaction();
            List<User> result = session.createQuery("FROM User", User.class).list();
            session.getTransaction().commit();
            return result;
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
}
```

---

## `src/main/java/miage/controler/TestController.java`
<a id="srcmainjavamiagecontrolertestcontrollerjava"></a>

```java
package miage.controler;

import java.io.IOException;
import java.util.List;
import javax.servlet.ServletException;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import miage.dao.TestTableDao;
import miage.metier.TestTable;

public class TestController extends HttpServlet {

    private final TestTableDao dao = new TestTableDao();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        List<TestTable> items = dao.list();
        request.setAttribute("items", items);
        request.getRequestDispatcher("/WEB-INF/jsp/test.jsp").forward(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        String action = request.getParameter("action");

        if ("create".equals(action)) {
            String val = request.getParameter("testAttribute");
            dao.create(new TestTable(val));

        } else if ("update".equals(action)) {
            int id = Integer.parseInt(request.getParameter("id"));
            String val = request.getParameter("testAttribute");
            TestTable obj = dao.read(id);
            if (obj != null) {
                obj.setTestAttribute(val);
                dao.update(obj);
            }

        } else if ("delete".equals(action)) {
            int id = Integer.parseInt(request.getParameter("id"));
            dao.delete(id);
        }

        response.sendRedirect(request.getContextPath() + "/test");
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

## `src/main/java/miage/controler/UserRegistrationController.java`
<a id="srcmainjavamiagecontroleruserregistrationcontrollerjava"></a>

```java
package miage.controler;

import java.io.IOException;
import java.sql.Date;

import javax.servlet.RequestDispatcher;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

import miage.dao.UserDao;
import miage.metier.User;

@WebServlet(
		name = "UserRegistration", 
		urlPatterns = "/registration")
public class UserRegistrationController extends HttpServlet {
	private final String INSCRIPTION_FORM = "/WEB-INF/jsp/createUserForm.jsp";
	private final UserDao userDao = new UserDao();
	 
	 @Override
	protected void 
	doGet(HttpServletRequest request, HttpServletResponse response) 
			throws ServletException, IOException {
		 HttpSession s = request.getSession(true);
		 User u = (User) s.getAttribute("user");
		 
		 if (u == null) {
			 RequestDispatcher dispatcher = request.getRequestDispatcher(INSCRIPTION_FORM);
			 dispatcher.forward(request, response);
		 } else {
			 response.sendRedirect(request.getContextPath() + "/home");
		 }

	}
 
	@Override
	protected void 
	doPost(HttpServletRequest request, HttpServletResponse response) 
			throws ServletException, IOException {
		HttpSession s = request.getSession(true);
		
		String prenom = request.getParameter("prenom");
		String nom = request.getParameter("nom");
		String email = request.getParameter("email");
		String dateN = request.getParameter("birthdate");
		String picture = request.getParameter("picture");
		String pwd = request.getParameter("pwd");
		
		// Convert String to Date
		Date realDateN = Date.valueOf(dateN);
		
		// Create User
		User user = new User(prenom, nom, email, picture, pwd, realDateN);
		User existingUser = userDao.getByEmail(email);
		
		if (existingUser != null) {
			// logique utilisateur existant
		} else {
			userDao.create(user);
			s.setAttribute("user", user);
		}

        response.sendRedirect(request.getContextPath() + "/home");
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

            configuration.addAnnotatedClass(miage.metier.TestTable.class);
            configuration.addAnnotatedClass(miage.metier.User.class);
            configuration.addAnnotatedClass(miage.metier.Classe.class);
            configuration.addAnnotatedClass(miage.metier.Seance.class);
            configuration.addAnnotatedClass(miage.metier.Groupe.class);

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

## `src/main/java/miage/dao/SeanceDao.java`
<a id="srcmainjavamiagedaoseancedaojava"></a>

```java
package miage.dao;

import java.util.List;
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
            session.update(obj);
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

    // JOIN FETCH loads enseignant and classe while session is open, avoiding LazyInitializationException
    public List<Seance> list() {
        try (Session session = HibernateUtil.getSessionFactory().getCurrentSession()) {
            session.beginTransaction();
            List<Seance> result = session.createQuery(
                "SELECT s FROM Seance s LEFT JOIN FETCH s.enseignant LEFT JOIN FETCH s.classe",
                Seance.class
            ).list();
            session.getTransaction().commit();
            return result;
        }
    }
}
```

---

## `src/main/java/miage/dao/TestTableDao.java`
<a id="srcmainjavamiagedaotesttabledaojava"></a>

```java
package miage.dao;

import java.util.List;
import miage.metier.TestTable;
import org.hibernate.Session;
import org.hibernate.Transaction;

public class TestTableDao {

    /*----- CREATE -----*/
    public void create(TestTable obj) {
        try (Session session = HibernateUtil.getSessionFactory().getCurrentSession()) {
            Transaction t = session.beginTransaction();
            session.save(obj);
            t.commit();
        }
    }

    /*----- READ -----*/
    public TestTable read(int id) {
        try (Session session = HibernateUtil.getSessionFactory().getCurrentSession()) {
            session.beginTransaction();
            TestTable obj = session.get(TestTable.class, id);
            session.getTransaction().commit();
            return obj;
        }
    }

    /*----- UPDATE -----*/
    public void update(TestTable obj) {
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
            TestTable obj = session.get(TestTable.class, id);
            if (obj != null) session.delete(obj);
            t.commit();
        }
    }

    /*----- LIST ALL -----*/
    public List<TestTable> list() {
        try (Session session = HibernateUtil.getSessionFactory().getCurrentSession()) {
            session.beginTransaction();
            List<TestTable> result = session.createQuery("from TestTable", TestTable.class).list();
            session.getTransaction().commit();
            return result;
        }
    }
}
```

---

## `src/main/java/miage/dao/UserDao.java`
<a id="srcmainjavamiagedaouserdaojava"></a>

```java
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
```

---

## `src/main/java/miage/Main.java`
<a id="srcmainjavamiagemainjava"></a>

```java
package miage;

import org.apache.catalina.Context;
import org.apache.catalina.core.StandardContext;
import org.apache.catalina.startup.Tomcat;

import java.io.File;


public class Main {

    private static final int PORT = 8080;

    public static void main(String[] args) throws Exception {

        Tomcat tomcat = new Tomcat();
        tomcat.setPort(PORT);
        tomcat.getConnector();

        String webappPath = new File("src/main/webapp").getAbsolutePath();
        Context ctx = tomcat.addWebapp("", webappPath);

        ctx.setParentClassLoader(Thread.currentThread().getContextClassLoader());
        ((StandardContext) ctx).setDelegate(true);

        System.out.println("===========================================");
        System.out.println("  Application : http://localhost:" + PORT + "/home");
        System.out.println("  Test DB     : http://localhost:" + PORT + "/create-message");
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
    public String toString() {
        return "Classe{id=" + idClasse + ", nom='" + nomClasse + "'}";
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
    public String toString() {
        return "Groupe{id=" + idGroupe + ", nom='" + nomGroupe + "', classe=" + (classe != null ? classe.getNomClasse() : "null") + "}";
    }
}
```

---

## `src/main/java/miage/metier/Role.java`
<a id="srcmainjavamiagemetierrolejava"></a>

```java
package miage.metier;

public enum Role {
	ELEVEFI,
	ELEVEFA,
	ENSEIGNANT,
	SCOLARITE,
	ADMIN	
}
```

---

## `src/main/java/miage/metier/Seance.java`
<a id="srcmainjavamiagemetierseancejava"></a>

```java
package miage.metier;

import java.time.LocalDateTime;
import javax.persistence.Entity;
import javax.persistence.FetchType;
import javax.persistence.GeneratedValue;
import javax.persistence.GenerationType;
import javax.persistence.Id;
import javax.persistence.JoinColumn;
import javax.persistence.ManyToOne;
import javax.persistence.Table;

@Entity
@Table(name = "SEANCE")
public class Seance {

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private int idSeance;

    private String nomSeance;

    private boolean appelFait = false;

    private LocalDateTime heureDebut;

    private LocalDateTime heureFin;

    @ManyToOne(fetch = FetchType.EAGER)
    @JoinColumn(name = "idEnseignant")
    private User enseignant;

    @ManyToOne(fetch = FetchType.EAGER)
    @JoinColumn(name = "idClasse")
    private Classe classe;

    public Seance() {}

    public int getIdSeance() { return idSeance; }
    public void setIdSeance(int idSeance) { this.idSeance = idSeance; }

    public String getNomSeance() { return nomSeance; }
    public void setNomSeance(String nomSeance) { this.nomSeance = nomSeance; }

    public boolean isAppelFait() { return appelFait; }
    public void setAppelFait(boolean appelFait) { this.appelFait = appelFait; }

    public LocalDateTime getHeureDebut() { return heureDebut; }
    public void setHeureDebut(LocalDateTime heureDebut) { this.heureDebut = heureDebut; }

    public LocalDateTime getHeureFin() { return heureFin; }
    public void setHeureFin(LocalDateTime heureFin) { this.heureFin = heureFin; }

    public User getEnseignant() { return enseignant; }
    public void setEnseignant(User enseignant) { this.enseignant = enseignant; }

    public Classe getClasse() { return classe; }
    public void setClasse(Classe classe) { this.classe = classe; }

    @Override
    public String toString() {
        return "Seance{id=" + idSeance + ", nom='" + nomSeance + "', debut=" + heureDebut + "}";
    }
}
```

---

## `src/main/java/miage/metier/TestTable.java`
<a id="srcmainjavamiagemetiertesttablejava"></a>

```java
package miage.metier;

import javax.persistence.Entity;
import javax.persistence.GeneratedValue;
import javax.persistence.GenerationType;
import javax.persistence.Id;
import javax.persistence.Table;

@Entity
@Table(name = "testTable")
public class TestTable {

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private int id;

    private String testAttribute;

    public TestTable() {}

    public TestTable(String testAttribute) {
        this.testAttribute = testAttribute;
    }

    public int getId() { return id; }
    public void setId(int id) { this.id = id; }

    public String getTestAttribute() { return testAttribute; }
    public void setTestAttribute(String testAttribute) { this.testAttribute = testAttribute; }

    @Override
    public String toString() {
        return "TestTable{id=" + id + ", testAttribute='" + testAttribute + "'}";
    }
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
import javax.persistence.Table;

import miage.utils.Hash;

@Entity
@Table(name = "User")
public class User {

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private int id;

    private String prenom;
    
    private String nom;
    
    private String mail;
    
    private Date dateNaissance;
    
    private String photo;
    
    private String mdp;
    
    private Role role = null;

    public User() {}

    public User(String prenom, String nom, String mail, String photo, String mdp, Date dateN) {
        this.prenom = prenom;
        this.nom = nom;
        this.mail = mail;
        this.photo = photo;
		this.mdp = Hash.hash(mdp);
		this.dateNaissance = dateN;
    }

    public int getId() { return id; }
    public void setId(int id) { this.id = id; }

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

	public String getPhoto() {
		return photo;
	}

	public void setPhoto(String photo) {
		this.photo = photo;
	}

	public String getMdp() {
		return mdp;
	}

	public void setMdp(String mdp) {
		this.mdp = mdp;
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
		return "Utilisateur [id=" + id + ", prenom=" + prenom + ", nom=" + nom + ", mail=" + mail + ", photo=" + photo
				+ ", mdp=" + mdp + "]";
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

## `src/main/webapp/WEB-INF/jsp/classeDetail.jsp`
<a id="srcmainwebappweb-infjspclassedetailjsp"></a>

```jsp
<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html lang="fr">
<head>
    <meta charset="UTF-8">
    <title>${classe.nomClasse}</title>
    <style>
        body { font-family: Arial, sans-serif; max-width: 820px; margin: 40px auto; color: #222; }
        h2 { margin-bottom: 4px; }
        h3 { margin-top: 36px; border-bottom: 2px solid #ddd; padding-bottom: 6px; }
        a { color: #555; text-decoration: none; }
        a:hover { text-decoration: underline; }
        .back { font-size: 0.9em; color: #888; }
        table { width: 100%; border-collapse: collapse; margin-top: 12px; }
        th, td { border: 1px solid #ddd; padding: 8px 12px; text-align: left; }
        th { background: #f5f5f5; font-weight: 600; }
        input[type=text] { padding: 6px 8px; border: 1px solid #ccc; border-radius: 3px; }
        select { padding: 6px 8px; border: 1px solid #ccc; border-radius: 3px; }
        button { padding: 6px 12px; cursor: pointer; border: 1px solid #bbb; border-radius: 3px; background: #fff; }
        button:hover { background: #f0f0f0; }
        button.danger { border-color: #e99; color: #c00; }
        button.danger:hover { background: #fff0f0; }
        .inline { display: flex; gap: 6px; align-items: center; }
        .badge { padding: 2px 8px; border-radius: 10px; font-size: 0.82em; font-weight: 600; }
        .count { color: #888; font-size: 0.9em; }
        .rename-form { display: inline-flex; gap: 6px; align-items: center; margin-left: 12px; }
        .add-bar { margin-top: 14px; display: flex; gap: 8px; align-items: center; }
    </style>
</head>
<body>

    <p class="back"><a href="${pageContext.request.contextPath}/classes">← Toutes les classes</a></p>

    <!-- Class title + rename -->
    <div class="inline">
        <h2>${classe.nomClasse}</h2>
        <form method="post" action="${pageContext.request.contextPath}/classe" class="rename-form">
            <input type="hidden" name="action" value="rename-class"/>
            <input type="hidden" name="idClasse" value="${classe.idClasse}"/>
            <input type="text" name="nomClasse" value="${classe.nomClasse}" style="width:180px;" required/>
            <button type="submit">Renommer</button>
        </form>
    </div>

    <!-- ========== STUDENTS ========== -->
    <h3>Élèves <span class="count">(${classe.eleves.size()})</span></h3>

    <!-- Add student -->
    <c:choose>
        <c:when test="${not empty notEnrolled}">
            <form method="post" action="${pageContext.request.contextPath}/classe" class="add-bar">
                <input type="hidden" name="action" value="add-eleve"/>
                <input type="hidden" name="idClasse" value="${classe.idClasse}"/>
                <select name="idUser" required>
                    <option value="">— Choisir un étudiant —</option>
                    <c:forEach var="u" items="${notEnrolled}">
                        <option value="${u.id}">${u.prenom} ${u.nom} (${u.mail})</option>
                    </c:forEach>
                </select>
                <button type="submit">Ajouter à la classe</button>
            </form>
        </c:when>
        <c:otherwise>
            <p class="count">Tous les utilisateurs enregistrés sont déjà dans cette classe.</p>
        </c:otherwise>
    </c:choose>

    <!-- Enrolled students table -->
    <c:choose>
        <c:when test="${not empty classe.eleves}">
            <table>
                <tr><th>Prénom</th><th>Nom</th><th>Mail</th><th></th></tr>
                <c:forEach var="u" items="${classe.eleves}">
                    <tr>
                        <td>${u.prenom}</td>
                        <td>${u.nom}</td>
                        <td>${u.mail}</td>
                        <td>
                            <form method="post" action="${pageContext.request.contextPath}/classe">
                                <input type="hidden" name="action" value="remove-eleve"/>
                                <input type="hidden" name="idClasse" value="${classe.idClasse}"/>
                                <input type="hidden" name="idUser" value="${u.id}"/>
                                <button type="submit" class="danger">Retirer de la classe</button>
                            </form>
                        </td>
                    </tr>
                </c:forEach>
            </table>
        </c:when>
        <c:otherwise>
            <p class="count">Aucun élève dans cette classe.</p>
        </c:otherwise>
    </c:choose>

    <!-- ========== GROUPS ========== -->
    <h3>Groupes de TD <span class="count">(${groupes.size()})</span></h3>

    <!-- Create group -->
    <form method="post" action="${pageContext.request.contextPath}/classe" class="add-bar">
        <input type="hidden" name="action" value="create-groupe"/>
        <input type="hidden" name="idClasse" value="${classe.idClasse}"/>
        <input type="text" name="nomGroupe" placeholder="Nom du groupe (ex: TD1)" style="width:200px;" required/>
        <button type="submit">Créer un groupe</button>
    </form>

    <c:choose>
        <c:when test="${not empty groupes}">
            <table>
                <tr><th>Nom</th><th>Élèves</th><th>Gérer les élèves</th><th>Renommer</th><th></th></tr>
                <c:forEach var="g" items="${groupes}">
                    <tr>
                        <td>${g.nomGroupe}</td>
                        <td>${g.eleves.size()}</td>
                        <td>
                            <a href="${pageContext.request.contextPath}/groupe-eleves?idGroupe=${g.idGroupe}">Gérer les élèves →</a>
                        </td>
                        <td>
                            <form method="post" action="${pageContext.request.contextPath}/classe" class="inline">
                                <input type="hidden" name="action" value="rename-groupe"/>
                                <input type="hidden" name="idClasse" value="${classe.idClasse}"/>
                                <input type="hidden" name="idGroupe" value="${g.idGroupe}"/>
                                <input type="text" name="nomGroupe" value="${g.nomGroupe}" style="width:120px;" required/>
                                <button type="submit">OK</button>
                            </form>
                        </td>
                        <td>
                            <form method="post" action="${pageContext.request.contextPath}/classe">
                                <input type="hidden" name="action" value="delete-groupe"/>
                                <input type="hidden" name="idClasse" value="${classe.idClasse}"/>
                                <input type="hidden" name="idGroupe" value="${g.idGroupe}"/>
                                <button type="submit" class="danger">Supprimer</button>
                            </form>
                        </td>
                    </tr>
                </c:forEach>
            </table>
        </c:when>
        <c:otherwise>
            <p class="count">Aucun groupe dans cette classe.</p>
        </c:otherwise>
    </c:choose>

</body>
</html>
```

---

## `src/main/webapp/WEB-INF/jsp/classeEleves.jsp`
<a id="srcmainwebappweb-infjspclasseelevesjsp"></a>

```jsp
<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html lang="fr">
<head>
    <meta charset="UTF-8">
    <title>Élèves de la classe</title>
    <style>
        body { font-family: Arial, sans-serif; max-width: 700px; margin: 40px auto; }
        table { width: 100%; border-collapse: collapse; margin-top: 20px; }
        th, td { border: 1px solid #ccc; padding: 8px 12px; text-align: left; }
        th { background: #f0f0f0; }
        button { padding: 5px 10px; cursor: pointer; }
        .badge { padding: 3px 8px; border-radius: 4px; font-size: 0.85em; }
        .in { background: #d4edda; color: #155724; }
        .out { background: #f8d7da; color: #721c24; }
        a { color: #333; }
    </style>
</head>
<body>
    <h2>Classe : ${classe.nomClasse}</h2>
    <a href="${pageContext.request.contextPath}/classes">← Retour aux classes</a>

    <table>
        <tr><th>ID</th><th>Prénom</th><th>Nom</th><th>Mail</th><th>Statut</th><th>Action</th></tr>
        <c:forEach var="u" items="${allUsers}">
            <tr>
                <td>${u.id}</td>
                <td>${u.prenom}</td>
                <td>${u.nom}</td>
                <td>${u.mail}</td>
                <td>
                    <c:choose>
                        <c:when test="${eleveIds.contains(u.id)}">
                            <span class="badge in">Dans la classe</span>
                        </c:when>
                        <c:otherwise>
                            <span class="badge out">Non inscrit</span>
                        </c:otherwise>
                    </c:choose>
                </td>
                <td>
                    <c:choose>
                        <c:when test="${eleveIds.contains(u.id)}">
                            <form method="post" action="${pageContext.request.contextPath}/classe-eleves">
                                <input type="hidden" name="action" value="remove"/>
                                <input type="hidden" name="idClasse" value="${classe.idClasse}"/>
                                <input type="hidden" name="idUser" value="${u.id}"/>
                                <button type="submit">Retirer</button>
                            </form>
                        </c:when>
                        <c:otherwise>
                            <form method="post" action="${pageContext.request.contextPath}/classe-eleves">
                                <input type="hidden" name="action" value="add"/>
                                <input type="hidden" name="idClasse" value="${classe.idClasse}"/>
                                <input type="hidden" name="idUser" value="${u.id}"/>
                                <button type="submit">Ajouter</button>
                            </form>
                        </c:otherwise>
                    </c:choose>
                </td>
            </tr>
        </c:forEach>
    </table>
</body>
</html>
```

---

## `src/main/webapp/WEB-INF/jsp/classes.jsp`
<a id="srcmainwebappweb-infjspclassesjsp"></a>

```jsp
<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html lang="fr">
<head>
    <meta charset="UTF-8">
    <title>Gestion des classes</title>
    <style>
        body { font-family: Arial, sans-serif; max-width: 700px; margin: 40px auto; }
        table { width: 100%; border-collapse: collapse; margin-top: 20px; }
        th, td { border: 1px solid #ccc; padding: 8px 12px; text-align: left; }
        th { background: #f0f0f0; }
        input[type=text] { padding: 6px; width: 220px; }
        button { padding: 6px 12px; cursor: pointer; }
        .add-form { margin-top: 20px; display: flex; gap: 8px; align-items: center; }
        a { color: #333; }
    </style>
</head>
<body>
    <h2>Gestion des classes</h2>
    <a href="${pageContext.request.contextPath}/home">← Accueil</a>

    <form method="post" action="${pageContext.request.contextPath}/classes" class="add-form">
        <input type="hidden" name="action" value="create"/>
        <input type="text" name="nomClasse" placeholder="Nom de la classe" required/>
        <button type="submit">Créer</button>
    </form>

    <table>
        <tr><th>Nom</th><th></th><th></th></tr>
        <c:forEach var="cl" items="${classes}">
            <tr>
                <td>${cl.nomClasse}</td>
                <td>
                    <a href="${pageContext.request.contextPath}/classe?idClasse=${cl.idClasse}">Gérer →</a>
                </td>
                <td>
                    <form method="post" action="${pageContext.request.contextPath}/classes">
                        <input type="hidden" name="action" value="delete"/>
                        <input type="hidden" name="id" value="${cl.idClasse}"/>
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

## `src/main/webapp/WEB-INF/jsp/connectionForm.jsp`
<a id="srcmainwebappweb-infjspconnectionformjsp"></a>

```jsp
<%@ page contentType="text/html;charset=UTF-8" language="java"%>
<!DOCTYPE html>
<html lang="fr">
<head>
<meta charset="UTF-8" />
<meta name="Author" content="Sloane Métayer" />
<title>Formulaire</title>
<link rel="stylesheet" type="text/css" href="" />
</head>
<body>
	<div class="container">
		<h1>Connexion</h1>
		<form action="${pageContext.request.contextPath}/connection"
			method="post">
			
			<div style="color : red; display: ${not empty sessionScope.error_msg ? 'block' : 'none'};">
				${sessionScope.error_msg}
			</div>
			
			<label for="email">Mail:</label><input name="email" type="email" required/>
			<label for="pwd">Mot de Passe:</label><input name="pwd" type="password" required/>
			
			<input type="submit" value="Se connecter" />
		</form>
		<a href="${pageContext.request.contextPath}/home">Retour menu
			principal</a>
	</div>
</body>
</html>
```

---

## `src/main/webapp/WEB-INF/jsp/createUserForm.jsp`
<a id="srcmainwebappweb-infjspcreateuserformjsp"></a>

```jsp
<%@ page contentType="text/html;charset=UTF-8" language="java"%>
<!DOCTYPE html>
<html lang="fr">
<head>
<meta charset="UTF-8" />
<meta name="Author" content="Sloane Métayer" />
<title>Formulaire</title>
<link rel="stylesheet" type="text/css" href="" />
</head>
<body>
	<div class="container">
		<h1>Inscription</h1>
		<form action="${pageContext.request.contextPath}/registration"
			method="post">
			
			<label for="prenom">Prénom:</label><input name="prenom" required/>
			<label for="nom">Nom:</label><input name="nom" required/>
			<label for="email">Mail:</label><input name="email" type="email" required/>
			<label for="birthdate">Date de Naissance:</label><input name="birthdate" type="date" required/>
			<label for="pwd">Mot de Passe:</label><input name="pwd" type="password" required/>
			<label for="picture">Photo:</label><input name="picture" type="file" accept="image/png, image/jpeg"/>
			<input type="submit" value="S'inscrire" />
		</form>
		<a href="${pageContext.request.contextPath}/home">Retour menu
			principal</a>
	</div>
</body>
</html>
```

---

## `src/main/webapp/WEB-INF/jsp/groupeEleves.jsp`
<a id="srcmainwebappweb-infjspgroupeelevesjsp"></a>

```jsp
<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html lang="fr">
<head>
    <meta charset="UTF-8">
    <title>${groupe.nomGroupe} — ${groupe.classe.nomClasse}</title>
    <style>
        body { font-family: Arial, sans-serif; max-width: 820px; margin: 40px auto; color: #222; }
        h2 { margin-bottom: 4px; }
        h3 { margin-top: 28px; border-bottom: 2px solid #ddd; padding-bottom: 6px; }
        a { color: #555; text-decoration: none; }
        a:hover { text-decoration: underline; }
        .back { font-size: 0.9em; color: #888; }
        .subtitle { color: #888; margin: 0 0 16px; font-size: 0.95em; }
        table { width: 100%; border-collapse: collapse; margin-top: 12px; }
        th, td { border: 1px solid #ddd; padding: 8px 12px; text-align: left; }
        th { background: #f5f5f5; font-weight: 600; }
        input[type=text] { padding: 6px 8px; border: 1px solid #ccc; border-radius: 3px; }
        button { padding: 6px 12px; cursor: pointer; border: 1px solid #bbb; border-radius: 3px; background: #fff; }
        button:hover { background: #f0f0f0; }
        button.danger { border-color: #e99; color: #c00; }
        button.danger:hover { background: #fff0f0; }
        .inline { display: flex; gap: 6px; align-items: center; }
        .badge { padding: 2px 8px; border-radius: 10px; font-size: 0.82em; font-weight: 600; }
        .in  { background: #d4edda; color: #155724; }
        .out { background: #f8d7da; color: #721c24; }
        .count { color: #888; font-size: 0.9em; }
        .note { color: #888; font-size: 0.88em; margin-top: 6px; }
    </style>
</head>
<body>

    <p class="back">
        <a href="${pageContext.request.contextPath}/classe?idClasse=${groupe.classe.idClasse}">← Retour à la classe ${groupe.classe.nomClasse}</a>
    </p>

    <!-- Group title + rename -->
    <div class="inline">
        <h2>${groupe.nomGroupe}</h2>
        <form method="post" action="${pageContext.request.contextPath}/groupe-eleves" class="inline" style="margin-left:12px;">
            <input type="hidden" name="action" value="rename"/>
            <input type="hidden" name="idGroupe" value="${groupe.idGroupe}"/>
            <input type="text" name="nomGroupe" value="${groupe.nomGroupe}" style="width:160px;" required/>
            <button type="submit">Renommer</button>
        </form>
    </div>
    <p class="subtitle">Classe : ${groupe.classe.nomClasse} &nbsp;·&nbsp; ${groupe.eleves.size()} élève(s) dans ce groupe</p>

    <h3>Élèves <span class="count">(inscrits dans la classe)</span></h3>
    <p class="note">Seuls les élèves inscrits dans la classe peuvent être ajoutés au groupe.</p>

    <c:choose>
        <c:when test="${not empty classeEleves}">
            <table>
                <tr><th>Prénom</th><th>Nom</th><th>Mail</th><th>Statut</th><th>Action</th></tr>
                <c:forEach var="u" items="${classeEleves}">
                    <tr>
                        <td>${u.prenom}</td>
                        <td>${u.nom}</td>
                        <td>${u.mail}</td>
                        <td>
                            <c:choose>
                                <c:when test="${groupeEleveIds.contains(u.id)}">
                                    <span class="badge in">Dans le groupe</span>
                                </c:when>
                                <c:otherwise>
                                    <span class="badge out">Non assigné</span>
                                </c:otherwise>
                            </c:choose>
                        </td>
                        <td>
                            <c:choose>
                                <c:when test="${groupeEleveIds.contains(u.id)}">
                                    <form method="post" action="${pageContext.request.contextPath}/groupe-eleves">
                                        <input type="hidden" name="action" value="remove"/>
                                        <input type="hidden" name="idGroupe" value="${groupe.idGroupe}"/>
                                        <input type="hidden" name="idUser" value="${u.id}"/>
                                        <button type="submit" class="danger">Retirer du groupe</button>
                                    </form>
                                </c:when>
                                <c:otherwise>
                                    <form method="post" action="${pageContext.request.contextPath}/groupe-eleves">
                                        <input type="hidden" name="action" value="add"/>
                                        <input type="hidden" name="idGroupe" value="${groupe.idGroupe}"/>
                                        <input type="hidden" name="idUser" value="${u.id}"/>
                                        <button type="submit">Ajouter au groupe</button>
                                    </form>
                                </c:otherwise>
                            </c:choose>
                        </td>
                    </tr>
                </c:forEach>
            </table>
        </c:when>
        <c:otherwise>
            <p class="count">Aucun élève inscrit dans la classe. <a href="${pageContext.request.contextPath}/classe?idClasse=${groupe.classe.idClasse}">Ajouter des élèves à la classe →</a></p>
        </c:otherwise>
    </c:choose>

</body>
</html>
```

---

## `src/main/webapp/WEB-INF/jsp/groupes.jsp`
<a id="srcmainwebappweb-infjspgroupesjsp"></a>

```jsp
<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html lang="fr">
<head>
    <meta charset="UTF-8">
    <title>Gestion des groupes de TD</title>
    <style>
        body { font-family: Arial, sans-serif; max-width: 800px; margin: 40px auto; }
        table { width: 100%; border-collapse: collapse; margin-top: 20px; }
        th, td { border: 1px solid #ccc; padding: 8px 12px; text-align: left; }
        th { background: #f0f0f0; }
        input[type=text], select { padding: 6px; }
        button { padding: 6px 12px; cursor: pointer; }
        .add-form { margin-top: 20px; display: flex; gap: 8px; align-items: center; flex-wrap: wrap; }
        a { color: #333; margin-right: 12px; }
    </style>
</head>
<body>
    <h2>Gestion des groupes de TD</h2>
    <a href="${pageContext.request.contextPath}/home">← Accueil</a>
    <a href="${pageContext.request.contextPath}/classes">Gérer les classes</a>

    <form method="post" action="${pageContext.request.contextPath}/groupes" class="add-form">
        <input type="hidden" name="action" value="create"/>
        <input type="text" name="nomGroupe" placeholder="Nom du groupe (ex: TD1)" required/>
        <select name="idClasse" required>
            <option value="">— Choisir une classe —</option>
            <c:forEach var="cl" items="${classes}">
                <option value="${cl.idClasse}">${cl.nomClasse}</option>
            </c:forEach>
        </select>
        <button type="submit">Créer</button>
    </form>

    <table>
        <tr><th>ID</th><th>Nom</th><th>Classe</th><th>Élèves</th><th>Modifier</th><th>Élèves</th><th>Supprimer</th></tr>
        <c:forEach var="g" items="${groupes}">
            <tr>
                <td>${g.idGroupe}</td>
                <td>
                    <form method="post" action="${pageContext.request.contextPath}/groupes" style="display:flex;gap:6px;">
                        <input type="hidden" name="action" value="update"/>
                        <input type="hidden" name="id" value="${g.idGroupe}"/>
                        <input type="text" name="nomGroupe" value="${g.nomGroupe}" required/>
                        <button type="submit">Modifier</button>
                    </form>
                </td>
                <td>${g.classe.nomClasse}</td>
                <td>${g.eleves.size()}</td>
                <td>
                    <a href="${pageContext.request.contextPath}/groupe-eleves?idGroupe=${g.idGroupe}">Gérer les élèves</a>
                </td>
                <td>
                    <form method="post" action="${pageContext.request.contextPath}/groupes">
                        <input type="hidden" name="action" value="delete"/>
                        <input type="hidden" name="id" value="${g.idGroupe}"/>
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

## `src/main/webapp/WEB-INF/jsp/index.jsp`
<a id="srcmainwebappweb-infjspindexjsp"></a>

```jsp
<%@ page contentType="text/html;charset=UTF-8" language="java"%>
<%@ page import="miage.metier.User" %>
<!DOCTYPE html>
<html lang="fr">
<head>
<meta charset="UTF-8" />
<meta name="Author" content="Sloane Métayer" />
<title>Accueil</title>
</head>
<body>
    <div class="container">
        <h1>Projet Miage 1</h1>
        <ul>
            <% 

                if (session.getAttribute("user") == null) { 
            %>
                <!-- Bloc exécuté si l'utilisateur n'est pas connecté -->
                <li><a href="${pageContext.request.contextPath}/registration">S'inscrire</a></li>
                <li><a href="${pageContext.request.contextPath}/connection">Se connecter</a></li>
            <% 
                } else { 
            %>
            	
                <li><a href="${pageContext.request.contextPath}/create-message">Saisir un message</a></li>
            <% 
                } 
            %>
        </ul>
    </div>
</body>
</html>
```

---

## `src/main/webapp/WEB-INF/jsp/seances.jsp`
<a id="srcmainwebappweb-infjspseancesjsp"></a>

```jsp
<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html lang="fr">
<head>
    <meta charset="UTF-8">
    <title>Gestion des séances</title>
    <style>
        body { font-family: Arial, sans-serif; max-width: 900px; margin: 40px auto; }
        table { width: 100%; border-collapse: collapse; margin-top: 20px; }
        th, td { border: 1px solid #ccc; padding: 8px 12px; text-align: left; }
        th { background: #f0f0f0; }
        input[type=text], input[type=datetime-local], select { padding: 6px; }
        button { padding: 6px 12px; cursor: pointer; }
        .create-form { margin-top: 20px; display: grid; grid-template-columns: 1fr 1fr; gap: 10px; max-width: 600px; }
        .create-form label { font-weight: bold; }
        .create-form .full { grid-column: 1 / -1; }
        a { color: #333; }
    </style>
</head>
<body>
    <h2>Gestion des séances</h2>
    <a href="${pageContext.request.contextPath}/home">← Accueil</a>
    <a href="${pageContext.request.contextPath}/classes" style="margin-left:16px;">Gérer les classes</a>

    <form method="post" action="${pageContext.request.contextPath}/seances" class="create-form">
        <input type="hidden" name="action" value="create"/>

        <div>
            <label>Nom de la séance</label><br/>
            <input type="text" name="nomSeance" placeholder="ex: Mathématiques TD" required style="width:100%;"/>
        </div>

        <div>
            <label>Classe</label><br/>
            <select name="idClasse" style="width:100%;">
                <option value="">— Aucune —</option>
                <c:forEach var="cl" items="${classes}">
                    <option value="${cl.idClasse}">${cl.nomClasse}</option>
                </c:forEach>
            </select>
        </div>

        <div>
            <label>Heure de début</label><br/>
            <input type="datetime-local" name="heureDebut" required style="width:100%;"/>
        </div>

        <div>
            <label>Heure de fin</label><br/>
            <input type="datetime-local" name="heureFin" required style="width:100%;"/>
        </div>

        <div class="full">
            <label>Enseignant</label><br/>
            <select name="idEnseignant" style="width:50%;">
                <option value="">— Aucun —</option>
                <c:forEach var="u" items="${utilisateurs}">
                    <option value="${u.id}">${u.prenom} ${u.nom}</option>
                </c:forEach>
            </select>
        </div>

        <div class="full">
            <button type="submit">Créer la séance</button>
        </div>
    </form>

    <table>
        <tr>
            <th>ID</th><th>Nom</th><th>Début</th><th>Fin</th>
            <th>Enseignant</th><th>Classe</th><th>Appel fait</th><th>Supprimer</th>
        </tr>
        <c:forEach var="s" items="${seances}">
            <tr>
                <td>${s.idSeance}</td>
                <td>${s.nomSeance}</td>
                <td>${s.heureDebut}</td>
                <td>${s.heureFin}</td>
                <td>
                    <c:choose>
                        <c:when test="${not empty s.enseignant}">${s.enseignant.prenom} ${s.enseignant.nom}</c:when>
                        <c:otherwise>—</c:otherwise>
                    </c:choose>
                </td>
                <td>
                    <c:choose>
                        <c:when test="${not empty s.classe}">${s.classe.nomClasse}</c:when>
                        <c:otherwise>—</c:otherwise>
                    </c:choose>
                </td>
                <td>${s.appelFait ? 'Oui' : 'Non'}</td>
                <td>
                    <form method="post" action="${pageContext.request.contextPath}/seances">
                        <input type="hidden" name="action" value="delete"/>
                        <input type="hidden" name="id" value="${s.idSeance}"/>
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

## `src/main/webapp/WEB-INF/web.xml`
<a id="srcmainwebappweb-infwebxml"></a>

```xml
<?xml version="1.0" encoding="UTF-8"?>

<web-app version="3.1" xmlns="http://xmlns.jcp.org/xml/ns/javaee"
         xmlns:xsi="http://www.w3.org/2001/XMLSchema-instance"
         xsi:schemaLocation="http://xmlns.jcp.org/xml/ns/javaee http://xmlns.jcp.org/xml/ns/javaee/web-app_3_1.xsd">

    <display-name>m2-ipm-projet-dai</display-name>

    <servlet>
        <servlet-name>Home</servlet-name>
        <servlet-class>miage.controler.HomeController</servlet-class>
    </servlet>
    <servlet-mapping>
        <servlet-name>Home</servlet-name>
        <url-pattern>/home</url-pattern>
    </servlet-mapping>

    <servlet>
        <servlet-name>create-message</servlet-name>
        <servlet-class>miage.controler.CreateMessageController</servlet-class>
    </servlet>
    <servlet-mapping>
        <servlet-name>create-message</servlet-name>
        <url-pattern>/create-message</url-pattern>
    </servlet-mapping>
    
    <servlet>
        <servlet-name>UserRegistration</servlet-name>
        <servlet-class>miage.controler.UserRegistrationController</servlet-class>
    </servlet>
    <servlet-mapping>
        <servlet-name>UserRegistration</servlet-name>
        <url-pattern>/registration</url-pattern>
    </servlet-mapping>
    
    <servlet>
        <servlet-name>UserConnection</servlet-name>
        <servlet-class>miage.controler.UserConnectionController</servlet-class>
    </servlet>
    <servlet-mapping>
        <servlet-name>UserConnection</servlet-name>
        <url-pattern>/connection</url-pattern>
    </servlet-mapping>


    <servlet>
        <servlet-name>test</servlet-name>
        <servlet-class>miage.controler.TestController</servlet-class>
    </servlet>
    <servlet-mapping>
        <servlet-name>test</servlet-name>
        <url-pattern>/test</url-pattern>
    </servlet-mapping>
    
    

    <servlet>
        <servlet-name>classes</servlet-name>
        <servlet-class>miage.controler.ClasseController</servlet-class>
    </servlet>
    <servlet-mapping>
        <servlet-name>classes</servlet-name>
        <url-pattern>/classes</url-pattern>
    </servlet-mapping>

    <servlet>
        <servlet-name>seances</servlet-name>
        <servlet-class>miage.controler.SeanceController</servlet-class>
    </servlet>
    <servlet-mapping>
        <servlet-name>seances</servlet-name>
        <url-pattern>/seances</url-pattern>
    </servlet-mapping>

    <servlet>
        <servlet-name>groupes</servlet-name>
        <servlet-class>miage.controler.GroupeController</servlet-class>
    </servlet>
    <servlet-mapping>
        <servlet-name>groupes</servlet-name>
        <url-pattern>/groupes</url-pattern>
    </servlet-mapping>

    <servlet>
        <servlet-name>classe-eleves</servlet-name>
        <servlet-class>miage.controler.ClasseElevesController</servlet-class>
    </servlet>
    <servlet-mapping>
        <servlet-name>classe-eleves</servlet-name>
        <url-pattern>/classe-eleves</url-pattern>
    </servlet-mapping>

    <servlet>
        <servlet-name>groupe-eleves</servlet-name>
        <servlet-class>miage.controler.GroupeElevesController</servlet-class>
    </servlet>
    <servlet-mapping>
        <servlet-name>groupe-eleves</servlet-name>
        <url-pattern>/groupe-eleves</url-pattern>
    </servlet-mapping>

    <servlet>
        <servlet-name>classe</servlet-name>
        <servlet-class>miage.controler.ClasseDetailController</servlet-class>
    </servlet>
    <servlet-mapping>
        <servlet-name>classe</servlet-name>
        <url-pattern>/classe</url-pattern>
    </servlet-mapping>

</web-app>
```

---

