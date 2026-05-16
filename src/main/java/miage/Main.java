package miage;

import org.apache.catalina.Context;
import org.apache.catalina.startup.Tomcat;

import java.io.File;
import org.apache.catalina.WebResourceRoot;
import org.apache.catalina.webresources.DirResourceSet;
import org.apache.catalina.webresources.StandardRoot;

import miage.dao.HibernateUtil;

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
