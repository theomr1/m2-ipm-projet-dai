package miage.dao;

import java.util.List;

import org.hibernate.Session;
import org.hibernate.Transaction;

import miage.metier.Presence;
import miage.metier.Seance;
import miage.metier.StatutValidation;
import miage.metier.User;

public class PresenceDao {

    public void create(Presence obj) {
        try (Session session = HibernateUtil.getSessionFactory().getCurrentSession()) {
            Transaction t = session.beginTransaction();
            session.save(obj);
            t.commit();
        }
    }

    public Presence read(int id) {
        try (Session session = HibernateUtil.getSessionFactory().getCurrentSession()) {
            session.beginTransaction();
            Presence obj = session.get(Presence.class, id);
            session.getTransaction().commit();
            return obj;
        }
    }

    public void update(Presence obj) {
        try (Session session = HibernateUtil.getSessionFactory().getCurrentSession()) {
            Transaction t = session.beginTransaction();
            session.merge(obj);
            t.commit();
        }
    }

    public void delete(int id) {
        try (Session session = HibernateUtil.getSessionFactory().getCurrentSession()) {
            Transaction t = session.beginTransaction();
            Presence obj = session.get(Presence.class, id);
            if (obj != null) session.delete(obj);
            t.commit();
        }
    }

    public List<Presence> list() {
        try (Session session = HibernateUtil.getSessionFactory().getCurrentSession()) {
            session.beginTransaction();
            List<Presence> result = session.createQuery(
                "SELECT DISTINCT p FROM Presence p LEFT JOIN FETCH p.etudiant LEFT JOIN FETCH p.seance LEFT JOIN FETCH p.justificatif",
                Presence.class
            ).list();
            session.getTransaction().commit();
            return result;
        }
    }

    public List<Presence> listBySeance(Seance seance) {
        try (Session session = HibernateUtil.getSessionFactory().getCurrentSession()) {
            session.beginTransaction();
            List<Presence> result = session.createQuery(
                "SELECT DISTINCT p FROM Presence p LEFT JOIN FETCH p.etudiant LEFT JOIN FETCH p.justificatif WHERE p.seance = :seance",
                Presence.class
            ).setParameter("seance", seance).list();
            session.getTransaction().commit();
            return result;
        }
    }

    public List<Presence> listByEtudiant(User etudiant) {
        try (Session session = HibernateUtil.getSessionFactory().getCurrentSession()) {
            session.beginTransaction();
            List<Presence> result = session.createQuery(
                "SELECT DISTINCT p FROM Presence p LEFT JOIN FETCH p.seance LEFT JOIN FETCH p.justificatif WHERE p.etudiant = :etudiant",
                Presence.class
            ).setParameter("etudiant", etudiant).list();
            session.getTransaction().commit();
            return result;
        }
    }

    public List<Presence> listByRoleAndMonth(miage.metier.Role role, int year, int month) {
        try (Session session = HibernateUtil.getSessionFactory().getCurrentSession()) {
            session.beginTransaction();
            List<Presence> result = session.createQuery(
                "SELECT DISTINCT p FROM Presence p LEFT JOIN FETCH p.etudiant LEFT JOIN FETCH p.seance LEFT JOIN FETCH p.justificatif " +
                "WHERE p.etudiant.role = :role AND YEAR(p.seance.heureDebut) = :year AND MONTH(p.seance.heureDebut) = :month " +
                "ORDER BY p.etudiant.nom, p.etudiant.prenom, p.seance.heureDebut",
                Presence.class
            )
            .setParameter("role", role)
            .setParameter("year", year)
            .setParameter("month", month)
            .list();
            session.getTransaction().commit();
            return result;
        }
    }

