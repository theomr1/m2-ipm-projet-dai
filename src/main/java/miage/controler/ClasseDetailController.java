package miage.controler;

import java.io.IOException;
import java.util.ArrayList;
import java.util.HashSet;
import java.util.List;
import java.util.Set;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import org.hibernate.Session;

import miage.dao.ClasseDao;
import miage.dao.GroupeDao;
import miage.dao.HibernateUtil;
import miage.metier.Classe;
import miage.metier.Groupe;
import miage.metier.Role;
import miage.metier.User;

@WebServlet(name = "ClasseDetail", urlPatterns = "/classe")
public class ClasseDetailController extends HttpServlet {

    private final ClasseDao classeDao = new ClasseDao();
    private final GroupeDao groupeDao = new GroupeDao();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        int idClasse = Integer.parseInt(request.getParameter("idClasse"));
        Classe classe = classeDao.read(idClasse);

        Set<Integer> eleveIds = new HashSet<>();
        for (User u : classe.getEleves()) eleveIds.add(u.getId());

        List<User> allUsers = listAllUsers();
        List<User> notEnrolled = new ArrayList<>();
        
        // On ne garde que ceux qui ne sont pas dans la classe ET qui sont des étudiants
        for (User u : allUsers) {
            if (!eleveIds.contains(u.getId()) && (u.getRole() == Role.ELEVEFI || u.getRole() == Role.ELEVEFA)) {
                notEnrolled.add(u);
            }
        }

        request.setAttribute("classe", classe);
        request.setAttribute("eleveIds", eleveIds);
        request.setAttribute("notEnrolled", notEnrolled); // La bonne variable !
        request.setAttribute("groupes", groupeDao.listByClasse(idClasse));
        request.getRequestDispatcher("/WEB-INF/jsp/classeDetail.jsp").forward(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        int idClasse = Integer.parseInt(request.getParameter("idClasse"));
        String action = request.getParameter("action");

        if ("rename-class".equals(action)) {
            Classe c = classeDao.read(idClasse);
            if (c != null) {
                c.setNomClasse(request.getParameter("nomClasse"));
                classeDao.update(c);
            }

        } else if ("add-eleve".equals(action)) {
            String idUser = request.getParameter("idUser");
            if (idUser != null && !idUser.isEmpty()) {
                classeDao.addEleve(idClasse, Integer.parseInt(idUser));
            }

        } else if ("remove-eleve".equals(action)) {
            int idUser = Integer.parseInt(request.getParameter("idUser"));
            classeDao.removeEleve(idClasse, idUser); 

        } else if ("create-groupe".equals(action)) {
            String nom = request.getParameter("nomGroupe");
            Classe c = classeDao.read(idClasse);
            if (c != null && nom != null && !nom.trim().isEmpty()) {
                groupeDao.create(new Groupe(nom.trim(), c));
            }

        } else if ("rename-groupe".equals(action)) {
            int idGroupe = Integer.parseInt(request.getParameter("idGroupe"));
            Groupe g = groupeDao.read(idGroupe);
            if (g != null) {
                g.setNomGroupe(request.getParameter("nomGroupe"));
                groupeDao.update(g);
            }

        } else if ("delete-groupe".equals(action)) {
            groupeDao.delete(Integer.parseInt(request.getParameter("idGroupe")));
        }

        response.sendRedirect(request.getContextPath() + "/classe?idClasse=" + idClasse);
    }

    private List<User> listAllUsers() {
        try (Session session = HibernateUtil.getSessionFactory().getCurrentSession()) {
            session.beginTransaction();
            List<User> result = session.createQuery("FROM User", User.class).list();
            session.getTransaction().commit();
            return result;
        }
    }
}