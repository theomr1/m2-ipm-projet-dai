package miage.controler;

import java.io.IOException;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import miage.dao.ClasseDao;
import miage.dao.GroupeDao;
import miage.dao.SeanceDao;

@WebServlet(name = "Home", urlPatterns = "/home")
public class HomeController extends HttpServlet {

    private final SeanceDao seanceDao = new SeanceDao();
    private final ClasseDao classeDao = new ClasseDao();
    private final GroupeDao groupeDao = new GroupeDao();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        try {
            request.setAttribute("seances", seanceDao.list());
            request.setAttribute("classes", classeDao.list());
            request.setAttribute("groupes", groupeDao.list());
        } catch (Exception e) {
            // DB may not be ready yet — page still renders without data
        }
        request.getRequestDispatcher("/WEB-INF/jsp/index.jsp").forward(request, response);
    }
}