    public List<Presence> listWithJustificatif() {
        try (Session session = HibernateUtil.getSessionFactory().getCurrentSession()) {
            session.beginTransaction();
            List<Presence> result = session.createQuery(
                "SELECT DISTINCT p FROM Presence p " +
                "JOIN FETCH p.justificatif j " +
                "LEFT JOIN FETCH p.etudiant " +
                "LEFT JOIN FETCH p.seance",
                Presence.class
            ).list();
            session.getTransaction().commit();
            result.sort((a, b) -> {
                if (a.getJustificatif().getDateDepot() == null) return 1;
                if (b.getJustificatif().getDateDepot() == null) return -1;
                return b.getJustificatif().getDateDepot().compareTo(a.getJustificatif().getDateDepot());
            });
            return result;
        }
    }

    public List<Presence> listWithJustificatifByStatut(StatutValidation statut) {
        List<Presence> all = listWithJustificatif();
        List<Presence> filtered = new java.util.ArrayList<>();
        for (Presence p : all) {
            if (p.getJustificatif() != null && p.getJustificatif().getValidation() == statut) {
                filtered.add(p);
            }
        }
        return filtered;
    }

    public Presence findBySeanceAndEtudiant(int idSeance, int idEtudiant) {
        try (Session session = HibernateUtil.getSessionFactory().getCurrentSession()) {
            session.beginTransaction();
            Presence result = session.createQuery(
          
                "FROM Presence p WHERE p.seance.idSeance = :idSeance AND p.etudiant.id = :idEtudiant", 
                Presence.class
            )
            .setParameter("idSeance", idSeance)
            .setParameter("idEtudiant", idEtudiant)
            .uniqueResult();
            session.getTransaction().commit();
            return result;
        }
    }

    public void deleteBySeanceAndEtudiant(int idSeance, int idEtudiant) {
        try (Session session = HibernateUtil.getSessionFactory().getCurrentSession()) {
            Transaction t = session.beginTransaction();
            

            Presence presenceASupprimer = session.createQuery(
                "FROM Presence p WHERE p.seance.idSeance = :idSeance AND p.etudiant.id = :idEtudiant", 
                Presence.class
            )
            .setParameter("idSeance", idSeance)
            .setParameter("idEtudiant", idEtudiant)
            .uniqueResult();
            
            if (presenceASupprimer != null) {
                session.delete(presenceASupprimer);
            }
            
            t.commit();
        }
    }
    
    public List<Presence> listByFilters(Integer etudiantId, String cours, java.time.LocalDate jour, java.time.YearMonth mois, miage.metier.StatutPresence statut) {
        try (Session session = HibernateUtil.getSessionFactory().getCurrentSession()) {
            session.beginTransaction();
            StringBuilder hql = new StringBuilder("SELECT DISTINCT p FROM Presence p LEFT JOIN FETCH p.etudiant LEFT JOIN FETCH p.seance LEFT JOIN FETCH p.justificatif WHERE 1=1");
            
            if (etudiantId != null) {
                hql.append(" AND p.etudiant.idUtilisateur = :etudiantId");
            }
            if (statut != null) {
                hql.append(" AND p.statut = :statut");
            }
            if (cours != null && !cours.trim().isEmpty()) {
                hql.append(" AND lower(p.seance.nomSeance) LIKE :cours");
            }
            hql.append(" ORDER BY p.seance.heureDebut DESC, p.etudiant.nom, p.etudiant.prenom");
            
            org.hibernate.query.Query<Presence> query = session.createQuery(hql.toString(), Presence.class);
            
            if (etudiantId != null) query.setParameter("etudiantId", etudiantId);
            if (statut != null) query.setParameter("statut", statut);
            if (cours != null && !cours.trim().isEmpty()) query.setParameter("cours", "%" + cours.trim().toLowerCase() + "%");
            
            List<Presence> result = query.list();
            session.getTransaction().commit();

            if (jour != null || mois != null) {
                result.removeIf(p -> {
                    if (p.getSeance() == null || p.getSeance().getHeureDebut() == null) return true;
                    java.time.LocalDateTime dt = p.getSeance().getHeureDebut();
                    boolean matchJour = (jour == null) || dt.toLocalDate().equals(jour);
                    boolean matchMois = (mois == null) || (dt.getYear() == mois.getYear() && dt.getMonth() == mois.getMonth());
                    
                    return !(matchJour && matchMois);
                });
            }
            return result;
        }
    }
}
