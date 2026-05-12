package miage.dao;

import java.text.ParseException;
import java.text.SimpleDateFormat;
import java.util.List;
import java.util.Set;
import miage.metier.Administratif;
import miage.metier.Demande;
import miage.metier.Employe;
import miage.metier.Service;
import miage.metier.Technicien;
import miage.metier.Valider;
import org.hibernate.Session;
import org.hibernate.Transaction;
import org.hibernate.query.Query;


/**
 * Hibernate.
 */
public class TestHibernate
{
	/**
	 * Constante.
	 */

	/*----- Format de date -----*/
	private static final SimpleDateFormat DF = new SimpleDateFormat("dd-MM-yyyy");


	/**
	 * Création, enregistrement et lecture d'objets.
	 */

	/*----- Création et enregistrement d'employés -----*/
	public static void createEmployes ()
		{
		/*----- Ouverture de la session -----*/
		try (Session session = HibernateUtil.getSessionFactory().getCurrentSession())
			{
			/*----- Ouverture d'une transaction -----*/
			Transaction t = session.beginTransaction();

			Employe e1 = new Employe("Berro", "Alain");
			Employe e2 = new Employe("Ravat", "Franck");
			Employe e3 = new Employe("Perrussel", "Laurent");

			session.save(e1);
			session.save(e2);
			session.save(e3);

			session.save(new Employe("Cussat-Blanc", "Sylvain"));
			t.commit();
			session.close();
			}
		}

	/*----- Lecture d'un employé -----*/
	public static Employe loadEmploye (int id)
		{
		System.out.println("----- before current sess -----");

		 HibernateUtil.getSessionFactory().getCurrentSession();
		 System.out.println("----- after current sess -----");

		/*----- Ouverture de la session -----*/
		try (Session session = HibernateUtil.getSessionFactory().getCurrentSession())
			{
			/*----- Ouverture d'une transaction -----*/
			session.beginTransaction();

			/*
			 * session.get() retourne directement l'objet (pas de proxy).
			 * session.load() retourne un proxy — peut causer ClassCastException en Tomcat embarqué.
			 */
			Employe e = session.get(Employe.class, id);
			System.out.println("----- Employé -----");
			System.out.println(e.getPrenomE() + " " + e.getNomE());
			session.close();
			return e;
			}
		}

	/*----- Création et enregistrement de demandes -----*/
	public static void createDemandes () throws ParseException
		{
		/*----- Ouverture de la session -----*/
		try (Session session = HibernateUtil.getSessionFactory().getCurrentSession())
			{
			/*----- Ouverture d'une transaction -----*/
			Transaction t = session.beginTransaction();

			Employe e1 = session.load(Employe.class, 1);
			Demande d1 = new Demande(e1, DF.parse("02-02-2021"), 5, DF.parse("12-02-2021"));

			Employe e2 = session.load(Employe.class, 2);
			Demande d2 = new Demande(e2, DF.parse("01-01-2021"), 5, DF.parse("11-01-2021"));
			Demande d3 = new Demande(e2, DF.parse("18-01-2021"), 7, DF.parse("28-01-2021"));

			session.save(d1);
			session.save(d2);
			session.save(d3);
			t.commit();
			session.close();
			}
		}


	/**
	 * Relation bidirectionnelle entre les classes Demande et Employe
	 * pour traduire l'association Effectuer.
	 */

	/*----- Lecture d'une demande et du nom de l'employé l'ayant faite -----*/
	public static Demande loadDemande (int id)
		{
		/*----- Ouverture de la session -----*/
		try (Session session = HibernateUtil.getSessionFactory().getCurrentSession())
			{
			/*----- Ouverture d'une transaction -----*/
			session.beginTransaction();

			/*
			 * Modifier le fetch à FetchType.LAZY de la proprété "employe"
			 * de "Demande" et observez la différence lors de l'appel des requêtes.
			 */
			Demande d = session.get(Demande.class, id);
			System.out.println("Demande " + d.getCodeD());
			System.out.println("faite par " + d.getEmploye().getNomE());
			session.close();
			return d;
			}
		}

	/*----- Lecture du nombre de demandes d'un employé -----*/
	public static void countDdesEmploye (int id)
		{
		/*----- Ouverture de la session -----*/
		try (Session session = HibernateUtil.getSessionFactory().getCurrentSession())
			{
			/*----- Ouverture d'une transaction -----*/
			session.beginTransaction();

			Employe e = session.get(Employe.class, id);
			System.out.println("Nombre de demandes de " + e.getNomE() + " : " + e.getDemandes().size());
			session.close();
			}
		}

	/*----- Lecture des demandes d'un employé -----*/
	public static Set<Demande> loadDdesEmploye (int id)
		{
		/*----- Ouverture de la session -----*/
		try (Session session = HibernateUtil.getSessionFactory().getCurrentSession())
			{
			/*----- Ouverture d'une transaction -----*/
			session.beginTransaction();

			/*
			 * Modifier l'attribut fetch à FetchType.EAGER de la propriété "demandes"
			 * de "Employe" et observer la différence lors de l'appel des requêtes.
			 */
			Employe e = session.get(Employe.class, id);
			Set<Demande> l_dde = e.getDemandes();

			System.out.println("Demande de " + e.getPrenomE() + " " + e.getNomE());
			for (Demande d : l_dde)
				System.out.println(d);
			session.close();
			return l_dde;
			}
		}

