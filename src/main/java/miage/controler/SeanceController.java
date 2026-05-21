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
import miage.dao.UserDao;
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
    private final UserDao userDao = new UserDao();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
    	
        User user = (User) request.getSession().getAttribute("user");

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
        request.setAttribute("utilisateurs", userDao.list());
        request.setAttribute("cours", coursAffiches);
        
        request.getRequestDispatcher("/WEB-INF/jsp/seances.jsp").forward(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        User user = (User) request.getSession().getAttribute("user");
        
        // Only if ENSEIGNANT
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
                s.setEnseignant(userDao.getUser(Integer.parseInt(idEnseignant)));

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
}