# Ossature du projet — m2-ipm-projet-dai

## Vue d'ensemble

Ce projet est une application web Java de type **MVC** (Modèle - Vue - Contrôleur) construite avec :

| Couche | Technologie |
|---|---|
| Persistance (Modèle) | Hibernate 5.6 + MySQL 8.4 |
| Vue | JSP + JSTL |
| Contrôleur | Servlets Java (HttpServlet) |
| Build | Maven 3.9 |
| Serveur | Tomcat 7 (embarqué via plugin Maven) |
| Base de données (dev) | Docker Compose |

---

## Arborescence complète

```
m2-ipm-projet-dai/
│
├── documentation/              ← Docs du projet (ce dossier)
│
├── initdb/
│   └── 01-schema.sql           ← Script SQL exécuté au 1er démarrage du conteneur MySQL
│
├── src/
│   ├── main/
│   │   ├── java/com/ipm/dai/
│   │   │   ├── model/          ← Entités Hibernate (@Entity)
│   │   │   ├── dao/            ← Accès aux données (CRUD)
│   │   │   │   └── GenericDao.java
│   │   │   ├── servlet/        ← Contrôleurs HTTP (@WebServlet)
│   │   │   └── util/
│   │   │       └── HibernateUtil.java
│   │   │
│   │   ├── resources/
│   │   │   └── hibernate.cfg.xml   ← Configuration Hibernate (connexion BDD, entités)
│   │   │
│   │   └── webapp/
│   │       ├── index.jsp           ← Page d'accueil
│   │       ├── META-INF/
│   │       │   └── context.xml     ← Config Tomcat (désactive le scan inutile des JARs)
│   │       └── WEB-INF/
│   │           ├── web.xml         ← Descripteur de déploiement (filtre UTF-8, servlets)
│   │           └── views/          ← Pages JSP (non accessibles directement par URL)
│   │
│   └── test/
│       └── java/com/ipm/dai/
│           └── HibernateUtilTest.java  ← Test de connexion à la base de données
│
├── .vscode/
│   ├── extensions.json         ← Extensions VS Code recommandées à l'équipe
│   └── settings.json           ← Paramètres VS Code (Java, Maven, XML)
│
├── .editorconfig               ← Encodage et indentation uniformes (VS Code + Eclipse)
├── .gitignore                  ← Fichiers exclus du dépôt Git
├── compose.yml                 ← Services Docker (MySQL sur port 3307 + phpMyAdmin)
└── pom.xml                     ← Dépendances Maven et plugins de build
```

---

## Explication de chaque couche

### 1. Modèle — `model/`

Contient les classes Java annotées `@Entity` qui représentent les tables de la base de données.  
Hibernate les lit et génère automatiquement les tables SQL correspondantes.

**Exemple :**
```java
@Entity
@Table(name = "utilisateurs")
public class Utilisateur {
    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Long id;

    private String nom;
    private String email;
}
```
> Chaque nouvelle entité doit être déclarée dans `hibernate.cfg.xml` :  
> `<mapping class="com.ipm.dai.model.Utilisateur"/>`

---

### 2. DAO — `dao/`

Contient les classes qui communiquent avec la base de données via Hibernate.  
`GenericDao` fournit les opérations CRUD de base (save, update, delete, findById, findAll).  
On crée un DAO par entité en étendant `GenericDao` :

```java
public class UtilisateurDao extends GenericDao<Utilisateur, Long> {
    public UtilisateurDao() {
        super(Utilisateur.class);
    }
    // Méthodes spécifiques ici (ex: findByEmail)
}
```

---

### 3. Servlet — `servlet/`

Les Servlets jouent le rôle de **Contrôleur** : ils reçoivent les requêtes HTTP, appellent les DAOs, et transmettent les données aux JSP.

```java
@WebServlet("/utilisateurs")
public class UtilisateurServlet extends HttpServlet {

    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        List<Utilisateur> liste = new UtilisateurDao().findAll();
        req.setAttribute("utilisateurs", liste);
        req.getRequestDispatcher("/WEB-INF/views/utilisateurs.jsp").forward(req, resp);
    }
}
```

---

### 4. Vues — `webapp/WEB-INF/views/`

Les fichiers JSP affichent les données transmises par les Servlets.  
Ils sont placés dans `WEB-INF/views/` pour qu'ils ne soient **pas accessibles directement** par URL (sécurité).

```jsp
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<c:forEach var="u" items="${utilisateurs}">
    <p>${u.nom} — ${u.email}</p>
</c:forEach>
```

---

### 5. HibernateUtil — `util/HibernateUtil.java`

Point d'entrée unique vers Hibernate. Crée la `SessionFactory` **une seule fois** au démarrage de l'application.  
Tous les DAOs l'utilisent pour obtenir une session :

```java
Session session = HibernateUtil.getSessionFactory().openSession();
```

---

### 6. hibernate.cfg.xml

Fichier de configuration Hibernate. Contient :
- L'URL de connexion à la base de données MySQL
- Le dialecte SQL (`MySQL8Dialect`)
- Le mode DDL (`hbm2ddl.auto=update` → Hibernate crée/modifie les tables automatiquement)
- La liste des entités enregistrées (`<mapping class="..."/>`)

---

### 7. Docker Compose — `compose.yml`

Lance deux services pour le développement local :

| Service | Accès |
|---|---|
| MySQL 8.4 | `localhost:3307` |
| phpMyAdmin | http://localhost:81 |

```bash
docker compose up -d    # démarrer
docker compose down     # arrêter
```

---

### 8. pom.xml

Fichier Maven qui déclare toutes les dépendances et plugins :

| Dépendance | Rôle |
|---|---|
| `hibernate-core` | ORM — mapping objet/relationnel |
| `mysql-connector-j` | Driver JDBC pour MySQL |
| `javax.servlet-api` | API Servlet (fournie par Tomcat) |
| `javax.servlet.jsp-api` | API JSP (fournie par Tomcat) |
| `jstl` | Tags JSP (`<c:forEach>`, `<c:if>`, etc.) |
| `junit` | Tests unitaires |

---

## Flux d'une requête HTTP

```
Navigateur
    │
    ▼
Servlet  (@WebServlet → doGet / doPost)
    │  appelle
    ▼
DAO  (GenericDao ou DAO spécifique)
    │  utilise
    ▼
HibernateUtil → Session Hibernate → MySQL
    │
    ▼  résultat remonté via req.setAttribute()
Servlet
    │  forward vers
    ▼
JSP (WEB-INF/views/)
    │
    ▼
Navigateur (HTML généré)
```