	/*----- Ajout d'une demande d'un employé -----*/
	public static void addDdeEmploye (int id_emp, String jour_dde, int nb, String jour_deb) throws ParseException
		{
		/*----- Ouverture de la session -----*/
		try (Session session = HibernateUtil.getSessionFactory().getCurrentSession())
			{
			/*----- Ouverture d'une transaction -----*/
			Transaction t = session.beginTransaction();

			/*
			 * Avec l'attribut cascade = CascadeType.ALL de la propriété
			 * "demandes" de "Employe", les opérations sur la liste des demandes
			 * sont répercutées dans la BD.
			 */
			Employe e = session.get(Employe.class, id_emp);
			Demande d = new Demande(e,DF.parse(jour_dde), nb, DF.parse(jour_deb));
			e.addDemande(d);
			t.commit();
			session.close();
			}
		}


	/**
	 * Relation bidirectionnelle entre les classes Service et Employe
	 * pour traduire l'association Travailler.
	 */

	/*----- Enregistrement des services et des employés qui y travaillent -----*/
	public static void createServicesEtEmployes ()
		{
		/*----- Ouverture de la session -----*/
		try (Session session = HibernateUtil.getSessionFactory().getCurrentSession())
			{
			/*----- Ouverture d'une transaction -----*/
			Transaction t = session.beginTransaction();

			Service s1 = new Service ("Informatique");
			Service s2 = new Service ("Production");
			Service s3 = new Service ("Juridique");

			session.save(s1);
			session.save(s2);
			session.save(s3);

			Employe e1 =  session.get(Employe.class, 1);
			Employe e2 =  session.get(Employe.class, 2);

			s1.ajouteEmploye(e1);
			s2.ajouteEmploye(e1);
			s1.ajouteEmploye(e2);
			t.commit();
			session.close();
			}
		}

	/*----- Ajout d'un employé dans un service -----*/
	public static void addEmpService (int id_serv, int id_emp)
		{
		/*----- Ouverture de la session -----*/
		try (Session session = HibernateUtil.getSessionFactory().getCurrentSession())
			{
			/*----- Ouverture d'une transaction -----*/
			Transaction t = session.beginTransaction();

			Employe e = session.get(Employe.class, id_emp);
			Service s = session.get(Service.class, id_serv);
			s.ajouteEmploye(e);
			t.commit();
			session.close();
			}
		}

	/*----- Liste des services d'un employé -----*/
	public static Set<Service> loadServsEmploye (int id)
		{
		/*----- Ouverture de la session -----*/
		try (Session session = HibernateUtil.getSessionFactory().getCurrentSession())
			{
			/*----- Ouverture d'une transaction -----*/
			session.beginTransaction();

			Employe e = session.get(Employe.class, id);

			System.out.println("Liste des services de " + e.getPrenomE() + " " + e.getNomE());
			Set<Service> l_srv = e.getServices();
			for (Service srv : l_srv)
				System.out.println(srv.getCodeS() + " " + srv.getLibelleS());

			session.close();
			return l_srv;
			}
		}


	/**
	 * Relation bidirectionnelle entre les classes Service et Valider, et
	 * Valider et Employer pour traduire la classe d'association Valider.
	 */

	/*----- Ajouter la décision d'un service concernant une demande -----*/
	public static void avisService (int id_serv, int id_dde, boolean decision, String date) throws ParseException
		{
		/*----- Ouverture de la session -----*/
		try (Session session = HibernateUtil.getSessionFactory().getCurrentSession())
			{
			/*----- Ouverture d'une transaction -----*/
			Transaction t = session.beginTransaction();

			Service s = session.get(Service.class, id_serv);
			Demande d = session.get(Demande.class, id_dde);
			s.decide(d, decision, DF.parse(date));
			t.commit();
			session.close();
			}
		}

	/*----- Demandes validées ? -----*/
	public static void demandesValides ()
		{
		/*----- Ouverture de la session -----*/
		try (Session session = HibernateUtil.getSessionFactory().getCurrentSession())
			{
			/*----- Ouverture d'une transaction -----*/
			session.beginTransaction();

			List<Demande> l_dde = session.createQuery("from Demande d").list();

			for (Demande dde : l_dde)
				System.out.println(dde.getCodeD() + " : " + dde.isValide());
			session.close();
			}
		}

	/*----- Suppression d'une validation -----*/
	public static void supprValidation (int id_serv, int id_dde)
		{
		/*----- Ouverture de la session -----*/
		try (Session session = HibernateUtil.getSessionFactory().getCurrentSession())
			{
			/*----- Ouverture d'une transaction -----*/
			Transaction t = session.beginTransaction();

			Service s = session.get(Service.class, id_serv);
			Demande d = session.get(Demande.class, id_dde);

			Valider val = s.supprDecision(d);
			session.remove(val);
			t.commit();
			session.close();
			}
		}

