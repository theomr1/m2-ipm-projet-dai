package miage.controler;

import java.io.IOException;
import java.time.LocalDateTime;

import javax.servlet.RequestDispatcher;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import miage.dao.TokenDao;
import miage.dao.UserDao;
import miage.metier.PasswordResetToken;
import miage.metier.User;
import miage.utils.Hash;

@WebServlet(name = "ResetPassword", urlPatterns = "/reset-password")
public class ResetPasswordController extends HttpServlet {
	private UserDao userDao = new UserDao();
    private TokenDao tokenDao = new TokenDao();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
    	
    	String token = request.getParameter("token");
    	PasswordResetToken resetToken = tokenDao.findByToken(token);

    	if (resetToken == null || resetToken.isUsed() 
    	        || resetToken.getExpiresAt().isBefore(LocalDateTime.now())) {
    	    RequestDispatcher dispatcher = request.getRequestDispatcher("/WEB-INF/jsp/informations.jsp");
            request.setAttribute("title", "Modification du Mot de Passe");
            request.setAttribute("titleInfo", "Erreur lors de la modification du mot de passe. Votre lien n'est plus valide.");
    	    return;
    	}

    	request.setAttribute("token", token);
    	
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
        
        // ---------- Token Verification ----------
        String token   = request.getParameter("token");

        PasswordResetToken resetToken = tokenDao.findByToken(token);

        if (resetToken == null || resetToken.isUsed()
                || resetToken.getExpiresAt().isBefore(LocalDateTime.now())) {
        	// New password 
            RequestDispatcher dispatcher = request.getRequestDispatcher("/WEB-INF/jsp/informations.jsp");
            request.setAttribute("title", "Modification du Mot de Passe");
            request.setAttribute("titleInfo", "Erreur lors de la modification du mot de passe. Votre lien n'est plus valide.");
            return;
        }

        User user = resetToken.getUser();
        user.setMdp(Hash.hash(password));
        userDao.update(user);

        resetToken.setUsed(true); // token invalid
        tokenDao.update(resetToken);
        
        // New password 
        RequestDispatcher dispatcher = request.getRequestDispatcher("/WEB-INF/jsp/informations.jsp");
        request.setAttribute("title", "Modification du Mot de Passe");
        request.setAttribute("titleInfo", "Mot de Passe modifié avec succès!");
        dispatcher.forward(request, response);
    }
}