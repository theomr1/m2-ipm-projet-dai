package miage.controler;

import java.io.IOException;
import java.util.HashMap;
import java.util.LinkedHashSet;
import java.util.List;
import java.util.Map;
import java.util.Set;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;
import miage.dao.PresenceDao;
import miage.dao.SeanceDao;
import miage.dao.UserDao;
import miage.metier.Classe;
import miage.metier.Presence;
import miage.metier.Seance;
import miage.metier.StatutPresence;
import miage.metier.User;

@WebServlet(name = "Appel", urlPatterns = "/appel")
public class AppelController extends HttpServlet {

    private final SeanceDao seanceDao = new SeanceDao();
    private final PresenceDao presenceDao = new PresenceDao();
    private final UserDao userDao = new UserDao();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        HttpSession httpSession = request.getSession(false);
        if (httpSession == null || httpSession.getAttribute("user") == null) {
            response.sendRedirect(request.getContextPath() + "/connection");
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

        Set<User> etudiants = new LinkedHashSet<>();
        for (Classe c : seance.getClasses()) {
            etudiants.addAll(c.getEleves());
        }

        List<Presence> existantes = presenceDao.listBySeance(seance);
        Map<Integer, Presence> presenceMap = new HashMap<>();
        for (Presence p : existantes) {
            presenceMap.put(p.getEtudiant().getId(), p);
        }

        request.setAttribute("seance", seance);
        request.setAttribute("etudiants", etudiants);
        request.setAttribute("presenceMap", presenceMap);
        request.getRequestDispatcher("/WEB-INF/jsp/appel.jsp").forward(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        HttpSession httpSession = request.getSession(false);
        if (httpSession == null || httpSession.getAttribute("user") == null) {
            response.sendRedirect(request.getContextPath() + "/connection");
            return;
        }

        int idSeance = Integer.parseInt(request.getParameter("idSeance"));
        Seance seance = seanceDao.read(idSeance);
        if (seance == null) {
            response.sendRedirect(request.getContextPath() + "/seances");
            return;
        }

        List<Presence> existantes = presenceDao.listBySeance(seance);
        Map<Integer, Presence> presenceMap = new HashMap<>();
        for (Presence p : existantes) {
            presenceMap.put(p.getEtudiant().getId(), p);
        }

        String[] idEtudiants = request.getParameterValues("idEtudiant");
        if (idEtudiants != null) {
            for (String idStr : idEtudiants) {
                int idEtudiant = Integer.parseInt(idStr);
                String statutStr = request.getParameter("statut_" + idEtudiant);
                String annotation = request.getParameter("annotation_" + idEtudiant);
                if (statutStr == null) continue;

                StatutPresence statut = StatutPresence.valueOf(statutStr);
                String annotationVal = (annotation != null && !annotation.trim().isEmpty()) ? annotation.trim() : null;

                if (presenceMap.containsKey(idEtudiant)) {
                    Presence p = presenceMap.get(idEtudiant);
                    p.setStatut(statut);
                    p.setAnnotation(annotationVal);
                    presenceDao.update(p);
                } else {
                    User etudiant = userDao.read(idEtudiant);
                    presenceDao.create(new Presence(etudiant, seance, statut, annotationVal, null));
                }
            }
        }

        seanceDao.setAppelFait(idSeance, true);

        response.sendRedirect(request.getContextPath() + "/seances");
    }
}
