package miage.controler;

import java.io.IOException;
import java.time.DayOfWeek;
import java.time.LocalDate;
import java.util.ArrayList;
import java.util.List;
import java.util.stream.Collectors;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

import miage.dao.SeanceDao;
import miage.metier.Role;
import miage.metier.Seance;
import miage.metier.User;

@WebServlet(name = "Calendrier", urlPatterns = "/calendrier")
public class CalendrierController extends HttpServlet {

    private final SeanceDao seanceDao = new SeanceDao();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        HttpSession session = request.getSession(false);
        if (session == null || session.getAttribute("user") == null) {
            response.sendRedirect(request.getContextPath() + "/connection");
            return;
        }

        User user = (User) session.getAttribute("user");

        // Monday of the requested (or current) week
        String param = request.getParameter("semaine");
        LocalDate lundi = (param != null && !param.isEmpty())
                ? LocalDate.parse(param)
                : LocalDate.now().with(DayOfWeek.MONDAY);
        LocalDate vendredi = lundi.plusDays(4);

        // Five empty day lists (index 0 = Monday … 4 = Friday)
        List<List<Seance>> days = new ArrayList<>();
        for (int i = 0; i < 5; i++) days.add(new ArrayList<>());

        // Filtrage des séances en fonction de l'utilisateur connecté
        List<Seance> targetSeances;
        if (user.getRole() == Role.ELEVEFI || user.getRole() == Role.ELEVEFA) {
            targetSeances = seanceDao.listForEtudiant(user); // Uniquement les siennes
        } else if (user.getRole() == Role.ENSEIGNANT) {
            targetSeances = seanceDao.list().stream()
                    .filter(s -> s.getEnseignant() != null && s.getEnseignant().getId() == user.getId())
                    .collect(Collectors.toList()); // Uniquement celles qu'il enseigne
        } else {
            targetSeances = seanceDao.list(); // ADMIN ou SCOLARITE voit tout
        }

        for (Seance seance : targetSeances) {
            if (seance.getHeureDebut() == null) continue;
            LocalDate date = seance.getHeureDebut().toLocalDate();
            if (date.isBefore(lundi) || date.isAfter(vendredi)) continue;
            int dow = seance.getHeureDebut().getDayOfWeek().getValue(); // 1=Mon…5=Fri
            if (dow >= 1 && dow <= 5) {
                List<Seance> bucket = days.get(dow - 1);
                bucket.add(seance);
                bucket.sort((a, b) -> a.getHeureDebut().compareTo(b.getHeureDebut()));
            }
        }

        // Pass each day's seances and date separately
        for (int i = 0; i < 5; i++) {
            request.setAttribute("day" + (i + 1), days.get(i));
            request.setAttribute("jour" + (i + 1), lundi.plusDays(i));
        }
        request.setAttribute("lundi",       lundi);
        request.setAttribute("vendredi",    vendredi);
        request.setAttribute("semainePrev", lundi.minusWeeks(1).toString());
        request.setAttribute("semaineNext", lundi.plusWeeks(1).toString());

        request.getRequestDispatcher("/WEB-INF/jsp/calendrier.jsp").forward(request, response);
    }
}