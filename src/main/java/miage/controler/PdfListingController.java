package miage.controler;

import java.io.IOException;
import java.time.LocalDateTime;
import java.time.format.DateTimeFormatter;
import java.util.Arrays;
import java.util.HashMap;
import java.util.HashSet;
import java.util.List;
import java.util.Map;
import java.util.Set;
import java.util.stream.Collectors;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import com.itextpdf.text.Document;
import com.itextpdf.text.Element;
import com.itextpdf.text.Font;
import com.itextpdf.text.FontFactory;
import com.itextpdf.text.Paragraph;
import com.itextpdf.text.Phrase;
import com.itextpdf.text.pdf.PdfPCell;
import com.itextpdf.text.pdf.PdfPTable;
import com.itextpdf.text.pdf.PdfWriter;

import miage.dao.ClasseDao;
import miage.dao.PresenceDao;
import miage.metier.Classe;
import miage.metier.Cours;
import miage.metier.Presence;
import miage.metier.Role;
import miage.metier.Seance;
import miage.metier.User;

@WebServlet(name = "ListingPdf", urlPatterns = "/scolarite/listing-pdf")
public class PdfListingController extends HttpServlet {

    private final PresenceDao presenceDao = new PresenceDao();
    private final ClasseDao classeDao = new ClasseDao();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        User user = (User) request.getSession().getAttribute("user");
        if (user == null || user.getRole() != Role.SCOLARITE) {
            response.sendError(HttpServletResponse.SC_FORBIDDEN, "Accès réservé à la scolarité.");
            return;
        }

        // --- Période ---
        String debutStr = request.getParameter("dateDebut");
        String finStr   = request.getParameter("dateFin");
        LocalDateTime debut = (debutStr != null && !debutStr.isEmpty())
                ? LocalDateTime.parse(debutStr + "T00:00:00")
                : LocalDateTime.now().withDayOfMonth(1).withHour(0).withMinute(0).withSecond(0);
        LocalDateTime fin = (finStr != null && !finStr.isEmpty())
                ? LocalDateTime.parse(finStr + "T23:59:59")
                : LocalDateTime.now().withHour(23).withMinute(59).withSecond(59);

        // --- Filtres optionnels ---
        String[] idsEtudiant = request.getParameterValues("idEtudiant");
        Set<String> etudiantIds = (idsEtudiant != null && idsEtudiant.length > 0)
            ? new HashSet<>(Arrays.asList(idsEtudiant))
            : null;
        String classeFiltre = param(request, "idClasse");
        String groupeFiltre = param(request, "idGroupe");
        String coursFiltre  = param(request, "nomCours");

        // --- Calcul classe par étudiant ---
        Map<Integer, String> classeParEtudiant = buildClasseMap();

        // --- Récupération + filtrage ---
        List<Presence> presences = presenceDao.listByRoleAndPeriod(Role.ELEVEFA, debut, fin)
            .stream()
            .filter(p -> {
                User e = p.getEtudiant();
                if (etudiantIds != null && !etudiantIds.contains(String.valueOf(e.getId()))) return false;
                if (classeFiltre != null) {
                    String classeEtudiant = classeParEtudiant.getOrDefault(e.getId(), "");
                    if (!classeEtudiant.equalsIgnoreCase(classeFiltre)) return false;
                }
                if (groupeFiltre != null) {
                    String grpId = String.valueOf(groupeFiltre);
                    boolean inGroupe = p.getSeance() != null
                        && p.getSeance().getGroupes() != null
                        && p.getSeance().getGroupes().stream()
                            .anyMatch(g -> String.valueOf(g.getIdGroupe()).equals(grpId));
                    if (!inGroupe) return false;
                }
                if (coursFiltre != null && p.getSeance() != null && p.getSeance().getCours() != null) {
                    if (!p.getSeance().getCours().getNomCours().toLowerCase().contains(coursFiltre.toLowerCase()))
                        return false;
                }
                return true;
            })
            .collect(Collectors.toList());

