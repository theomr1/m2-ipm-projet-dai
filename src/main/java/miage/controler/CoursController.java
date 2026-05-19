package miage.controler;

import java.io.IOException;
import java.time.LocalDateTime;
import java.time.format.DateTimeFormatter;
import java.util.List;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

import miage.dao.ClasseDao;
import miage.dao.CoursDao;
import miage.dao.GroupeDao;
import miage.dao.HibernateUtil;
import miage.dao.SeanceDao;
import miage.dao.UserDao;
import miage.metier.Classe;
import miage.metier.Cours;
import miage.metier.Groupe;
import miage.metier.Role;
import miage.metier.Seance;
import miage.metier.User;
import org.hibernate.Session;

@WebServlet(name = "Cours", urlPatterns = "/cours")
public class CoursController extends HttpServlet {

    private static final DateTimeFormatter FMT = DateTimeFormatter.ofPattern("yyyy-MM-dd'T'HH:mm");

    private final SeanceDao seanceDao = new SeanceDao();
    private final ClasseDao classeDao = new ClasseDao();
    private final GroupeDao groupeDao = new GroupeDao();
    private final CoursDao coursDao = new CoursDao();
    private final UserDao utilisateurDao = new UserDao();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
    	HttpSession s = request.getSession(true);
    	User u = (User) s.getAttribute("user");
    	
    	if (u == null || (u.getRole() != Role.ADMIN && u.getRole() != Role.SCOLARITE)) {
    		response.sendRedirect(request.getContextPath() + "/home");
    		return;
    	}
    	
        request.setAttribute("seances", seanceDao.list());
        request.setAttribute("classes", classeDao.list());
        request.setAttribute("groupes", groupeDao.list());
        request.setAttribute("utilisateurs", utilisateurDao.list());
        request.setAttribute("cours", coursDao.listAll());
        
        request.getRequestDispatcher("/WEB-INF/jsp/cours.jsp").forward(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
    	HttpSession s = request.getSession(true);
    	User u = (User) s.getAttribute("user");
    	
    	if (u == null || (u.getRole() != Role.ADMIN && u.getRole() != Role.SCOLARITE)) {
    		response.sendRedirect(request.getContextPath() + "/home");
    		return;
    	}
    	
        String action = request.getParameter("action");
        String nomCours = request.getParameter("nomCours");
        String idCours = request.getParameter("idCours");
        int id = 0;
        
        if ("create".equals(action)) {
            Cours c = new Cours();
            c.setNomCours(nomCours);
            coursDao.create(c);

        } else if ("delete".equals(action)) {
        	try {
        		id = Integer.parseInt(idCours);
        	} catch (Exception e) {
        		id = 0;
        	}
            
        	if (id > 0) {
        		coursDao.delete(id);
        	}
        } else if ("update".equals(action)) {
            try { id = Integer.parseInt(idCours); } catch (Exception e) { id = 0; }
            if (id > 0) {
                Cours c = new Cours();
                c.setIdCours(id);
                c.setNomCours(nomCours);
                coursDao.update(c);
            }
        } else if ("activer".equals(action) || "desactiver".equals(action)) {
            try { id = Integer.parseInt(idCours); } catch (Exception e) { id = 0; }
            if (id > 0) {
                coursDao.setActif(id, "activer".equals(action));
            }
        }

        response.sendRedirect(request.getContextPath() + "/cours");
    }

}
