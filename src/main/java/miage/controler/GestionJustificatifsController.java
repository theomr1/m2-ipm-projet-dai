package miage.controler;

import java.io.ByteArrayOutputStream;
import java.io.IOException;
import java.io.InputStream;
import java.time.LocalDateTime;
import java.util.List;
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
import miage.dao.UserDao;
import miage.metier.Justificatif;
import miage.metier.Presence;
import miage.metier.Role;
import miage.metier.StatutPresence;
import miage.metier.StatutValidation;
import miage.metier.User;
import miage.service.EmailService;

@WebServlet(name = "GestionJustificatifs", urlPatterns = "/gestion-justificatifs")
@MultipartConfig(maxFileSize = 5 * 1024 * 1024)
public class GestionJustificatifsController extends HttpServlet {

    private final JustificatifDao justificatifDao = new JustificatifDao();
    private final PresenceDao presenceDao = new PresenceDao();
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
        if (user.getRole() != Role.SCOLARITE && user.getRole() != Role.ADMIN) {
            request.getRequestDispatcher("/WEB-INF/jsp/unauthorized.jsp").forward(request, response);
            return;
        }

        String filtre = request.getParameter("filtre");
        List<Presence> presences;
        if ("valide".equals(filtre)) {
            presences = presenceDao.listWithJustificatifByStatut(StatutValidation.VALIDE);
        } else if ("refuse".equals(filtre)) {
            presences = presenceDao.listWithJustificatifByStatut(StatutValidation.REFUSE);
        } else if ("all".equals(filtre)) {
            presences = presenceDao.listWithJustificatif();
        } else {
            filtre = "en_cours";
            presences = presenceDao.listWithJustificatifByStatut(StatutValidation.EN_COURS_DE_VALIDATION);
        }

        List<Justificatif> declarations = justificatifDao.listAllDeclarations();
        List<User> utilisateurs = userDao.list();
        List<User> tousEtudiants = utilisateurs.stream()
            .filter(u -> u.getRole() == Role.ELEVEFI || u.getRole() == Role.ELEVEFA)
            .sorted(java.util.Comparator.comparing(User::getNom).thenComparing(User::getPrenom))
            .collect(java.util.stream.Collectors.toList());

