package miage.controler;

import java.io.IOException;
import java.time.format.DateTimeFormatter;
import java.util.HashSet;
import java.util.List;
import java.util.Map;
import java.util.Set;
import java.util.TreeMap;
import java.util.stream.Collectors;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import miage.dao.PresenceDao;
import miage.dao.SeanceDao;
import miage.dao.UserDao;
import miage.metier.Classe;
import miage.metier.Groupe;
import miage.metier.Presence;
import miage.metier.Role;
import miage.metier.Seance;
import miage.metier.StatutPresence;
import miage.metier.User;

@WebServlet(name = "EnseignantStatsController", urlPatterns = "/enseignant/statistiques-absences")
public class EnseignantStatsController extends HttpServlet {

    private final UserDao userDao = new UserDao();
    private final SeanceDao seanceDao = new SeanceDao();
    private final PresenceDao presenceDao = new PresenceDao();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        
        User user = (User) request.getSession().getAttribute("user");
        if (user == null || user.getRole() != Role.ENSEIGNANT) {
            response.sendError(HttpServletResponse.SC_FORBIDDEN, "Accès réservé aux enseignants.");
            return;
        }

        // 1. Récupérer uniquement les séances de cet enseignant
        List<Seance> mySeances = seanceDao.list().stream()
                .filter(s -> s.getEnseignant() != null && s.getEnseignant().getId() == user.getId())
                .collect(Collectors.toList());

        // 2. Extraire uniquement les noms de cours liés à ces séances
        List<String> cours = mySeances.stream()
                .map(s -> s.getCours() != null ? s.getCours().getNomCours() : null)
                .filter(name -> name != null && !name.trim().isEmpty())
                .distinct()
                .sorted()
                .collect(Collectors.toList());

        // 3. Extraire uniquement les étudiants qui participent à ces séances
        Set<User> myStudentsSet = new HashSet<>();
        for (Seance s : mySeances) {
            if (s.getGroupes() != null && !s.getGroupes().isEmpty()) {
                for (Groupe g : s.getGroupes()) {
                    myStudentsSet.addAll(g.getEleves());
                }
            } else if (s.getClasses() != null) {
                for (Classe c : s.getClasses()) {
                    myStudentsSet.addAll(c.getEleves());
                }
            }
        }
        
        List<User> students = myStudentsSet.stream()
                .filter(u -> u.getRole() == Role.ELEVEFI || u.getRole() == Role.ELEVEFA)
                .sorted((u1, u2) -> u1.getNom().compareToIgnoreCase(u2.getNom()))
                .collect(Collectors.toList());

        request.setAttribute("etudiants", students);
        request.setAttribute("cours", cours);

        String etudiantIdParam = request.getParameter("etudiantId");
        String nomCoursParam = request.getParameter("cours");

