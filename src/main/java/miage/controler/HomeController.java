package miage.controler;

import java.io.IOException;
import java.time.LocalDateTime;
import java.util.Comparator;
import java.util.List;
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
import miage.metier.Justificatif;
import miage.metier.Presence;
import miage.metier.Seance;
import miage.metier.Role;
import miage.metier.Seance;
import miage.metier.StatutPresence;
import miage.metier.StatutValidation;
import miage.metier.User;

@WebServlet(name = "Home", urlPatterns = "/home")
public class HomeController extends HttpServlet {

    private final SeanceDao       seanceDao       = new SeanceDao();
    private final UserDao         userDao         = new UserDao();
    private final PresenceDao     presenceDao     = new PresenceDao();
    private final JustificatifDao justificatifDao = new JustificatifDao();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
    	HttpSession session = request.getSession(false);
        User user = (User) request.getSession().getAttribute("user");
       
        if (session == null || session.getAttribute("user") == null) {
        	request.getRequestDispatcher("/WEB-INF/jsp/index.jsp").forward(request, response);
        	return;
        }
        
        Role role = user.getRole();
        request.setAttribute("roleName", role != null ? role.getName() : "");
        
        if (role == null) {
        	User admin = userDao.getByRole(Role.ADMIN.getId());
        	
        	if (admin != null) {
	        	String mailAdmin = admin.getMail();
	        	
	        	request.setAttribute("adminEmail", mailAdmin);
        	} 
        }
        
        
        // Enseignant connecté pendant une séance en cours donc rediriger directement vers l'appel
        if (role == Role.ENSEIGNANT && !"true".equals(request.getParameter("noredirect"))) {
            try {
                LocalDateTime now = LocalDateTime.now();
                for (Seance s : seanceDao.list()) {
                    if (s.getEnseignant() != null && s.getEnseignant().getId() == user.getId()
                            && s.getHeureDebut() != null && s.getHeureFin() != null
                            && !now.isBefore(s.getHeureDebut()) && !now.isAfter(s.getHeureFin())) {
                        response.sendRedirect(request.getContextPath() + "/appel?idSeance=" + s.getIdSeance());
                        return;
                    }
                }
            } catch (Exception ignored) {}
        }

        try {
            if (role == Role.ADMIN) {
                loadAdminData(request, user);
            } else if (role == Role.SCOLARITE) {
                loadScolariteData(request);
            } else if (role == Role.ENSEIGNANT) {
                loadEnseignantData(request, user);
            } else if (role == Role.ELEVEFI || role == Role.ELEVEFA) {
                loadEleveData(request, user);
            }
        } catch (Exception e) {
            // DB may not be ready — render without data
        }

        request.getRequestDispatcher("/WEB-INF/jsp/index.jsp").forward(request, response);
    }

    // ── ADMIN ─────────────────────────────────────────────────────────────────

    private void loadAdminData(HttpServletRequest req, User user) {
        req.setAttribute("nbUsers",   userDao.list().size());
        req.setAttribute("nbSeances", seanceDao.list().size());

        List<Presence> pw = presenceDao.listWithJustificatif();
        long justifPending = pw.stream()
            .filter(p -> p.getJustificatif().getValidation() == StatutValidation.EN_COURS_DE_VALIDATION)
            .count();
        List<Justificatif> decls = justificatifDao.listAllDeclarations();
        long declPending = decls.stream()
            .filter(d -> d.getValidation() == StatutValidation.EN_COURS_DE_VALIDATION)
            .count();
        req.setAttribute("nbJustifEnAttente", justifPending + declPending);
        req.setAttribute("nbDeclEnAttente", declPending);
    }

    // ── SCOLARITE ──────────────────────────────────────────────────────────────

    private void loadScolariteData(HttpServletRequest req) {
        List<Presence> pw = presenceDao.listWithJustificatif();
        long justifPending = pw.stream()
            .filter(p -> p.getJustificatif().getValidation() == StatutValidation.EN_COURS_DE_VALIDATION)
            .count();
        List<Justificatif> decls = justificatifDao.listAllDeclarations();
        long declPending = decls.stream()
            .filter(d -> d.getValidation() == StatutValidation.EN_COURS_DE_VALIDATION)
            .count();
        req.setAttribute("nbJustifEnAttente", justifPending + declPending);
        req.setAttribute("nbDeclEnAttente", declPending);
    }

    // ── ENSEIGNANT ─────────────────────────────────────────────────────────────

    private void loadEnseignantData(HttpServletRequest req, User user) {
        LocalDateTime now = LocalDateTime.now();
        List<Seance> mes = seanceDao.list().stream()
            .filter(s -> s.getEnseignant() != null && s.getEnseignant().getId() == user.getId())
            .sorted(Comparator.comparing(s -> s.getHeureDebut() != null ? s.getHeureDebut() : LocalDateTime.MAX))
            .collect(Collectors.toList());

        req.setAttribute("seancesAVenir", mes.stream()
            .filter(s -> s.getHeureDebut() != null && s.getHeureDebut().isAfter(now))
            .collect(Collectors.toList()));

        req.setAttribute("appelAFaire", mes.stream()
            .filter(s -> s.getHeureDebut() != null && !s.getHeureDebut().isAfter(now) && !s.isAppelFait())
            .collect(Collectors.toList()));
    }

    // ── ÉLÈVE ──────────────────────────────────────────────────────────────────

    private void loadEleveData(HttpServletRequest req, User user) {
        List<Presence> presences = presenceDao.listByEtudiant(user);

        req.setAttribute("nbAbsent",   presences.stream().filter(p -> p.getStatut() == StatutPresence.ABSENT).count());
        req.setAttribute("nbEnRetard", presences.stream().filter(p -> p.getStatut() == StatutPresence.EN_RETARD).count());
        req.setAttribute("nbJustifEnAttente", presences.stream()
            .filter(p -> p.getJustificatif() != null
                      && p.getJustificatif().getValidation() == StatutValidation.EN_COURS_DE_VALIDATION).count());
        req.setAttribute("nbJustifValide", presences.stream()
            .filter(p -> p.getJustificatif() != null
                      && p.getJustificatif().getValidation() == StatutValidation.VALIDE).count());
        req.setAttribute("nbJustifRefuse", presences.stream()
            .filter(p -> p.getJustificatif() != null
                      && p.getJustificatif().getValidation() == StatutValidation.REFUSE).count());

        List<Justificatif> decls = justificatifDao.listDeclarationsByEtudiant(user);
        req.setAttribute("nbDeclEnAttente", decls.stream()
            .filter(d -> d.getValidation() == StatutValidation.EN_COURS_DE_VALIDATION).count());
        req.setAttribute("nbDeclTotal", (long) decls.size());
    }
}
