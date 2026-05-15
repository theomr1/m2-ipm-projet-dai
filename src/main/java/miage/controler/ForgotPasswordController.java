package miage.controler;

import java.io.IOException;
import java.io.InputStream;
import java.io.UnsupportedEncodingException;
import java.util.Date;
import java.util.Properties;
import java.util.UUID;

import javax.servlet.RequestDispatcher;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import jakarta.mail.Authenticator;
import jakarta.mail.Message;
import jakarta.mail.MessagingException;
import jakarta.mail.PasswordAuthentication;
import jakarta.mail.Session;
import jakarta.mail.Transport;
import jakarta.mail.internet.InternetAddress;
import jakarta.mail.internet.MimeMessage;



@WebServlet(
		name = "ForgotPassword", 
		urlPatterns = "/forgot-password")
public class ForgotPasswordController extends HttpServlet {

    private Properties mailProperties;
    private String senderEmail;
    private String senderName;
    private String senderPassword;
    private String senderUser;

    @Override
    public void init() throws ServletException {
        this.mailProperties = new Properties();
        
        try (InputStream input = Thread.currentThread().getContextClassLoader().getResourceAsStream("mail.properties")) {
            if (input != null) {
                this.mailProperties.load(input);
                System.out.println("INIT: Fichier mail.properties chargé avec succès.");
            } else {
                System.err.println("WARNING: Le fichier mail.properties est introuvable.");
            }
        } catch (IOException e) {
            e.printStackTrace();
        }

        this.senderEmail = mailProperties.getProperty("mail.smtp.email");
        this.senderName = mailProperties.getProperty("mail.smtp.name");
        this.senderPassword = mailProperties.getProperty("mail.smtp.pass");
        this.senderUser = mailProperties.getProperty("mail.smtp.user");

        if (this.senderEmail == null || this.senderPassword == null || this.senderName == null) {
            System.err.println("CRITICAL: Variables d'environnement SMTP_EMAIL ou SMTP_PASSWORD manquantes !");
        } else {
            System.out.println("INIT: Compte expéditeur configuré -> " + this.senderEmail);
        }
    }
    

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
        
        // Prevent execution if secrets are missing
        if (this.senderPassword == null) {
            response.setStatus(HttpServletResponse.SC_INTERNAL_SERVER_ERROR);
            response.getWriter().write("Server misconfiguration. Cannot process request.");
            return;
        }

        // Retrieve the email to send the link
        String userEmail = request.getParameter("email");
        
        if (userEmail == null || userEmail.trim().isEmpty()) {
            response.setStatus(HttpServletResponse.SC_BAD_REQUEST);
            response.getWriter().write("Error: Email address is required.");
            return;
        }

        // Generate a secure reset token
        String resetToken = UUID.randomUUID().toString();
        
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
        String resetLink = baseUrl + "/reset-password?token=" + resetToken;

        // Execute the email sending process
        boolean isEmailSent = sendPasswordResetEmail(userEmail, resetLink);

        if (isEmailSent) {
            response.getWriter().write("Success: A password reset link has been sent to your email.");
        } else {
            response.setStatus(HttpServletResponse.SC_INTERNAL_SERVER_ERROR);
            response.getWriter().write("Error: Failed to send the email. Please try again later.");
        }
    }

    private boolean sendPasswordResetEmail(String recipientEmail, String resetLink) throws UnsupportedEncodingException {
        
        // Create an authenticated session using our properties and environment variables
        Session session = Session.getInstance(this.mailProperties, new Authenticator() {
            @Override
            protected PasswordAuthentication getPasswordAuthentication() {
                return new PasswordAuthentication(senderUser, senderPassword);
            }
        });


        try {
        	// Build the MimeMessage
            Message message = new MimeMessage(session);
            
            message.setFrom(new InternetAddress(this.senderEmail, this.senderName));
            InternetAddress[] toAddresses = { new InternetAddress(recipientEmail) };
            message.setRecipients(Message.RecipientType.TO, toAddresses);
            message.setSubject("Password Reset Request");
            message.setSentDate(new Date());
            
            // Define the email body
            String emailContent = "Hello,\n\n"
                    + "You recently requested to reset your password. Click the link below to proceed:\n"
                    + resetLink + "\n\n"
                    + "If you did not request this change, please ignore this email.\n\n"
                    + "Best regards,\nSecurity Team";
            message.setText(emailContent);
       
             // sends the e-mail
             Transport.send(message);
             
            return true;

        } catch (MessagingException e) {
            // Always log the exception stack trace to debug network or authentication issues
            e.printStackTrace();
            return false;
        }
    }
}