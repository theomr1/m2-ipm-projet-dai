package miage.controler;

import miage.dao.SeanceDao;
import miage.dao.UserDao;
import miage.dao.PresenceDao;
import miage.metier.Presence;
import miage.metier.Seance;
import miage.metier.User;
import miage.metier.StatutPresence;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.IOException;

@WebServlet("/appel/etudiant-ponctuel")
public class GestionEtudiantPonctuelController extends HttpServlet {

    private PresenceDao presenceDao = new PresenceDao();
    private UserDao userDao = new UserDao();
    private SeanceDao seanceDao = new SeanceDao();

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        String action = request.getParameter("actionPonctuelle");
        int idSeance = Integer.parseInt(request.getParameter("idSeance"));
        int idEtudiant = Integer.parseInt(request.getParameter("idEtudiant"));

        if ("ajouterPonctuel".equals(action)) {
    
            Presence existante = presenceDao.findBySeanceAndEtudiant(idSeance, idEtudiant);
            
            if (existante == null) {
                User etudiant = userDao.read(idEtudiant);
                Seance seance = seanceDao.read(idSeance);
                
                if (etudiant != null && seance != null) {
                    Presence p = new Presence();
                    p.setEtudiant(etudiant);
                    p.setSeance(seance);
                    p.setStatut(StatutPresence.PRESENT); // Statut initial par défaut
                    p.setAnnotation("changement de groupe"); 
                    
                    presenceDao.create(p);
                }
            }
        } else if ("retirerPonctuel".equals(action)) {
            presenceDao.deleteBySeanceAndEtudiant(idSeance, idEtudiant);
        }

        // Redirection vers TON contrôleur d'appel existant pour rafraîchir la page
        response.sendRedirect(request.getContextPath() + "/appel?idSeance=" + idSeance);
    }
}