        // --- Nom du fichier ---
        DateTimeFormatter fileFmt = DateTimeFormatter.ofPattern("yyyy-MM-dd");
        response.setContentType("application/pdf");
        response.setHeader("Content-Disposition",
            "attachment; filename=\"listing_presence_" + debut.format(fileFmt) + "_" + fin.format(fileFmt) + ".pdf\"");

        try {
            Document document = new Document();
            PdfWriter.getInstance(document, response.getOutputStream());
            document.open();

            Font titleFont = FontFactory.getFont(FontFactory.HELVETICA_BOLD, 14);
            DateTimeFormatter labelFmt = DateTimeFormatter.ofPattern("dd/MM/yyyy");
            Paragraph title = new Paragraph(
                "Listing de présence des alternants (FCV2A)\nDu " + debut.format(labelFmt) + " au " + fin.format(labelFmt),
                titleFont);
            title.setAlignment(Element.ALIGN_CENTER);
            title.setSpacingAfter(20);
            document.add(title);

            if (presences.isEmpty()) {
                document.add(new Paragraph("Aucune présence enregistrée pour cette période."));
            } else {
                PdfPTable table = new PdfPTable(8);
                table.setWidthPercentage(100);
                table.setWidths(new float[]{1.8f, 1.8f, 2.2f, 2.5f, 2.5f, 2f, 1.5f, 2f});

                Font headerFont = FontFactory.getFont(FontFactory.HELVETICA_BOLD, 10);
                for (String h : new String[]{"Nom", "Prénom", "Email", "Classe", "Cours", "Date", "Statut", "Annotation"}) {
                    PdfPCell cell = new PdfPCell(new Phrase(h, headerFont));
                    cell.setHorizontalAlignment(Element.ALIGN_CENTER);
                    table.addCell(cell);
                }

                DateTimeFormatter dtf = DateTimeFormatter.ofPattern("dd/MM/yyyy HH:mm");
                Font rowFont = FontFactory.getFont(FontFactory.HELVETICA, 9);

                for (Presence p : presences) {
                    User e = p.getEtudiant();
                    Seance seance = p.getSeance();
                    String nomCours = "";
                    if (seance != null && seance.getCours() != null)
                        nomCours = seance.getCours().getNomCours();
                    String dateStr = (seance != null && seance.getHeureDebut() != null)
                        ? seance.getHeureDebut().format(dtf) : "";
                    String classeNom = classeParEtudiant.getOrDefault(e.getId(), "—");

                    table.addCell(new Phrase(e.getNom() != null ? e.getNom() : "", rowFont));
                    table.addCell(new Phrase(e.getPrenom() != null ? e.getPrenom() : "", rowFont));
                    table.addCell(new Phrase(e.getMail() != null ? e.getMail() : "", rowFont));
                    table.addCell(new Phrase(classeNom, rowFont));
                    table.addCell(new Phrase(nomCours, rowFont));
                    table.addCell(new Phrase(dateStr, rowFont));
                    table.addCell(new Phrase(p.getStatut() != null ? p.getStatut().toString() : "", rowFont));
                    table.addCell(new Phrase(p.getAnnotation() != null ? p.getAnnotation() : "", rowFont));
                }

                document.add(table);
            }

            document.close();
        } catch (Exception e) {
            e.printStackTrace();
            throw new ServletException("Erreur lors de la génération du PDF", e);
        }
    }

    private String param(HttpServletRequest req, String name) {
        String v = req.getParameter(name);
        return (v != null && !v.trim().isEmpty()) ? v.trim() : null;
    }

    private Map<Integer, String> buildClasseMap() {
        Map<Integer, String> map = new HashMap<>();
        for (Classe c : classeDao.list()) {
            for (User e : c.getEleves()) {
                map.put(e.getId(), c.getNomClasse());
            }
        }
        return map;
    }
}
