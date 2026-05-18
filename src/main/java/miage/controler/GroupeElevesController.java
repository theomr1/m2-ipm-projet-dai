package miage.controler;

import java.io.IOException;
import java.util.HashSet;
import java.util.Set;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import miage.dao.ClasseDao;
import miage.dao.GroupeDao;
import miage.metier.Classe;
import javax.servlet.annotation.WebServlet;
import miage.metier.Groupe;
import miage.metier.User;

@WebServlet(name = "GroupeEleves", urlPatterns = "/groupe-eleves")
public class GroupeElevesController extends HttpServlet {

    private final GroupeDao groupeDao = new GroupeDao();
    private final ClasseDao classeDao = new ClasseDao();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        int idGroupe = Integer.parseInt(request.getParameter("idGroupe"));
        Groupe groupe = groupeDao.read(idGroupe);
        Classe classeWithEleves = classeDao.read(groupe.getClasse().getIdClasse());

        Set<Integer> groupeEleveIds = new HashSet<>();
        for (User u : groupe.getEleves()) groupeEleveIds.add(u.getId());

        request.setAttribute("groupe", groupe);
        request.setAttribute("classeEleves", classeWithEleves.getEleves());
        request.setAttribute("groupeEleveIds", groupeEleveIds);
        request.getRequestDispatcher("/WEB-INF/jsp/groupeEleves.jsp").forward(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        int idGroupe = Integer.parseInt(request.getParameter("idGroupe"));
        String action = request.getParameter("action");

        if ("add".equals(action)) {
            groupeDao.addEleve(idGroupe, Integer.parseInt(request.getParameter("idUser")));
        } else if ("remove".equals(action)) {
            groupeDao.removeEleve(idGroupe, Integer.parseInt(request.getParameter("idUser")));
        } else if ("rename".equals(action)) {
            Groupe g = groupeDao.read(idGroupe);
            if (g != null) {
                g.setNomGroupe(request.getParameter("nomGroupe"));
                groupeDao.update(g);
            }
        }

        response.sendRedirect(request.getContextPath() + "/groupe-eleves?idGroupe=" + idGroupe);
    }
}
