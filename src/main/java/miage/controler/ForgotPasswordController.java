package miage.controler;

import java.io.IOException;
import java.time.LocalDateTime;
import java.util.UUID;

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

import miage.service.EmailService;

@WebServlet(
		name = "ForgotPassword", 
		urlPatterns = "/forgot-password")
public class ForgotPasswordController extends HttpServlet {
    private UserDao userDao = new UserDao();
    private TokenDao tokenDao = new TokenDao();
    private EmailService emailService = new EmailService();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
    	
    	// Return the form to retrieve the email
        RequestDispatcher dispatcher = request.getRequestDispatcher("/WEB-INF/jsp/forgot-password.jsp");
        dispatcher.forward(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        
        /* ------ Manage the email and the token ------ */

        // Retrieve the email to send the link
        String userEmail = request.getParameter("email");
        
        if (userEmail == null || userEmail.trim().isEmpty() || !EmailService.isAValidEmail(userEmail)) {
            response.setStatus(HttpServletResponse.SC_BAD_REQUEST);
            response.getWriter().write("Error: Valid email address is required.");
            return;
        }
        
        // Retrieve the user corresponding to the email
        User user = userDao.getByEmail(userEmail);

        // Generate a secure reset token
        String resetTokenValue = UUID.randomUUID().toString();
        PasswordResetToken resetToken = new PasswordResetToken();
        resetToken.setToken(resetTokenValue);
        resetToken.setUser(user);
        resetToken.setExpiresAt(LocalDateTime.now().plusHours(1));  // expire in 1 hour
        resetToken.setUsed(false); // not used for the moment
        tokenDao.create(resetToken); // create the token into the bd
       
        /* ------ Manage link to send in the email ------ */       
        // Build the base URL
        String scheme = request.getScheme();             // http or https
        String serverName = request.getServerName();     // localhost or www.my-domain.com
        int serverPort = request.getServerPort();        // 8080, 80, or 443

        // Construct the base URL
        StringBuilder baseUrl = new StringBuilder();
        baseUrl.append(scheme).append("://").append(serverName);

        // Only add the port if it's not a standard web port (80 for http, 443 for https)
        if ((scheme.equals("http") && serverPort != 80) || (scheme.equals("https") && serverPort != 443)) {
            baseUrl.append(":").append(serverPort);
        }
        String resetLink = baseUrl + "/reset-password?token=" + resetTokenValue;

        // Execute the email sending process
        boolean isEmailSent = emailService.sendResetEmail(userEmail, resetLink);

        RequestDispatcher dispatcher = request.getRequestDispatcher("/WEB-INF/jsp/informations.jsp");
        if (isEmailSent) {
             request.setAttribute("title", "Réinitialisation Mot de Passe");
             request.setAttribute("titleInfo", "Un lien de réinitialisation vous a été envoyé à l'email : " + userEmail);
        } else {
             response.setStatus(HttpServletResponse.SC_INTERNAL_SERVER_ERROR);
	         request.setAttribute("title", "Réinitialisation Mot de Passe");
	         request.setAttribute("titleInfo", "Erreur durant l'envoi du lien de réinitialisation par mail à " + userEmail);
        }
        dispatcher.forward(request, response);
    }
}