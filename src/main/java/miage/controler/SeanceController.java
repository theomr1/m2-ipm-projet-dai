package miage.controler;

import java.io.IOException;
import java.time.LocalDateTime;
import java.time.format.DateTimeFormatter;
import java.util.List;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;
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
import org.hibernate.Session;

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

        if (isEleve(user)) {
            response.sendRedirect(request.getContextPath() + "/home");
            return;
        }

        boolean readOnly = user.getRole() == Role.SCOLARITE;
        request.setAttribute("readOnly", readOnly);
        request.setAttribute("seances", seanceDao.list());
        request.setAttribute("classes", classeDao.list());
        request.setAttribute("groupes", groupeDao.list());
        request.setAttribute("utilisateurs", listUsers());
        request.setAttribute("cours", coursDao.list());
        request.getRequestDispatcher("/WEB-INF/jsp/seances.jsp").forward(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        User user = authenticated(request, response);
        if (user == null) return;

        if (user.getRole() != Role.ADMIN && user.getRole() != Role.ENSEIGNANT) {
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