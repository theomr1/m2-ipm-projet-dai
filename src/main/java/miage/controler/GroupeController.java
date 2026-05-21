package miage.controler;

import java.io.IOException;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;
import miage.dao.ClasseDao;
import miage.dao.GroupeDao;
import miage.metier.Classe;
import miage.metier.Groupe;
import miage.metier.Role;
import miage.metier.User;

@WebServlet(name = "Groupe", urlPatterns = "/groupes")
public class GroupeController extends HttpServlet {

    private final GroupeDao groupeDao = new GroupeDao();
    private final ClasseDao classeDao = new ClasseDao();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        User user = authenticated(request, response);
        if (user == null) return;

        if (isEleve(user)) {
            response.sendRedirect(request.getContextPath() + "/home");
            return;
        }

        request.setAttribute("readOnly", user.getRole() != Role.ADMIN && user.getRole() != Role.SCOLARITE);
        request.setAttribute("groupes", groupeDao.list());
        request.setAttribute("classes", classeDao.list());
        request.getRequestDispatcher("/WEB-INF/jsp/groupes.jsp").forward(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        User user = authenticated(request, response);
        if (user == null) return;

        if (user.getRole() != Role.ADMIN && user.getRole() != Role.SCOLARITE) {
            response.sendRedirect(request.getContextPath() + "/groupes");
            return;
        }

        String action = request.getParameter("action");

        if ("create".equals(action)) {
            String nom = request.getParameter("nomGroupe");
            Classe classe = classeDao.read(Integer.parseInt(request.getParameter("idClasse")));
            if (classe != null) groupeDao.create(new Groupe(nom, classe));

        } else if ("update".equals(action)) {
            int id = Integer.parseInt(request.getParameter("id"));
            Groupe obj = groupeDao.read(id);
            if (obj != null) { obj.setNomGroupe(request.getParameter("nomGroupe")); groupeDao.update(obj); }

        } else if ("delete".equals(action)) {
            groupeDao.delete(Integer.parseInt(request.getParameter("id")));
        }

        response.sendRedirect(request.getContextPath() + "/groupes");
    }

    private User authenticated(HttpServletRequest req, HttpServletResponse res) throws IOException {
        HttpSession s = req.getSession(false);
        if (s == null || s.getAttribute("user") == null) {
            res.sendRedirect(req.getContextPath() + "/connection");
            return null;
        }
        return (User) s.getAttribute("user");
    }

    private boolean isEleve(User u) {
        return u.getRole() == Role.ELEVEFI || u.getRole() == Role.ELEVEFA;
    }
}