	/**
	 * HQL.
	 */

	public static void hql ()
		{
		/*----- Ouverture de la session -----*/
		try (Session session = HibernateUtil.getSessionFactory().getCurrentSession())
			{
			/*----- Ouverture d'une transaction -----*/
			session.beginTransaction();

			/**
			 * Liste des employés ayant fait plus de 2 demandes.
			 */

			/*----- Requête HQL, retour sous forme d'une liste de tableau d'objets  -----*/
			List liste1 = session.createQuery("select e.nomE, count(*) " +
											  "from Demande d, Employe e " +
											  "where d.employe.codeE = e.codeE " +
											  "group by e.codeE, e.nomE " +
											  "having count(*) >= 2").list();
			System.out.println("----- HQL 11a -----");
			TestHibernate.affichage(liste1);

			/*---- Requête SQL, retour sous forme d'une liste de tableau d'objets -----*/
			List liste2 = session.createSQLQuery("select e.NomE, count(*) " +
												 "from Demande d, Employe e " +
												 "where d.CodeEmp = e.CodeE " +
												 "group by e.CodeE, e.NomE " +
												 "having count(*) >= 2").list();
			System.out.println("----- HQL 11a (en SQL) -----");
			TestHibernate.affichage(liste2);

			/*----- Requête HQL, retour sous forme d'une liste d'objet qualifié -----*/
			List<NbrDde> liste3 = session.createQuery("select new miage.dao.NbrDde(e.nomE, count(*)) " +
													  "from Demande d, Employe e " +
													  "where d.employe.codeE = e.codeE " +
													  "group by e.codeE, e.nomE " +
													  "having count(*) >= 2").list();
			System.out.println("----- HQL 11b -----");
			liste3.forEach(System.out::println);

			/*----- Requête HQL avec passage de paramètre -----*/
			Query query = session.createQuery("select new miage.dao.NbrDde(e.nomE, count(*)) " +
											  "from Demande d, Employe e " +
											  "where d.employe.codeE = e.codeE " +
											  "group by e.codeE " +
											  "having count(*) >= :nb");

			System.out.println("----- HQL 11c -----");
			query.setParameter("nb", 1);
			query.list().forEach(System.out::println);

			/**
			 * Liste des employés.
			 */

			session.createQuery("from Employe").list().forEach(System.out::println);

			/**
			 * Demandes de plus de 6 jours.
			 */
			session.createQuery("from Demande d where d.nbJours >= :nb").setParameter("nb", 6).list().forEach(System.out::println);

			/**
			 * Nom et prénom des employés ayant un "er" dans leur nom.
			 */

			List<Employe> liste4 = session.createQuery("from Employe e where e.nomE like :pattern").setParameter("pattern", "%er%").list();
			liste4.forEach(x -> System.out.println(x.getNomE() + " " + x.getPrenomE()));

			session.close();
			}
		}

	/**
	 * Héritage.
	 */

	public static void heritage ()
		{
		/*----- Ouverture de la session -----*/
		try (Session session = HibernateUtil.getSessionFactory().getCurrentSession())
			{
			/*----- Ouverture d'une transaction -----*/
			Transaction t = session.beginTransaction();

			Employe e			= new Employe ("Martin", "Oscar");
			Administratif adm	= new Administratif ("Jean", "Basile", "Secrétaire", "B");
			Technicien tc		= new Technicien ("Pierre", "Jean", "Plombier", 2);

			session.save(e);
			session.save(adm);
			session.save(tc);
			t.commit ();
			session.close();
			}
		}

	/**
	 * Programme de test.
	 */
	public static void main(String[] args) throws ParseException
		{
		TestHibernate.createEmployes();
		TestHibernate.loadEmploye(1);
		TestHibernate.loadEmploye(2);
		TestHibernate.createDemandes();
		TestHibernate.loadDemande(2);
		TestHibernate.loadDemande(3);
		TestHibernate.countDdesEmploye(2);
		TestHibernate.loadDdesEmploye(2);
		TestHibernate.loadDdesEmploye(1);
		TestHibernate.addDdeEmploye(4, "13-02-2021", 9, "23-02-2021");
		TestHibernate.createServicesEtEmployes();
		TestHibernate.addEmpService(1, 4);
		TestHibernate.loadServsEmploye(1);
		TestHibernate.avisService(1, 1, true, "09-02-2021");
		TestHibernate.avisService(2, 1, true, "09-02-2021");
		TestHibernate.avisService(1, 2, false, "07-01-2021");
		TestHibernate.supprValidation(1, 2);
		TestHibernate.demandesValides();
		TestHibernate.hql();
		TestHibernate.heritage();

		/*----- Exit -----*/
		System.exit(0);
		}

	/**
	 * Affichage d'une liste de tableaux d'objets.
	 */
	private static void affichage (List l)
		{
		System.out.println("-----");
		l.forEach(e -> {
			for (Object obj : (Object[])e)
				System.out.print(obj + " ");
			System.out.println();
		});
		System.out.println("-----");
		}

} /*----- Fin de la classe TestHibernate -----*/