        request.setAttribute("presences", presences);
        request.setAttribute("declarations", declarations);
        request.setAttribute("utilisateurs", utilisateurs);
        request.setAttribute("tousEtudiants", tousEtudiants);
        request.setAttribute("filtre", filtre);
        request.getRequestDispatcher("/WEB-INF/jsp/gestionJustificatifs.jsp").forward(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        HttpSession session = request.getSession(false);
        if (session == null || session.getAttribute("user") == null) {
            response.sendRedirect(request.getContextPath() + "/connection");
            return;
        }
        User user = (User) session.getAttribute("user");
        if (user.getRole() != Role.SCOLARITE && user.getRole() != Role.ADMIN) {
            request.getRequestDispatcher("/WEB-INF/jsp/unauthorized.jsp").forward(request, response);
            return;
        }

        String action = request.getParameter("action");

        if ("valider".equals(action) || "refuser".equals(action)) {
            String idParam = request.getParameter("idJustificatif");
            String commentaire = request.getParameter("commentaire");
            if (idParam != null) {
                Justificatif j = justificatifDao.read(Integer.parseInt(idParam));
                if (j != null) {
                    boolean valide = "valider".equals(action);
                    if (valide) {
                        j.setValidation(StatutValidation.VALIDE);
                        j.setCommentaire(null);
                        justificatifDao.update(j);
                        // Story 12 : lier automatiquement toutes les absences couvertes par la plage
                        if (j.isDeclaration()) {
                            autoLinkPresences(j);
                        }
                    } else {
                        j.setValidation(StatutValidation.REFUSE);
                        j.setCommentaire((commentaire != null && !commentaire.trim().isEmpty()) ? commentaire.trim() : null);
                        justificatifDao.update(j);
                    }
                    // Story 12 : avertir l'étudiant par mail
                    try {
                        new EmailService().sendJustificatifValidationMail(
                            j.getEtudiant().getMail(),
                            j.getEtudiant().getPrenom(),
                            valide,
                            j.getCommentaire()
                        );
                    } catch (Exception ignored) {}
                }
            }

        } else if ("creer_declaration".equals(action)) {
            String idEtudiantStr = request.getParameter("idEtudiant");
            String dateDebutStr = request.getParameter("dateDebut");
            String dateFinStr = request.getParameter("dateFin");
            String motif = request.getParameter("motif");

            if (idEtudiantStr != null && dateDebutStr != null && !dateDebutStr.isEmpty()
                    && dateFinStr != null && !dateFinStr.isEmpty()) {
                User etudiant = userDao.read(Integer.parseInt(idEtudiantStr));
                if (etudiant != null) {
                    LocalDateTime dateDebut = LocalDateTime.parse(dateDebutStr);
                    LocalDateTime dateFin = LocalDateTime.parse(dateFinStr);

                    byte[] bytes = null;
                    String nomFichier = null;
                    Part filePart = request.getPart("fichierPdf");
                    if (filePart != null && filePart.getSize() > 0) {
                        bytes = readBytes(filePart.getInputStream());
                        nomFichier = filePart.getSubmittedFileName();
                        if (nomFichier == null || nomFichier.isEmpty()) nomFichier = "justificatif.pdf";
                    }

                    Justificatif j = new Justificatif(etudiant, dateDebut, dateFin,
                            (motif != null && !motif.trim().isEmpty()) ? motif.trim() : null,
                            bytes, nomFichier);
                    j.setValidation(StatutValidation.VALIDE); // scolarité creates → immediately valid
                    justificatifDao.create(j);
                }
            }

        } else if ("modifier_declaration".equals(action)) {
            String idParam = request.getParameter("idJustificatif");
            String dateDebutStr = request.getParameter("dateDebut");
            String dateFinStr = request.getParameter("dateFin");
            if (idParam != null && dateDebutStr != null && !dateDebutStr.isEmpty()
                    && dateFinStr != null && !dateFinStr.isEmpty()) {
                Justificatif j = justificatifDao.read(Integer.parseInt(idParam));
                if (j != null && j.isDeclaration()) {
                    j.setDateDebut(LocalDateTime.parse(dateDebutStr));
                    j.setDateFin(LocalDateTime.parse(dateFinStr));
                    justificatifDao.update(j);
                }
            }

        } else if ("supprimer_declaration".equals(action)) {
            String idParam = request.getParameter("idJustificatif");
            if (idParam != null) {
                justificatifDao.delete(Integer.parseInt(idParam));
            }
        }

        response.sendRedirect(request.getContextPath() + "/gestion-justificatifs?filtre=" +
                (request.getParameter("filtre") != null ? request.getParameter("filtre") : "en_cours"));
    }

    /** Story 12 : link a validated declaration to all matching ABSENT/EN_RETARD presences. */
    private void autoLinkPresences(Justificatif decl) {
        java.util.List<Presence> presences = presenceDao.listByEtudiant(decl.getEtudiant());
        for (Presence p : presences) {
            if (p.getJustificatif() != null) continue;
            if (p.getStatut() != StatutPresence.ABSENT && p.getStatut() != StatutPresence.EN_RETARD) continue;
            if (p.getSeance() == null || p.getSeance().getHeureDebut() == null) continue;
            if (decl.coversDate(p.getSeance().getHeureDebut())) {
                p.setJustificatif(decl);
                presenceDao.update(p);
            }
        }
    }

    private byte[] readBytes(InputStream is) throws IOException {
        ByteArrayOutputStream baos = new ByteArrayOutputStream();
        byte[] buf = new byte[8192];
        int len;
        while ((len = is.read(buf)) != -1) baos.write(buf, 0, len);
        return baos.toByteArray();
    }
}
