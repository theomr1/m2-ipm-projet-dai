package miage.controler;

import java.io.IOException;
import java.time.LocalDateTime;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.HashSet;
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

import miage.dao.JustificatifDao;
import miage.dao.PresenceDao;
import miage.dao.SeanceDao;
import miage.metier.Classe;
import miage.metier.Justificatif;
import miage.metier.Presence;
import miage.metier.PresenceHistory;
import miage.metier.Role;
import miage.metier.Seance;
import miage.metier.StatutValidation;
import miage.metier.User;
import miage.utils.PresenceHistoryBuilder;

@WebServlet(name = "AppelPrint", urlPatterns = "/appel/print")
public class AppelPrintController extends HttpServlet {

    private final SeanceDao       seanceDao       = new SeanceDao();
    private final PresenceDao     presenceDao     = new PresenceDao();
    private final JustificatifDao justificatifDao = new JustificatifDao();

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

        // Étudiants inscrits dans les classes de la séance
        Set<User> etudiants = new LinkedHashSet<>();
        for (Classe c : seance.getClasses()) {
            etudiants.addAll(c.getEleves());
        }

        // Présences déjà enregistrées
        List<Presence> presences = presenceDao.listBySeance(seance);
        Map<Integer, Presence> presenceMap = new HashMap<>();
        for (Presence p : presences) {
            presenceMap.put(p.getEtudiant().getId(), p);
        }

        Map<Integer, PresenceHistory> historyMap = PresenceHistoryBuilder.buildHistoryMap(
            presenceDao.listByCoursBeforeSeance(seance));

        // Étudiants ponctuels (ajoutés manuellement)
        Set<Integer> enrolledIds = new HashSet<>();
        for (User u : etudiants) enrolledIds.add(u.getId());
        List<User> ponctuels = new ArrayList<>();
        for (Presence p : presences) {
            if (!enrolledIds.contains(p.getEtudiant().getId())) {
                ponctuels.add(p.getEtudiant());
            }
        }

        // Construction de la map des déclarations validées (ABJ)
        Map<Integer, Justificatif> declarationMap = buildDeclarationMap(etudiants, seance);

        request.setAttribute("seance",         seance);
        request.setAttribute("etudiants",      etudiants);
        request.setAttribute("presenceMap",    presenceMap);
        request.setAttribute("ponctuels",      ponctuels);
        request.setAttribute("historyMap", historyMap);
        request.setAttribute("declarationMap", declarationMap);
        request.getRequestDispatcher("/WEB-INF/jsp/appel-print.jsp").forward(request, response);
    }

    private Map<Integer, Justificatif> buildDeclarationMap(Set<User> etudiants, Seance seance) {
        Map<Integer, Justificatif> map = new HashMap<>();
        List<Justificatif> allDeclarations = justificatifDao.listAllDeclarations();
        for (Justificatif j : allDeclarations) {
            if (j.getValidation() != StatutValidation.VALIDE) continue;
            int etudiantId = j.getEtudiant().getId();
            if (map.containsKey(etudiantId)) continue;
            for (User e : etudiants) {
                if (e.getId() == etudiantId && overlapsSeance(j, seance)) {
                    map.put(etudiantId, j);
                    break;
                }
            }
        }
        return map;
    }

    private boolean overlapsSeance(Justificatif j, Seance seance) {
        if (j.getDateDebut() == null || j.getDateFin() == null) return false;
        if (seance.getHeureDebut() == null) return false;
        LocalDateTime seanceFin = seance.getHeureFin() != null ? seance.getHeureFin() : seance.getHeureDebut();
        return !j.getDateDebut().isAfter(seanceFin) && !j.getDateFin().isBefore(seance.getHeureDebut());
    }
}