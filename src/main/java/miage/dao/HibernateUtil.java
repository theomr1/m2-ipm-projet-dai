package miage.dao;

import org.hibernate.HibernateException;
import org.hibernate.SessionFactory;
import org.hibernate.boot.registry.StandardServiceRegistryBuilder;
import org.hibernate.cfg.Configuration;
import org.hibernate.cfg.Environment;
import org.hibernate.service.ServiceRegistry;

public class HibernateUtil {

    private static final SessionFactory SESSION_FACTORY;

    static {
        try {
            Configuration configuration = new Configuration();

            // Programmatic config — avoids JAXB parsing XML in embedded Tomcat
            configuration.setProperty(Environment.DIALECT, "org.hibernate.dialect.MySQL8Dialect");
            configuration.setProperty(Environment.DRIVER, "com.mysql.cj.jdbc.Driver");
            configuration.setProperty(Environment.URL,
                    "jdbc:mysql://localhost:3307/app?useSSL=false&serverTimezone=UTC&allowPublicKeyRetrieval=true");
            configuration.setProperty(Environment.USER, "app");
            configuration.setProperty(Environment.PASS, "mysqlpwd");
            configuration.setProperty(Environment.SHOW_SQL, "true");
            configuration.setProperty(Environment.CURRENT_SESSION_CONTEXT_CLASS, "thread");
            configuration.setProperty(Environment.HBM2DDL_AUTO, "create");
            configuration.setProperty("hibernate.query.factory_class",
                    "org.hibernate.hql.internal.classic.ClassicQueryTranslatorFactory");

            configuration.addAnnotatedClass(miage.metier.TestTable.class);

            ServiceRegistry serviceRegistry = new StandardServiceRegistryBuilder()
                    .applySettings(configuration.getProperties()).build();

            SESSION_FACTORY = configuration.buildSessionFactory(serviceRegistry);
            System.out.println("Hibernate SessionFactory created");
        } catch (HibernateException ex) {
            System.err.println("Initial SessionFactory creation failed.\n" + ex);
            throw new ExceptionInInitializerError(ex);
        }
    }

    public static SessionFactory getSessionFactory() { return SESSION_FACTORY; }
}
