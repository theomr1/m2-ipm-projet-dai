package miage;

import org.apache.catalina.Context;
import org.apache.catalina.core.StandardContext;
import org.apache.catalina.startup.Tomcat;

import java.io.File;

/**
 * Point d'entrée — lance un Tomcat 9 embarqué sur le port 8080.
 * Run As → Java Application depuis Eclipse ou VS Code.
 */
public class Main {

    private static final int PORT = 8080;

    public static void main(String[] args) throws Exception {

        Tomcat tomcat = new Tomcat();
        tomcat.setPort(PORT);
        tomcat.getConnector();

        String webappPath = new File("src/main/webapp").getAbsolutePath();
        Context ctx = tomcat.addWebapp("", webappPath);

        // Le classloader parent (Maven exec) possède déjà target/classes.
        // Mode délégation = la webapp vérifie le parent en premier :
        // Hibernate et les Servlets partagent ainsi les MÊMES instances de classes,
        // ce qui évite les ClassCastException et PropertyAccessException.
        ctx.setParentClassLoader(Thread.currentThread().getContextClassLoader());
        ((StandardContext) ctx).setDelegate(true);

        System.out.println("===========================================");
        System.out.println("  Application : http://localhost:" + PORT + "/home");
        System.out.println("  Test DB     : http://localhost:" + PORT + "/create-message");
        System.out.println("  Arrêt       : bouton Stop dans Eclipse");
        System.out.println("===========================================");

        tomcat.start();
        tomcat.getServer().await();
    }
}
