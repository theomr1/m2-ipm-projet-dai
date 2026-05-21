package miage.controler;

import java.io.IOException;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;
import miage.dao.ClasseDao;
import miage.metier.Classe;
import miage.metier.Role;
import miage.metier.User;

@WebServlet(name = "Classe", urlPatterns = "/classes")
public class ClasseController extends HttpServlet {

    private final ClasseDao dao = new ClasseDao();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
    	User user = (User) request.getSession().getAttribute("user");
        
        boolean isReadOnly = (user.getRole() != Role.ADMIN && user.getRole() != Role.SCOLARITE);
        
        request.setAttribute("readOnly", isReadOnly);
        request.setAttribute("classes", dao.list());
        request.getRequestDispatcher("/WEB-INF/jsp/classes.jsp").forward(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
    	
    	User user = (User) request.getSession().getAttribute("user");

        if (user.getRole() != Role.ADMIN && user.getRole() != Role.SCOLARITE) {
            response.sendRedirect(request.getContextPath() + "/classes");
            return;
        }

        String action = request.getParameter("action");

        if ("create".equals(action)) {
            dao.create(new Classe(request.getParameter("nomClasse")));

        } else if ("update".equals(action)) {
            int id = Integer.parseInt(request.getParameter("id"));
            Classe obj = dao.read(id);
            if (obj != null) { obj.setNomClasse(request.getParameter("nomClasse")); dao.update(obj); }

        } else if ("delete".equals(action)) {
            dao.delete(Integer.parseInt(request.getParameter("id")));
        }

        response.sendRedirect(request.getContextPath() + "/classes");
    }
}
