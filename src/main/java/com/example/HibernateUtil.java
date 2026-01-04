package com.example;

import org.hibernate.SessionFactory;
import org.hibernate.boot.Metadata;
import org.hibernate.boot.MetadataSources;
import org.hibernate.boot.registry.StandardServiceRegistry;
import org.hibernate.boot.registry.StandardServiceRegistryBuilder;

public class HibernateUtil {
	 private static SessionFactory sessionfactory;

	    static {
	        try {
	            StandardServiceRegistry ssr =
	                new StandardServiceRegistryBuilder()
	                    .configure("hibernate.cfg.xml")
	                    .build();

	            Metadata md = new MetadataSources(ssr)
	                    .getMetadataBuilder()
	                    .build();

	           sessionfactory = md.buildSessionFactory();

	        } catch (Exception e) {
	            e.printStackTrace();
	        }
	    }

	    public static SessionFactory getSessionFactory() {
	        return sessionfactory;
	    }
}
