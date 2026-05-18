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
import miage.metier.Justificatif;
import miage.metier.Presence;
import miage.metier.User;

@WebServlet(name = "Justificatif", urlPatterns = "/justificatif")
@MultipartConfig(maxFileSize = 5 * 1024 * 1024)
public class JustificatifController extends HttpServlet {

    private final PresenceDao presenceDao = new PresenceDao();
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
        List<Presence> presences = presenceDao.listByEtudiant(user);
        request.setAttribute("presences", presences);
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

        int idPresence = Integer.parseInt(request.getParameter("idPresence"));
        Presence presence = presenceDao.read(idPresence);
        if (presence == null || presence.getEtudiant().getId() != user.getId()) {
            response.sendRedirect(request.getContextPath() + "/justificatif");
            return;
        }

        Part filePart = request.getPart("fichierPdf");
        if (filePart != null && filePart.getSize() > 0) {
            byte[] bytes = readBytes(filePart.getInputStream());
            String nomFichier = filePart.getSubmittedFileName();
            if (nomFichier == null || nomFichier.isEmpty()) nomFichier = "justificatif.pdf";

            Justificatif j = new Justificatif(nomFichier, bytes, LocalDateTime.now(), user);
            justificatifDao.create(j);

            presence.setJustificatif(j);
            presenceDao.update(presence);
        }

        response.sendRedirect(request.getContextPath() + "/justificatif");
    }

    private byte[] readBytes(InputStream is) throws IOException {
        ByteArrayOutputStream baos = new ByteArrayOutputStream();
        byte[] buf = new byte[8192];
        int len;
        while ((len = is.read(buf)) != -1) {
            baos.write(buf, 0, len);
        }
        return baos.toByteArray();
    }
}
