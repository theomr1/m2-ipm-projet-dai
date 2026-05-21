package miage.controler;

import java.io.ByteArrayOutputStream;
import java.io.IOException;
import java.io.InputStream;
import java.time.LocalDate;
import java.time.LocalDateTime;
import java.time.LocalTime;
import java.time.format.DateTimeFormatter;
import java.util.ArrayList;
import java.util.Comparator;
import java.util.LinkedHashMap;
import java.util.List;
import java.util.Locale;
import java.util.Map;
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
import miage.dao.UserDao;
import miage.metier.Justificatif;
import miage.metier.Presence;
import miage.metier.Role;
import miage.metier.Seance;
import miage.metier.StatutPresence;
import miage.metier.StatutValidation;
import miage.metier.User;
import miage.service.EmailService;

@WebServlet(name = "Justificatif", urlPatterns = "/justificatif")
@MultipartConfig(maxFileSize = 5 * 1024 * 1024)
public class JustificatifController extends HttpServlet {

    private final PresenceDao     presenceDao     = new PresenceDao();
    private final JustificatifDao justificatifDao = new JustificatifDao();
    private final SeanceDao       seanceDao       = new SeanceDao();
    private final EmailService emailService = new EmailService();
    private final UserDao userDao = new UserDao();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        HttpSession session = request.getSession(false);
        if (session == null || session.getAttribute("user") == null) {
            response.sendRedirect(request.getContextPath() + "/connection");
            return;
        }
        User user = (User) session.getAttribute("user");

        List<Presence> allPresencesUnfiltered = presenceDao.listByEtudiant(user).stream()
            .filter(p -> p.getStatut() == StatutPresence.ABSENT || p.getStatut() == StatutPresence.EN_RETARD)
            .sorted((p1, p2) -> {
                LocalDateTime t1 = p1.getSeance() != null ? p1.getSeance().getHeureDebut() : null;
                LocalDateTime t2 = p2.getSeance() != null ? p2.getSeance().getHeureDebut() : null;
                if (t1 == null) return 1;
                if (t2 == null) return -1;
                return t2.compareTo(t1);
            })
            .collect(Collectors.toList());

        List<Integer> availableYears = allPresencesUnfiltered.stream()
            .filter(p -> p.getSeance() != null && p.getSeance().getHeureDebut() != null)
            .map(p -> p.getSeance().getHeureDebut().getYear())
            .distinct()
            .sorted(Comparator.reverseOrder())
            .collect(Collectors.toList());
        
        int currentYear = LocalDateTime.now().getYear();
        if (!availableYears.contains(currentYear)) {
            availableYears.add(0, currentYear);
        }

        String filterMonthStr = request.getParameter("filterMonth");
        String filterYearStr = request.getParameter("filterYear");

        int targetMonth = -1;
        if (filterMonthStr != null && !filterMonthStr.isEmpty()) {
            targetMonth = Integer.parseInt(filterMonthStr);
        } else if (filterMonthStr == null) {
            targetMonth = LocalDateTime.now().getMonthValue();
        }

        int targetYear = -1;
        if (filterYearStr != null && !filterYearStr.isEmpty()) {
            targetYear = Integer.parseInt(filterYearStr);
        } else if (filterYearStr == null) {
            targetYear = currentYear;
        }

        final int fTargetMonth = targetMonth;
        final int fTargetYear = targetYear;

        List<Presence> presences = allPresencesUnfiltered.stream().filter(p -> {
            if (p.getSeance() == null || p.getSeance().getHeureDebut() == null) return false;
            if (fTargetYear > 0 && p.getSeance().getHeureDebut().getYear() != fTargetYear) return false;
            if (fTargetMonth > 0 && p.getSeance().getHeureDebut().getMonthValue() != fTargetMonth) return false;
            return true;
        }).collect(Collectors.toList());

        Map<String, List<Presence>> presencesParMois = new LinkedHashMap<>();
        DateTimeFormatter formatter = DateTimeFormatter.ofPattern("LLLL yyyy", Locale.FRANCE);
        for (Presence p : presences) {
            String moisannee = "Inconnu";
            if (p.getSeance() != null && p.getSeance().getHeureDebut() != null) {
                moisannee = p.getSeance().getHeureDebut().format(formatter);
                moisannee = moisannee.substring(0, 1).toUpperCase() + moisannee.substring(1);
            }
            presencesParMois.computeIfAbsent(moisannee, k -> new ArrayList<>()).add(p);
        }

        List<Justificatif> declarations = justificatifDao.listDeclarationsByEtudiant(user);

        // Story 26 : séances à venir pour la demande ciblée
        LocalDateTime now = LocalDateTime.now();
        List<Seance> seancesAVenir = seanceDao.listForEtudiant(user).stream()
            .filter(s -> s.getHeureDebut() != null && s.getHeureDebut().isAfter(now))
            .collect(Collectors.toList());

        request.setAttribute("availableYears", availableYears);
        request.setAttribute("filterMonth", targetMonth);
        request.setAttribute("filterYear", targetYear);

        request.setAttribute("presencesParMois", presencesParMois);
        request.setAttribute("presences", presences); // Keep for backwards compatibility or easy checks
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
        
        /* Send email to scolarite */       
        int idRole = Role.SCOLARITE.getId();
        User scolarite = userDao.getByRole(idRole);
        String toEmail = scolarite.getMail();
        // TODO : change the sender email to the noreply email
        emailService.sendNotificationScolariteJustificatif("emailToChange@ut-capitole.fr", toEmail);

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
