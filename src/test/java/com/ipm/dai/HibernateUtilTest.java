package com.ipm.dai;

import com.ipm.dai.util.HibernateUtil;
import org.hibernate.SessionFactory;
import org.junit.Test;

import static org.junit.Assert.assertNotNull;

public class HibernateUtilTest {

    @Test
    public void sessionFactoryLoads() {
        SessionFactory sf = HibernateUtil.getSessionFactory();
        assertNotNull("SessionFactory should not be null", sf);
    }
}
