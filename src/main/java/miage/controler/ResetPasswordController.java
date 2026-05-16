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
    	    request.setAttribute("error", "Lien invalide ou expiré.");
    	    request.getRequestDispatcher("/WEB-INF/jsp/error.jsp").forward(request, response);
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
            response.sendRedirect("/error.jsp");
            return;
        }

        User user = resetToken.getUser();
        user.setMdp(Hash.hash(password));
        userDao.update(user);

        resetToken.setUsed(true); // token invalid
        tokenDao.update(resetToken);
        
        response.setContentType("text/html");
        response.getWriter().write(
            "<h3>Mot de passe modifié!</h3>"
        );
    }
}