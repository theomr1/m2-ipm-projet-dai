package com.ipm.dai;

import org.apache.catalina.Context;
import org.apache.catalina.startup.Tomcat;
import org.apache.catalina.webresources.DirResourceSet;
import org.apache.catalina.webresources.StandardRoot;

import java.io.File;

/**
 * Point d'entrée de l'application.
 * Lance un serveur Tomcat 9 embarqué sur le port 8080.
 *
 * Lancer depuis VS Code  : bouton Run ▶ sur cette classe
 * Lancer depuis Eclipse  : clic droit → Run As → Java Application
 * Lancer depuis terminal : mvn exec:java
 */
public class Main {

    private static final int PORT = 8080;

    public static void main(String[] args) throws Exception {

        Tomcat tomcat = new Tomcat();
        tomcat.setPort(PORT);
        tomcat.getConnector(); // obligatoire en Tomcat 9 pour créer le connecteur HTTP

        // Pointe vers le dossier webapp du projet
        String webappPath = new File("src/main/webapp").getAbsolutePath();
        Context ctx = tomcat.addWebapp("", webappPath);

        // Délègue au classloader parent pour que Tomcat trouve ses propres classes internes
        ctx.setParentClassLoader(Thread.currentThread().getContextClassLoader());

        // Ajoute les classes compilées au classpath de Tomcat (Servlets, etc.)
        File classes = new File("target/classes");
        StandardRoot resources = new StandardRoot(ctx);
        resources.addPreResources(
            new DirResourceSet(resources, "/WEB-INF/classes", classes.getAbsolutePath(), "/")
        );
        ctx.setResources(resources);

        System.out.println("===========================================");
        System.out.println("  Application démarrée : http://localhost:" + PORT);
        System.out.println("  Arrêt : Ctrl+C");
        System.out.println("===========================================");

        tomcat.start();
        tomcat.getServer().await();
    }
}
