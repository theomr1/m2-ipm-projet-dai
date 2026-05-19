package miage.controler;

import java.io.IOException;
import java.time.LocalDate;
import java.time.YearMonth;
import java.time.format.DateTimeFormatter;
import java.util.List;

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

import miage.dao.PresenceDao;
import miage.metier.Cours;
import miage.metier.Presence;
import miage.metier.Role;
import miage.metier.Seance;
import miage.metier.StatutPresence;

import miage.metier.User;

@WebServlet(name = "ListingPdf", urlPatterns = "/scolarite/listing-pdf")
public class PdfListingController extends HttpServlet {

    private final PresenceDao presenceDao = new PresenceDao();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        
        User user = (User) request.getSession().getAttribute("user");
        if (user == null || user.getRole() != Role.SCOLARITE) {
            response.sendError(HttpServletResponse.SC_FORBIDDEN, "Accès réservé à la scolarité.");
            return;
        }

        Integer etudiantId = null;
        String etudiantIdParam = request.getParameter("etudiantId");
        if (etudiantIdParam != null && !etudiantIdParam.trim().isEmpty()) {
            etudiantId = Integer.parseInt(etudiantIdParam);
        }

        String cours = request.getParameter("cours");

        LocalDate jour = null;
        String jourParam = request.getParameter("jour");
        if (jourParam != null && !jourParam.trim().isEmpty()) {
            jour = LocalDate.parse(jourParam);
        }

        YearMonth mois = null;
        String moisParam = request.getParameter("mois");
        if (moisParam != null && !moisParam.trim().isEmpty()) {
            mois = YearMonth.parse(moisParam);
        }

        StatutPresence statut = null;
        String statutParam = request.getParameter("statut");
        if (statutParam != null && !statutParam.trim().isEmpty()) {
            statut = StatutPresence.valueOf(statutParam);
        }

        response.setContentType("application/pdf");
        response.setHeader("Content-Disposition", "attachment; filename=\"listing_presence_personnalise.pdf\"");

        try {
            Document document = new Document();
            PdfWriter.getInstance(document, response.getOutputStream());
            document.open();

            Font titleFont = FontFactory.getFont(FontFactory.HELVETICA_BOLD, 16);
            Paragraph title = new Paragraph("Listing de présence personnalisé", titleFont);
            title.setAlignment(Element.ALIGN_CENTER);
            title.setSpacingAfter(20);
            document.add(title);

            List<Presence> presences = presenceDao.listByFilters(etudiantId, cours, jour, mois, statut);

            if (presences.isEmpty()) {
                document.add(new Paragraph("Aucune présence enregistrée correspondant à ces filtres."));
            } else {
                PdfPTable table = new PdfPTable(6);
                table.setWidthPercentage(100);
                table.setWidths(new float[]{2f, 2f, 2f, 2f, 2f, 2f});

                String[] headers = {"Nom", "Prénom", "Séance", "Date", "Statut", "Annotation"};
                Font headerFont = FontFactory.getFont(FontFactory.HELVETICA_BOLD, 12);
                for (String header : headers) {
                    PdfPCell cell = new PdfPCell(new Phrase(header, headerFont));
                    cell.setHorizontalAlignment(Element.ALIGN_CENTER);
                    table.addCell(cell);
                }

                DateTimeFormatter dtf = DateTimeFormatter.ofPattern("dd/MM/yyyy HH:mm");
                Font rowFont = FontFactory.getFont(FontFactory.HELVETICA, 11);

                for (Presence p : presences) {
                	Seance seance = p.getSeance();
                	String nomCours = "";
                	
                	if (seance != null) {
                		Cours coursComplet = seance.getCours();
                		
                		if (coursComplet != null) {
                			nomCours = coursComplet.getNomCours();
                		}
                	}
                	

                    table.addCell(new Phrase(p.getEtudiant().getNom(), rowFont));
                    table.addCell(new Phrase(p.getEtudiant().getPrenom(), rowFont));
                    table.addCell(new Phrase(nomCours, rowFont));
                    table.addCell(new Phrase(p.getSeance().getHeureDebut().format(dtf), rowFont));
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
}