        if (etudiantIdParam != null && !etudiantIdParam.trim().isEmpty()) {
            Integer etudiantId = Integer.parseInt(etudiantIdParam);
            User selectedEtudiant = userDao.read(etudiantId);
            
            // 4. L'enseignant NE DOIT VOIR que les absences de ses propres séances pour cet étudiant
            List<Presence> allPresences = presenceDao.listByEtudiant(selectedEtudiant).stream()
                    .filter(p -> p.getSeance() != null && p.getSeance().getEnseignant() != null && p.getSeance().getEnseignant().getId() == user.getId())
                    .collect(Collectors.toList());
                    
            if (nomCoursParam != null && !nomCoursParam.trim().isEmpty()) {
                allPresences = allPresences.stream()
                        .filter(p -> p.getSeance().getCours() != null && nomCoursParam.equals(p.getSeance().getCours().getNomCours()))
                        .collect(Collectors.toList());
            }
            
            long totalAppels = allPresences.size();
            List<Presence> absences = allPresences.stream()
                .filter(p -> p.getStatut() == StatutPresence.ABSENT)
                .collect(Collectors.toList());
            List<Presence> retards = allPresences.stream()
                .filter(p -> p.getStatut() == StatutPresence.EN_RETARD)
                .collect(Collectors.toList());
            List<Presence> infractions = allPresences.stream()
                .filter(p -> p.getStatut() == StatutPresence.ABSENT || p.getStatut() == StatutPresence.EN_RETARD)
                .collect(Collectors.toList());
                
            long totalAbsences = absences.size();
            long totalRetards = retards.size();
            long totalAbsencesEtRetards = infractions.size();
            
            double tauxAbsence = 0.0;
            double tauxRetard = 0.0;
            if (totalAppels > 0) {
                tauxAbsence = ((double) totalAbsences / totalAppels) * 100.0;
                tauxRetard = ((double) totalRetards / totalAppels) * 100.0;
            }
            
            request.setAttribute("selectedEtudiantId", etudiantId);
            request.setAttribute("selectedCours", nomCoursParam);
            request.setAttribute("infractions", infractions);
            request.setAttribute("tauxAbsence", tauxAbsence);
            request.setAttribute("tauxRetard", tauxRetard);
            request.setAttribute("totalAppels", totalAppels);
            request.setAttribute("totalAbsences", totalAbsences);
            request.setAttribute("totalRetards", totalRetards);
            request.setAttribute("totalAbsencesEtRetards", totalAbsencesEtRetards);
            
            request.setAttribute("selectedEtudiant", selectedEtudiant);
        } else if (nomCoursParam != null && !nomCoursParam.trim().isEmpty()) {
            List<Presence> allPresencesCours = presenceDao.list().stream()
                    .filter(p -> p.getSeance() != null && p.getSeance().getCours() != null && nomCoursParam.equals(p.getSeance().getCours().getNomCours()))
                    .collect(Collectors.toList());

            // 1. Nombre d'absences en moyenne
            List<Presence> absences = allPresencesCours.stream()
                    .filter(p -> p.getStatut() == StatutPresence.ABSENT)
                    .collect(Collectors.toList());
            
            long totalStudentsInCourse = allPresencesCours.stream()
                    .map(p -> p.getEtudiant().getId())
                    .distinct()
                    .count();
            
            double averageAbsences = 0.0;
            if (totalStudentsInCourse > 0) {
                averageAbsences = (double) absences.size() / totalStudentsInCourse;
            }

            // 2. Le taux d'absence dans le temps (graphique)
            Map<miage.metier.Seance, List<Presence>> presencesBySeance = allPresencesCours.stream()
                    .collect(Collectors.groupingBy(Presence::getSeance));

            Map<String, Double> tauxAbsenceParDate = new TreeMap<>();
            DateTimeFormatter formatter = DateTimeFormatter.ofPattern("dd/MM/yyyy HH:mm");
            for (Map.Entry<miage.metier.Seance, List<Presence>> entry : presencesBySeance.entrySet()) {
                miage.metier.Seance s = entry.getKey();
                List<Presence> pForSeance = entry.getValue();
                long absForSeance = pForSeance.stream().filter(p -> p.getStatut() == StatutPresence.ABSENT).count();
                double taux = 0.0;
                if (!pForSeance.isEmpty()) {
                    taux = ((double) absForSeance / pForSeance.size()) * 100.0;
                }
                String dateStr = s.getHeureDebut() != null ? s.getHeureDebut().format(formatter) : "Inconnue";
                tauxAbsenceParDate.put(dateStr, taux);
            }

            // 3. La liste des étudiants qui ont plus de trois absences injustifiées au cours
            Map<User, Long> absencesInjustifieesParEtudiant = absences.stream()
                    .filter(p -> p.getJustificatif() == null || p.getJustificatif().getValidation() != miage.metier.StatutValidation.VALIDE)
                    .collect(Collectors.groupingBy(Presence::getEtudiant, Collectors.counting()));
            
            Map<User, Long> etudiantsAProblem = absencesInjustifieesParEtudiant.entrySet().stream()
                    .filter(entry -> entry.getValue() > 3)
                    .collect(Collectors.toMap(Map.Entry::getKey, Map.Entry::getValue));

            request.setAttribute("selectedCours", nomCoursParam);
            request.setAttribute("averageAbsencesCours", averageAbsences);
            request.setAttribute("tauxAbsenceParDate", tauxAbsenceParDate);
            request.setAttribute("etudiantsAProblem", etudiantsAProblem);
            request.setAttribute("bilanCours", true);
        }

        this.getServletContext().getRequestDispatcher("/WEB-INF/jsp/enseignantStats.jsp").forward(request, response);
    }
}