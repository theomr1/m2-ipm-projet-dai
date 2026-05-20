package miage.controler;

import java.io.ByteArrayOutputStream;
import java.io.IOException;
import java.io.InputStream;
import java.time.LocalDateTime;
import java.util.List;
import java.util.stream.Collectors;
import javax.servlet.ServletException;
import javax.servlet.annotation.MultipartConfig;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;
import javax.servlet.http.Part;
import miage.dao.JustificatifDao;
import miage.dao.PresenceDao;
import miage.dao.SeanceDao;
import miage.metier.Justificatif;
import miage.metier.Presence;
import miage.metier.Seance;
import miage.metier.StatutValidation;
import miage.metier.User;
import miage.service.EmailService;

@WebServlet(name = "Justificatif", urlPatterns = "/justificatif")
@MultipartConfig(maxFileSize = 5 * 1024 * 1024)
public class JustificatifController extends HttpServlet {

    private final PresenceDao     presenceDao     = new PresenceDao();
    private final JustificatifDao justificatifDao = new JustificatifDao();
    private final SeanceDao       seanceDao       = new SeanceDao();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        HttpSession session = request.getSession(false);
        if (session == null || session.getAttribute("user") == null) {
            response.sendRedirect(request.getContextPath() + "/connection");
            return;
        }
        User user = (User) session.getAttribute("user");

        List<Presence>    presences    = presenceDao.listByEtudiant(user);
        List<Justificatif> declarations = justificatifDao.listDeclarationsByEtudiant(user);

        // Story 26 : séances à venir pour la demande ciblée
        LocalDateTime now = LocalDateTime.now();
        List<Seance> seancesAVenir = seanceDao.listForEtudiant(user).stream()
            .filter(s -> s.getHeureDebut() != null && s.getHeureDebut().isAfter(now))
            .collect(Collectors.toList());

        request.setAttribute("presences",    presences);
        request.setAttribute("declarations", declarations);
        request.setAttribute("seancesAVenir", seancesAVenir);
        request.getRequestDispatcher("/WEB-INF/jsp/justificatif.jsp").forward(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        HttpSession httpSession = request.getSession(false);
        if (httpSession == null || httpSession.getAttribute("user") == null) {
            response.sendRedirect(request.getContextPath() + "/connection");
            return;
        }
        User user = (User) httpSession.getAttribute("user");
        String action = request.getParameter("action");

        if ("demande".equals(action)) {
            // Date-range declaration (Story 27)
            handleDemandePeriode(request, user);

        } else if ("demande_seance".equals(action)) {
            // Specific-seance declaration (Story 26)
            handleDemandeSeance(request, user);

        } else {
            // Upload justificatif for an existing absence
            handleUploadJustificatif(request, user);
        }

        response.sendRedirect(request.getContextPath() + "/justificatif");
    }

    // ── Story 27 : demande sur une plage de dates ─────────────────────────────

    private void handleDemandePeriode(HttpServletRequest request, User user) throws IOException, ServletException {
        String dateDebutStr = request.getParameter("dateDebut");
        String dateFinStr   = request.getParameter("dateFin");
        String motif        = request.getParameter("motif");
        if (dateDebutStr == null || dateDebutStr.isEmpty() || dateFinStr == null || dateFinStr.isEmpty()) return;

        LocalDateTime dateDebut = LocalDateTime.parse(dateDebutStr);
        LocalDateTime dateFin   = LocalDateTime.parse(dateFinStr);

        byte[] bytes = null; String nomFichier = null;
        Part filePart = request.getPart("fichierPdf");
        if (filePart != null && filePart.getSize() > 0) {
            bytes = readBytes(filePart.getInputStream());
            nomFichier = filePart.getSubmittedFileName();
            if (nomFichier == null || nomFichier.isEmpty()) nomFichier = "justificatif.pdf";
        }
        Justificatif j = new Justificatif(user, dateDebut, dateFin,
            (motif != null && !motif.trim().isEmpty()) ? motif.trim() : null, bytes, nomFichier);
        justificatifDao.create(j);
    }

    // ── Story 26 : demande pour une séance précise ────────────────────────────

    private void handleDemandeSeance(HttpServletRequest request, User user) throws IOException, ServletException {
        String idSeanceStr = request.getParameter("idSeance");
        String motif       = request.getParameter("motif");
        if (idSeanceStr == null || idSeanceStr.isEmpty()) return;

        Seance seance = seanceDao.read(Integer.parseInt(idSeanceStr));
        if (seance == null || seance.getHeureDebut() == null) return;

        byte[] bytes = null; String nomFichier = null;
        Part filePart = request.getPart("fichierPdf");
        if (filePart != null && filePart.getSize() > 0) {
            bytes = readBytes(filePart.getInputStream());
            nomFichier = filePart.getSubmittedFileName();
            if (nomFichier == null || nomFichier.isEmpty()) nomFichier = "justificatif.pdf";
        }

        LocalDateTime fin = seance.getHeureFin() != null
                ? seance.getHeureFin() : seance.getHeureDebut().plusHours(2);
        String motifTrimmed = (motif != null && !motif.trim().isEmpty()) ? motif.trim() : null;

        Justificatif j = new Justificatif(user, seance.getHeureDebut(), fin, motifTrimmed, bytes, nomFichier);
        justificatifDao.create(j);

        // Story 26 : notifier l'enseignant de la séance
        if (seance.getEnseignant() != null && seance.getEnseignant().getMail() != null) {
            try {
                new EmailService().sendDemandeNotifMail(
                    seance.getEnseignant().getMail(),
                    seance.getEnseignant().getPrenom(),
                    user.getPrenom(), user.getNom(),
                    (seance.getCours() == null ? "" : seance.getCours().getNomCours()),
                    seance.getHeureDebut().toString(),
                    motifTrimmed != null ? motifTrimmed : "Aucun motif fourni"
                );
            } catch (Exception ignored) {}
        }
    }

    // ── Upload PDF pour une absence existante ─────────────────────────────────

    private void handleUploadJustificatif(HttpServletRequest request, User user) throws IOException, ServletException {
        String idPresenceStr = request.getParameter("idPresence");
        if (idPresenceStr == null) return;

        int idPresence = Integer.parseInt(idPresenceStr);
        Presence presence = presenceDao.read(idPresence);
        if (presence == null || presence.getEtudiant().getId() != user.getId()) return;

        Part filePart = request.getPart("fichierPdf");
        if (filePart == null || filePart.getSize() == 0) return;

        if (presence.getJustificatif() != null
                && presence.getJustificatif().getValidation() != StatutValidation.REFUSE) return;

        byte[] bytes = readBytes(filePart.getInputStream());
        String nomFichier = filePart.getSubmittedFileName();
        if (nomFichier == null || nomFichier.isEmpty()) nomFichier = "justificatif.pdf";

        if (presence.getJustificatif() != null) {
            int oldId = presence.getJustificatif().getIdJustificatif();
            presence.setJustificatif(null);
            presenceDao.update(presence);
            justificatifDao.delete(oldId);
        }

        Justificatif j = new Justificatif(nomFichier, bytes, LocalDateTime.now(), user);
        justificatifDao.create(j);
        presence.setJustificatif(j);
        presenceDao.update(presence);
    }

    private byte[] readBytes(InputStream is) throws IOException {
        ByteArrayOutputStream baos = new ByteArrayOutputStream();
        byte[] buf = new byte[8192]; int len;
        while ((len = is.read(buf)) != -1) baos.write(buf, 0, len);
        return baos.toByteArray();
    }
}
