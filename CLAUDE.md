# CLAUDE.md

This file provides guidance to Claude Code (claude.ai/code) when working with code in this repository.

## Project Overview

Java web application (Maven WAR) using **Hibernate 5.6** ORM, **JSP/Servlets**, and **MySQL 8.4**.
Base package: `com.ipm.dai`. Java 8. Deployed on Tomcat 9. Database runs in Docker.

## Infrastructure

```bash
docker compose up -d        # start MySQL (port 3307) + phpMyAdmin (http://localhost:81)
docker compose down         # stop, keep data volume
docker compose down -v      # stop and delete DB data
```

- DB credentials: `app` / `mysqlpwd`, database `app`
- Root password: `mysqlpwdroot`
- SQL init scripts in `initdb/` are run by MySQL on first container start only

## Build & Run

```bash
mvn clean package                    # compile → target/projet-dai.war
mvn clean package -DskipTests
mvn tomcat7:run                      # start embedded Tomcat on http://localhost:8080
mvn test                             # all tests
mvn test -Dtest=HibernateUtilTest    # single test class
```

**Eclipse import:** File → Import → Existing Maven Projects → select repo root. Eclipse generates `.classpath`/`.project` automatically. Install the **m2e-wtp** connector when prompted.

**VS Code:** Open the repo folder — the Java Extension Pack detects the Maven project automatically. Use the Tomcat extension to deploy the WAR to a local Tomcat 9 server.

## Architecture

```
src/main/java/com/ipm/dai/
    model/       — Hibernate @Entity classes; register each in hibernate.cfg.xml
    dao/         — Data access; extend GenericDao<T, ID> for CRUD operations
    servlet/     — HttpServlet subclasses annotated with @WebServlet
    util/
        HibernateUtil.java   — holds the singleton SessionFactory

src/main/resources/
    hibernate.cfg.xml        — DB connection, dialect, hbm2ddl, entity mappings

src/main/webapp/
    index.jsp
    WEB-INF/
        web.xml              — servlet registration, encoding filter
        views/               — JSP view files (not directly URL-accessible)

initdb/
    01-schema.sql            — DDL run on first DB container start
```

## Key Conventions

- Each entity must be registered in `hibernate.cfg.xml` via `<mapping class="..."/>`.
- DAOs extend `GenericDao` and open a new `Session` per operation (not per request).
- Servlets dispatch to JSPs via `request.getRequestDispatcher("/WEB-INF/views/foo.jsp").forward(...)`.
- `hbm2ddl.auto=update` during development; switch to `validate` before production.
- JSTL is available — use `<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>`.
