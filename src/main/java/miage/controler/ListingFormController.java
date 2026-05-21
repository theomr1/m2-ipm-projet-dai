package miage.controler;

import java.io.IOException;
import java.util.List;
import java.util.stream.Collectors;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import miage.dao.ClasseDao;
import miage.dao.GroupeDao;
import miage.dao.SeanceDao;
import miage.dao.UserDao;
import miage.metier.Role;
import miage.metier.User;

@WebServlet(name = "ListingFormController", urlPatterns = "/scolarite/listing")
public class ListingFormController extends HttpServlet {

    private final UserDao userDao = new UserDao();
    private final SeanceDao seanceDao = new SeanceDao();
    private final ClasseDao classeDao = new ClasseDao();
    private final GroupeDao groupeDao = new GroupeDao();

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
                .sorted(java.util.Comparator.comparing(User::getNom).thenComparing(User::getPrenom))
                .collect(Collectors.toList());

        List<String> cours = seanceDao.list().stream()
                .filter(s -> s.getCours() != null)
                .<String>map(s -> s.getCours().getNomCours())
                .filter(name -> name != null && !name.trim().isEmpty())
                .distinct()
                .sorted()
                .collect(Collectors.toList());

        request.setAttribute("etudiants", students);
        request.setAttribute("cours", cours);
        request.setAttribute("classes", classeDao.list());
        request.setAttribute("groupes", groupeDao.list());

        this.getServletContext().getRequestDispatcher("/WEB-INF/jsp/pdfForm.jsp").forward(request, response);
    }
}
