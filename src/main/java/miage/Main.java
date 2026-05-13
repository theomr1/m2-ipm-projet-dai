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
