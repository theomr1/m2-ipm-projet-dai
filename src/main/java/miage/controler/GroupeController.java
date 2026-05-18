package miage.controler;

import java.io.IOException;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import miage.dao.ClasseDao;
import miage.dao.GroupeDao;
import miage.metier.Classe;
import miage.metier.Groupe;

@WebServlet(
		name = "Groupe", 
		urlPatterns = "/groupes")
public class GroupeController extends HttpServlet {

    private final GroupeDao groupeDao = new GroupeDao();
    private final ClasseDao classeDao = new ClasseDao();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        request.setAttribute("groupes", groupeDao.list());
        request.setAttribute("classes", classeDao.list());
        request.getRequestDispatcher("/WEB-INF/jsp/groupes.jsp").forward(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        String action = request.getParameter("action");

        if ("create".equals(action)) {
            String nom = request.getParameter("nomGroupe");
            int idClasse = Integer.parseInt(request.getParameter("idClasse"));
            Classe classe = classeDao.read(idClasse);
            if (classe != null) {
                groupeDao.create(new Groupe(nom, classe));
            }

        } else if ("update".equals(action)) {
            int id = Integer.parseInt(request.getParameter("id"));
            String nom = request.getParameter("nomGroupe");
            Groupe obj = groupeDao.read(id);
            if (obj != null) {
                obj.setNomGroupe(nom);
                groupeDao.update(obj);
            }

        } else if ("delete".equals(action)) {
            int id = Integer.parseInt(request.getParameter("id"));
            groupeDao.delete(id);
        }

        response.sendRedirect(request.getContextPath() + "/groupes");
    }
}
