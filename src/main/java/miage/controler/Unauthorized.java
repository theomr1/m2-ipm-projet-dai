package miage.controler;

import java.io.IOException;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

@WebServlet("/unauthorized")
public class UnauthorizedController extends HttpServlet {
    private static final long serialVersionUID = 1L;

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        
        // Le contrôleur fait le pont (forward) vers la page JSP sécurisée dans le WEB-INF
        request.getRequestDispatcher("/WEB-INF/jsp/unauthorized.jsp").forward(request, response);
    }
}