package miage.controler;

import java.io.IOException;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;
import miage.dao.JustificatifDao;
import miage.metier.Justificatif;
import miage.metier.Role;
import miage.metier.User;

@WebServlet(name = "JustificatifPdf", urlPatterns = "/justificatif-pdf")
public class JustificatifPdfServlet extends HttpServlet {

    private final JustificatifDao justificatifDao = new JustificatifDao();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        HttpSession session = request.getSession(false);
        if (session == null || session.getAttribute("user") == null) {
            response.sendRedirect(request.getContextPath() + "/connection");
            return;
        }
        User user = (User) session.getAttribute("user");

        String idParam = request.getParameter("id");
        if (idParam == null) {
            response.sendError(HttpServletResponse.SC_BAD_REQUEST);
            return;
        }

        int id = Integer.parseInt(idParam);
        Justificatif j = justificatifDao.read(id);
        if (j == null) {
            response.sendError(HttpServletResponse.SC_NOT_FOUND);
            return;
        }

        boolean isStaff = user.getRole() == Role.SCOLARITE || user.getRole() == Role.ADMIN;
        boolean isOwner = j.getEtudiant().getId() == user.getId();
        if (!isStaff && !isOwner) {
            response.sendError(HttpServletResponse.SC_FORBIDDEN);
            return;
        }

        if (j.getFichierPdf() == null) {
            response.sendError(HttpServletResponse.SC_NOT_FOUND, "Aucun fichier joint à ce justificatif.");
            return;
        }
        String filename = j.getNomFichier() != null ? j.getNomFichier() : "justificatif.pdf";
        response.setContentType("application/pdf");
        response.setHeader("Content-Disposition", "inline; filename=\"" + filename + "\"");
        response.setContentLength(j.getFichierPdf().length);
        response.getOutputStream().write(j.getFichierPdf());
    }
}
