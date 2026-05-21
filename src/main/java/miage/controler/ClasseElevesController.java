package miage.controler;

import java.io.IOException;
import java.util.HashSet;
import java.util.List;
import java.util.Set;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import miage.dao.ClasseDao;
import miage.dao.HibernateUtil;
import miage.dao.UserDao;
import miage.metier.Classe;
import miage.metier.User;
import javax.servlet.annotation.WebServlet;
import org.hibernate.Session;

@WebServlet(name = "ClasseEleves", urlPatterns = "/classe-eleves")
public class ClasseElevesController extends HttpServlet {

    private final ClasseDao classeDao = new ClasseDao();
    private final UserDao userDao = new UserDao();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        int idClasse = Integer.parseInt(request.getParameter("idClasse"));
        Classe classe = classeDao.read(idClasse);
        List<User> allUsers = userDao.list();

        Set<Integer> eleveIds = new HashSet<>();
        for (User u : classe.getEleves()) {
            eleveIds.add(u.getId());
        }

        request.setAttribute("classe", classe);
        request.setAttribute("allUsers", allUsers);
        request.setAttribute("eleveIds", eleveIds);
        request.getRequestDispatcher("/WEB-INF/jsp/classeEleves.jsp").forward(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        int idClasse = Integer.parseInt(request.getParameter("idClasse"));
        int idUser = Integer.parseInt(request.getParameter("idUser"));
        String action = request.getParameter("action");

        if ("add".equals(action)) {
            classeDao.addEleve(idClasse, idUser);
        } else if ("remove".equals(action)) {
            classeDao.removeEleve(idClasse, idUser);
        }

        response.sendRedirect(request.getContextPath() + "/classe-eleves?idClasse=" + idClasse);
    }
}
