package miage.controler;

import java.io.IOException;
import java.sql.Date;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

import miage.dao.UserDao;
import miage.metier.Role;
import miage.metier.User;
import miage.utils.Hash;

@WebServlet(name = "Utilisateurs", urlPatterns = "/utilisateurs")
public class UserController extends HttpServlet {

    private final UserDao userDao = new UserDao();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
    	
		 HttpSession s = request.getSession(true);
		 User u = (User) s.getAttribute("user");
        
		 if (u == null || u.getRole() != Role.ADMIN) {
            request.getRequestDispatcher("/WEB-INF/jsp/unauthorized.jsp").forward(request, response);
            return;
        }
        // Can only access if adm!n
        request.setAttribute("utilisateurs", userDao.list());
        request.setAttribute("roles", Role.values());
        request.getRequestDispatcher("/WEB-INF/jsp/utilisateurs.jsp").forward(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        String action = request.getParameter("action");

        if ("create".equals(action)) {
            String prenom = request.getParameter("prenom");
            String nom    = request.getParameter("nom");
            String mail   = request.getParameter("mail");
            String mdp    = request.getParameter("mdp");
            String dateStr = request.getParameter("dateNaissance");
            String roleStr = request.getParameter("role");

            User u = new User(prenom, nom, mail, null,
                    (mdp != null && !mdp.isEmpty()) ? mdp : "changeme",
                    (dateStr != null && !dateStr.isEmpty()) ? Date.valueOf(dateStr) : Date.valueOf("2000-01-01"));
            if (roleStr != null && !roleStr.isEmpty()) {
                u.setRole(Role.valueOf(roleStr));
            }
            userDao.create(u);

        } else if ("edit".equals(action)) {
            int id = Integer.parseInt(request.getParameter("id"));
            User u = userDao.read(id);
            if (u != null) {
                u.setPrenom(request.getParameter("prenom"));
                u.setNom(request.getParameter("nom"));
                u.setMail(request.getParameter("mail"));
                String roleStr = request.getParameter("role");
                u.setRole((roleStr != null && !roleStr.isEmpty()) ? Role.valueOf(roleStr) : null);
                String mdp = request.getParameter("mdp");
                if (mdp != null && !mdp.isEmpty()) {
                    u.setMdp(Hash.hash(mdp));
                }
                userDao.update(u);
            }

        } else if ("delete".equals(action)) {
            int id = Integer.parseInt(request.getParameter("id"));
            userDao.delete(id);
        }

        response.sendRedirect(request.getContextPath() + "/utilisateurs");
    }
}
