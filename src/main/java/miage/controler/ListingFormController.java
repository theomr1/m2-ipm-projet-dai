package miage.controler;

import java.io.IOException;
import java.util.List;
import java.util.stream.Collectors;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import miage.dao.SeanceDao;
import miage.dao.UserDao;
import miage.metier.Role;
import miage.metier.Seance;
import miage.metier.User;

@WebServlet(name = "ListingFormController", urlPatterns = "/scolarite/listing")
public class ListingFormController extends HttpServlet {

    private final UserDao userDao = new UserDao();
    private final SeanceDao seanceDao = new SeanceDao();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        
        User user = (User) request.getSession().getAttribute("user");
        if (user == null || user.getRole() != Role.SCOLARITE) {
            response.sendError(HttpServletResponse.SC_FORBIDDEN, "Accès réservé à la scolarité.");
            return;
        }

        List<User> students = userDao.list().stream()
                .filter(u -> u.getRole() == Role.ELEVEFI || u.getRole() == Role.ELEVEFA)
                .collect(Collectors.toList());
        
        List<String> cours = seanceDao.list().stream()
                // 1. Sécurité : On ne garde que les séances qui ont un cours
                .filter(s -> s.getCours() != null)
                // 2. Mapping : On applique la fonction en spécifiant le type de retour attendu (String)
                .<String>map(s -> s.getCours().getNomCours())
                // 3. Nettoyage : On vire les chaînes nulles ou vides
                .filter(name -> name != null && !name.trim().isEmpty())
                .distinct()
                .sorted()
                .collect(Collectors.toList());

        request.setAttribute("etudiants", students);
        request.setAttribute("cours", cours);

        this.getServletContext().getRequestDispatcher("/WEB-INF/jsp/pdfForm.jsp").forward(request, response);
    }
}
