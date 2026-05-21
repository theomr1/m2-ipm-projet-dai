package miage.controler;

import java.io.IOException;
import java.time.LocalDate;
import java.time.LocalDateTime;
import java.time.LocalTime;
import java.time.format.DateTimeFormatter;
import java.util.Comparator;
import java.util.HashMap;
import java.util.LinkedHashSet;
import java.util.List;
import java.util.Map;
import java.util.Set;
import java.util.stream.Collectors;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

import miage.dao.JustificatifDao;
import miage.dao.PresenceDao;
import miage.dao.SeanceDao;
import miage.dao.UserDao;
import miage.metier.Classe;
import miage.metier.Justificatif;
import miage.metier.Presence;
import miage.metier.Role;
import miage.metier.PresenceHistory;
import miage.metier.Seance;
import miage.metier.StatutPresence;
import miage.metier.StatutValidation;
import miage.metier.User;
import miage.service.EmailService;
import miage.utils.PresenceHistoryBuilder;

@WebServlet(name = "Appel", urlPatterns = "/appel")
public class AppelController extends HttpServlet {

    private final SeanceDao seanceDao = new SeanceDao();
    private final PresenceDao presenceDao = new PresenceDao();
    private final UserDao userDao = new UserDao();
    private final JustificatifDao justificatifDao = new JustificatifDao();
    private final EmailService emailService = new EmailService();


    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        HttpSession httpSession = request.getSession(false);
        if (httpSession == null || httpSession.getAttribute("user") == null) {
            response.sendRedirect(request.getContextPath() + "/connection");
            return;
        }

        User caller = (User) httpSession.getAttribute("user");
        if (caller != null && (caller.getRole() == miage.metier.Role.ELEVEFI
                || caller.getRole() == miage.metier.Role.ELEVEFA)) {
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

        Set<User> etudiants = new LinkedHashSet<>();
        for (Classe c : seance.getClasses()) {
            etudiants.addAll(c.getEleves());
        }

        List<Presence> existantes = presenceDao.listBySeance(seance);
        Map<Integer, Presence> presenceMap = new HashMap<>();
        for (Presence p : existantes) {
            presenceMap.put(p.getEtudiant().getId(), p);
        }

        Map<Integer, PresenceHistory> historyMap = PresenceHistoryBuilder.buildHistoryMap(
                presenceDao.listByCoursBeforeSeance(seance));

        // Build a map of validated declarations covering this seance for each student
        Map<Integer, Justificatif> declarationMap = buildDeclarationMap(etudiants, seance);

        // Étudiants disponibles pour ajout ponctuel (hors classes de la séance, sans présence existante)
        List<User> tousEtudiants = userDao.list().stream()
            .filter(u -> u.getRole() == miage.metier.Role.ELEVEFI || u.getRole() == miage.metier.Role.ELEVEFA)
            .filter(u -> etudiants.stream().noneMatch(e -> e.getId() == u.getId()))
            .filter(u -> !presenceMap.containsKey(u.getId()))
            .sorted(Comparator.comparing(User::getNom).thenComparing(User::getPrenom))
            .collect(Collectors.toList());

        request.setAttribute("seance", seance);
        request.setAttribute("etudiants", etudiants);
        request.setAttribute("presenceMap", presenceMap);
        request.setAttribute("historyMap", historyMap);
        request.setAttribute("declarationMap", declarationMap);
        
        boolean isAlreadyDone = seance.isAppelFait();
        boolean readOnly = isAlreadyDone || "true".equals(request.getParameter("readOnly"));
        request.setAttribute("appelReadOnly", readOnly);
        if (readOnly) {
            request.getRequestDispatcher("/WEB-INF/jsp/appel-view.jsp").forward(request, response);
        } else {
            request.getRequestDispatcher("/WEB-INF/jsp/appel.jsp").forward(request, response);
        }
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

                // Find a validated declaration for this student covering this seance
                User etudiant = (presenceMap.containsKey(idEtudiant))
                        ? presenceMap.get(idEtudiant).getEtudiant()
                        : userDao.read(idEtudiant);

                Justificatif declaration = findDeclaration(etudiant, seance);

                if (presenceMap.containsKey(idEtudiant)) {
                    Presence p = presenceMap.get(idEtudiant);
                    p.setStatut(statut);
                    p.setAnnotation(annotationVal);
                    System.out.println("Before if");
                    // Auto-link declaration if student is absent and no justificatif yet
                    if (statut == StatutPresence.ABSENT && p.getJustificatif() == null && declaration != null) {
                        p.setJustificatif(declaration);
                    }
                    presenceDao.update(p);
                } else {
                    Justificatif justif = (statut == StatutPresence.ABSENT && declaration != null) ? declaration : null;
                    presenceDao.create(new Presence(etudiant, seance, statut, annotationVal, justif));
                }
               
                if (statut == StatutPresence.ABSENT) {	                
	                /* Send email to missing students */
	                String toEmail = etudiant.getMail();
	                String nomCours = seance.getCours().getNomCours();
	                LocalTime heureDeb = seance.getHeureDebut().toLocalTime();
	                LocalTime heureFin = seance.getHeureFin().toLocalTime();
	                LocalDate date = seance.getHeureDebut().toLocalDate();
	                
	                DateTimeFormatter dateFormatter = DateTimeFormatter.ofPattern("dd/MM/yyyy");
	                String dateFormatted = date.format(dateFormatter);
	                
	                DateTimeFormatter timeFormatter = DateTimeFormatter.ofPattern("HH:mm");
	                String heureDebFormatted = heureDeb.format(timeFormatter);
	                String heureFinFormatted = heureFin.format(timeFormatter);
	                
	                int idRole = Role.SCOLARITE.getId();
	                User scolarite = userDao.getByRole(idRole);
	                String fromEmail = scolarite.getMail();
	                emailService.sendDemandeStudentJustificatif(fromEmail, "Scolarite UT Capitole", toEmail, nomCours, 
	                		dateFormatted, heureDebFormatted, heureFinFormatted);
	           
                }
            }
        }

        seanceDao.setAppelFait(idSeance, true);
        response.sendRedirect(request.getContextPath() + "/seances");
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

    private Justificatif findDeclaration(User etudiant, Seance seance) {
        List<Justificatif> declarations = justificatifDao.listDeclarationsByEtudiant(etudiant);
        for (Justificatif j : declarations) {
            if (j.getValidation() == StatutValidation.VALIDE && overlapsSeance(j, seance)) {
                return j;
            }
        }
        return null;
    }

    private boolean overlapsSeance(Justificatif j, Seance seance) {
        if (j.getDateDebut() == null || j.getDateFin() == null) return false;
        if (seance.getHeureDebut() == null) return false;
        LocalDateTime seanceFin = seance.getHeureFin() != null ? seance.getHeureFin() : seance.getHeureDebut();
        return !j.getDateDebut().isAfter(seanceFin) && !j.getDateFin().isBefore(seance.getHeureDebut());
    }
}
