package miage.controler;

import java.io.IOException;
import java.util.List;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import miage.dao.ClasseDao;
import miage.metier.Classe;

@WebServlet(
		name = "Classes", 
		urlPatterns = "/classes")
public class ClasseController extends HttpServlet {

    private final ClasseDao dao = new ClasseDao();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        List<Classe> classes = dao.list();
        request.setAttribute("classes", classes);
        request.getRequestDispatcher("/WEB-INF/jsp/classes.jsp").forward(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        String action = request.getParameter("action");

        if ("create".equals(action)) {
            String nom = request.getParameter("nomClasse");
            dao.create(new Classe(nom));

        } else if ("update".equals(action)) {
            int id = Integer.parseInt(request.getParameter("id"));
            String nom = request.getParameter("nomClasse");
            Classe obj = dao.read(id);
            if (obj != null) {
                obj.setNomClasse(nom);
                dao.update(obj);
            }

        } else if ("delete".equals(action)) {
            int id = Integer.parseInt(request.getParameter("id"));
            dao.delete(id);
        }

        response.sendRedirect(request.getContextPath() + "/classes");
    }
}
