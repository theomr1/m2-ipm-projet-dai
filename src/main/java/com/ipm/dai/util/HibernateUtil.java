package com.ipm.dai.util;

import org.hibernate.SessionFactory;
import org.hibernate.cfg.Configuration;

/**
 * Bootstrap class that holds the single Hibernate SessionFactory for the app.
 * Obtain sessions via: HibernateUtil.getSessionFactory().openSession()
 */
public class HibernateUtil {

    private static final SessionFactory SESSION_FACTORY = buildSessionFactory();

    private static SessionFactory buildSessionFactory() {
        try {
            return new Configuration().configure().buildSessionFactory();
        } catch (Exception ex) {
            System.err.println("SessionFactory creation failed: " + ex.getMessage());
            throw new ExceptionInInitializerError(ex);
        }
    }

    public static SessionFactory getSessionFactory() {
        return SESSION_FACTORY;
    }

    public static void shutdown() {
        getSessionFactory().close();
    }
}
