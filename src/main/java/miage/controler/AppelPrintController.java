package miage.controler;

import java.io.IOException;
import java.util.*;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import miage.dao.PresenceDao;
import miage.dao.SeanceDao;
import miage.metier.Classe;
import miage.metier.Presence;
import miage.metier.Role;
import miage.metier.Seance;
import miage.metier.User;

@WebServlet(name = "AppelPrint", urlPatterns = "/appel/print")
public class AppelPrintController extends HttpServlet {

    private final SeanceDao   seanceDao   = new SeanceDao();
    private final PresenceDao presenceDao = new PresenceDao();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession(false);
        if (session == null || session.getAttribute("user") == null) {
            response.sendRedirect(request.getContextPath() + "/connection");
            return;
        }
        User caller = (User) session.getAttribute("user");
        if (caller.getRole() == Role.ELEVEFI || caller.getRole() == Role.ELEVEFA) {
            response.sendRedirect(request.getContextPath() + "/home");
            return;
        }

        String idParam = request.getParameter("idSeance");
        if (idParam == null) {
            response.sendRedirect(request.getContextPath() + "/seances");
            return;
        }

        Seance seance = seanceDao.read(Integer.parseInt(idParam));
        if (seance == null) {
            response.sendRedirect(request.getContextPath() + "/seances");
            return;
        }

        // Students enrolled in the seance's classes (ordered)
        Set<User> etudiants = new LinkedHashSet<>();
        for (Classe c : seance.getClasses()) {
            etudiants.addAll(c.getEleves());
        }

        // Presence map
        List<Presence> presences = presenceDao.listBySeance(seance);
        Map<Integer, Presence> presenceMap = new HashMap<>();
        for (Presence p : presences) {
            presenceMap.put(p.getEtudiant().getId(), p);
        }

        // Ponctuel students: have a presence record but not enrolled in any class of this seance
        Set<Integer> enrolledIds = new HashSet<>();
        for (User u : etudiants) enrolledIds.add(u.getId());
        List<User> ponctuels = new ArrayList<>();
        for (Presence p : presences) {
            if (!enrolledIds.contains(p.getEtudiant().getId())) {
                ponctuels.add(p.getEtudiant());
            }
        }

        request.setAttribute("seance",      seance);
        request.setAttribute("etudiants",   etudiants);
        request.setAttribute("presenceMap", presenceMap);
        request.setAttribute("ponctuels",   ponctuels);
        request.getRequestDispatcher("/WEB-INF/jsp/appel-print.jsp").forward(request, response);
    }
}
