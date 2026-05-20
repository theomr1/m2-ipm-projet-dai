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