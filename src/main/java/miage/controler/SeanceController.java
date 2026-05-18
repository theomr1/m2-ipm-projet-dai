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
import miage.dao.ClasseDao;
import miage.dao.GroupeDao;
import miage.dao.HibernateUtil;
import miage.dao.SeanceDao;
import miage.metier.Classe;
import miage.metier.Groupe;
import miage.metier.Seance;
import miage.metier.User;
import org.hibernate.Session;

@WebServlet(name = "Seance", urlPatterns = "/seances")
public class SeanceController extends HttpServlet {

    private static final DateTimeFormatter FMT = DateTimeFormatter.ofPattern("yyyy-MM-dd'T'HH:mm");

    private final SeanceDao seanceDao = new SeanceDao();
    private final ClasseDao classeDao = new ClasseDao();
    private final GroupeDao groupeDao = new GroupeDao();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        request.setAttribute("seances", seanceDao.list());
        request.setAttribute("classes", classeDao.list());
        request.setAttribute("groupes", groupeDao.list());
        request.setAttribute("utilisateurs", listUsers());
        request.getRequestDispatcher("/WEB-INF/jsp/seances.jsp").forward(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        String action = request.getParameter("action");

        if ("create".equals(action)) {
            Seance s = new Seance();
            s.setNomSeance(request.getParameter("nomSeance"));
            s.setHeureDebut(parseDateTime(request.getParameter("heureDebut")));
            s.setHeureFin(parseDateTime(request.getParameter("heureFin")));

            String idEnseignant = request.getParameter("idEnseignant");
            if (idEnseignant != null && !idEnseignant.isEmpty()) {
                s.setEnseignant(getUser(Integer.parseInt(idEnseignant)));
            }

            String[] idClasses = request.getParameterValues("idClasses");
            if (idClasses != null) {
                for (String idClasse : idClasses) {
                    if (!idClasse.isEmpty()) {
                        Classe c = classeDao.read(Integer.parseInt(idClasse));
                        if (c != null) s.getClasses().add(c);
                    }
                }
            }

            String[] idGroupes = request.getParameterValues("idGroupes");
            if (idGroupes != null) {
                for (String idGroupe : idGroupes) {
                    if (!idGroupe.isEmpty()) {
                        Groupe g = groupeDao.read(Integer.parseInt(idGroupe));
                        if (g != null) {
                            s.getGroupes().add(g);
                            // Auto-associate the group's parent class
                            if (g.getClasse() != null) s.getClasses().add(g.getClasse());
                        }
                    }
                }
            }

            seanceDao.create(s);

        } else if ("delete".equals(action)) {
            int id = Integer.parseInt(request.getParameter("id"));
            seanceDao.delete(id);
        }

        response.sendRedirect(request.getContextPath() + "/seances");
    }

    private LocalDateTime parseDateTime(String value) {
        if (value == null || value.isEmpty()) return null;
        String normalized = value.length() == 16 ? value : value.substring(0, 16);
        return LocalDateTime.parse(normalized, FMT);
    }

    private List<User> listUsers() {
        try (Session session = HibernateUtil.getSessionFactory().getCurrentSession()) {
            session.beginTransaction();
            List<User> result = session.createQuery("FROM User", User.class).list();
            session.getTransaction().commit();
            return result;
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
}
