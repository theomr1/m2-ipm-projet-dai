package miage.controler;

import java.io.IOException;
import javax.servlet.RequestDispatcher;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

@WebServlet(name = "ResetPassword", urlPatterns = "/reset-password")
public class ResetPasswordController extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
    	
    	// New password 
        RequestDispatcher dispatcher = request.getRequestDispatcher("/WEB-INF/jsp/new-password.jsp");
        dispatcher.forward(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        
        // 1. Retrieve data from the form
        String password = request.getParameter("password");
        String confirmPassword = request.getParameter("confirmPassword");

        // 2. Basic UI validation
        if (password == null || confirmPassword == null || password.length() < 8) {
            request.setAttribute("error", "Password must be at least 8 characters long.");
            RequestDispatcher dispatcher = request.getRequestDispatcher("/WEB-INF/jsp/new-password.jsp");
            dispatcher.forward(request, response);
            return;
        }

        if (!password.equals(confirmPassword)) {
            request.setAttribute("error", "Passwords do not match. Please try again.");
            RequestDispatcher dispatcher = request.getRequestDispatcher("/WEB-INF/jsp/new-password.jsp");
            dispatcher.forward(request, response);
            return;
        }

        response.setContentType("text/html");
        response.getWriter().write(
            "<h3>Password successfully updated!</h3>"
        );
    }
}