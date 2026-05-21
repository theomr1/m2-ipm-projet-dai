package miage.controler;

import java.io.IOException;
import java.time.LocalDateTime;
import java.time.format.DateTimeFormatter;
import java.util.List;
import java.util.Set;
import java.util.stream.Collectors;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

import org.hibernate.Session;

import miage.dao.ClasseDao;
import miage.dao.CoursDao;
import miage.dao.GroupeDao;
import miage.dao.HibernateUtil;
import miage.dao.SeanceDao;
import miage.metier.Classe;
import miage.metier.Cours;
import miage.metier.Groupe;
import miage.metier.Role;
import miage.metier.Seance;
import miage.metier.User;

@WebServlet(name = "Seance", urlPatterns = "/seances")
public class SeanceController extends HttpServlet {

    private static final DateTimeFormatter FMT = DateTimeFormatter.ofPattern("yyyy-MM-dd'T'HH:mm");

    private final SeanceDao seanceDao = new SeanceDao();
    private final ClasseDao classeDao = new ClasseDao();
    private final GroupeDao groupeDao = new GroupeDao();
    private final CoursDao coursDao = new CoursDao();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        User user = authenticated(request, response);
        if (user == null) return;

        // L'étudiant n'a pas accès à la liste globale des séances
        if (isEleve(user)) {
            response.sendRedirect(request.getContextPath() + "/home");
            return;
        }

        boolean readOnly = user.getRole() != Role.ADMIN && user.getRole() != Role.SCOLARITE;
        request.setAttribute("readOnly", readOnly);

        List<Seance> seancesAffichees;
        List<Cours> coursAffiches = coursDao.list();

        // Filtrage spécifique pour l'enseignant (ne voit que ses propres séances et cours)
        if (user.getRole() == Role.ENSEIGNANT) {
            seancesAffichees = seanceDao.list().stream()
                .filter(s -> s.getEnseignant() != null && s.getEnseignant().getId() == user.getId())
                .collect(Collectors.toList());
            
            // Isoler les IDs des cours liés à ses séances pour filtrer le menu déroulant des cours
            Set<Integer> mesCoursIds = seancesAffichees.stream()
                .filter(s -> s.getCours() != null)
                .map(s -> s.getCours().getIdCours())
                .collect(Collectors.toSet());
                
            coursAffiches = coursAffiches.stream()
                .filter(c -> mesCoursIds.contains(c.getIdCours()))
                .collect(Collectors.toList());
        } else {
            seancesAffichees = seanceDao.list();
        }

        request.setAttribute("seances", seancesAffichees);
        request.setAttribute("classes", classeDao.list());
        request.setAttribute("groupes", groupeDao.list());
        request.setAttribute("utilisateurs", listUsers());
        request.setAttribute("cours", coursAffiches);
        
        request.getRequestDispatcher("/WEB-INF/jsp/seances.jsp").forward(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        User user = authenticated(request, response);
        if (user == null) return;

        if (user.getRole() != Role.ADMIN && user.getRole() != Role.SCOLARITE) {
            response.sendRedirect(request.getContextPath() + "/seances");
            return;
        }

        String action = request.getParameter("action");

        if ("create".equals(action)) {
            Seance s = new Seance();
            s.setHeureDebut(parseDateTime(request.getParameter("heureDebut")));
            s.setHeureFin(parseDateTime(request.getParameter("heureFin")));

            String idEnseignant = request.getParameter("idEnseignant");
            if (idEnseignant != null && !idEnseignant.isEmpty())
                s.setEnseignant(getUser(Integer.parseInt(idEnseignant)));

            String idCours = request.getParameter("idCours");
            if (idCours != null && !idCours.isEmpty()) {
                Cours c = coursDao.read(Integer.parseInt(idCours));
                if (c != null) s.setCours(c);
            }
            
            if (s.getCours() == null) {
                response.sendRedirect(request.getContextPath() + "/seances");
                return;
            }

            String[] idClasses = request.getParameterValues("idClasses");
            if (idClasses != null) {
                for (String id : idClasses) {
                    if (!id.isEmpty()) {
                        Classe c = classeDao.read(Integer.parseInt(id));
                        if (c != null) s.getClasses().add(c);
                    }
                }
            }

            String[] idGroupes = request.getParameterValues("idGroupes");
            if (idGroupes != null) {
                for (String id : idGroupes) {
                    if (!id.isEmpty()) {
                        Groupe g = groupeDao.read(Integer.parseInt(id));
                        if (g != null) {
                            s.getGroupes().add(g);
                            if (g.getClasse() != null) s.getClasses().add(g.getClasse());
                        }
                    }
                }
            }
            seanceDao.create(s);

        } else if ("delete".equals(action)) {
            seanceDao.delete(Integer.parseInt(request.getParameter("id")));
        }

        response.sendRedirect(request.getContextPath() + "/seances");
    }

    private LocalDateTime parseDateTime(String v) {
        if (v == null || v.isEmpty()) return null;
        return LocalDateTime.parse(v.length() == 16 ? v : v.substring(0, 16), FMT);
    }

    private List<User> listUsers() {
        try (Session session = HibernateUtil.getSessionFactory().getCurrentSession()) {
            session.beginTransaction();
            List<User> r = session.createQuery("FROM User", User.class).list();
            session.getTransaction().commit();
            return r;
        }
    }

    private User getUser(int id) {
        try (Session session = HibernateUtil.getSessionFactory().getCurrentSession()) {
            session.beginTransaction();
            User u = session.get(User.class, id);
            session.getTransaction().commit();
            return u;
        }
    }

    private User authenticated(HttpServletRequest req, HttpServletResponse res) throws IOException {
        HttpSession s = req.getSession(false);
        if (s == null || s.getAttribute("user") == null) {
            res.sendRedirect(req.getContextPath() + "/connection");
            return null;
        }
        return (User) s.getAttribute("user");
    }

    private boolean isEleve(User u) {
        return u.getRole() == Role.ELEVEFI || u.getRole() == Role.ELEVEFA;
    }
}