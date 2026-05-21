package miage.service;

import java.io.IOException;
import java.io.InputStream;
import java.io.UnsupportedEncodingException;
import java.util.Date;
import java.util.Properties;

import org.apache.commons.validator.routines.EmailValidator;

import jakarta.mail.Authenticator;
import jakarta.mail.Message;
import jakarta.mail.MessagingException;
import jakarta.mail.PasswordAuthentication;
import jakarta.mail.Session;
import jakarta.mail.Transport;
import jakarta.mail.internet.InternetAddress;
import jakarta.mail.internet.MimeMessage;


public class EmailService {

	private Properties mailProperties;
    private final String host;
    private final String port;
    private final String senderEmail;
    private final String senderName;
    private final String senderPassword;
    private final String senderUser;
   

    public EmailService() {
        this.mailProperties = new Properties();
        
        try (InputStream input = Thread.currentThread().getContextClassLoader().getResourceAsStream("mail.properties")) {
            if (input != null) {
                mailProperties.load(input);
                System.out.println("INIT: mail.properties file load successfully.");
            } else {
                System.err.println("WARNING: mail.properties file not found.");
            }
        } catch (IOException e) {
            e.printStackTrace();
        }

        this.senderEmail = mailProperties.getProperty("mail.smtp.email");
        this.senderName = mailProperties.getProperty("mail.smtp.name");
        this.senderPassword = mailProperties.getProperty("mail.smtp.pass");
        this.senderUser = mailProperties.getProperty("mail.smtp.user");
        this.host =  mailProperties.getProperty("mail.smtp.host");
        this.port =  mailProperties.getProperty("mail.smtp.port");

        if (this.senderEmail == null || this.senderPassword == null || this.senderName == null || this.senderUser == null
        		|| this.host == null || this.port == null) {
            System.err.println("CRITICAL: variable mail.smtp.email or mail.smtp.name or mail.smtp.pass or mail.smtp.user "
            		+ "or mail.smtp.port or mail.smtp.host is missing !");
        } else {
            System.out.println("INIT:  Sender configured -> " + this.senderEmail);
        }
    }
    
    public boolean sendJustificatifValidationMail(String toEmail, String prenomEtudiant,
                                                   boolean valide, String commentaire) {
        String subject = valide ? "Votre justificatif a été validé" : "Votre justificatif a été refusé";
        String color  = valide ? "#155724" : "#721c24";
        String status = valide ? "validé" : "refusé";
        String extra  = (!valide && commentaire != null && !commentaire.isEmpty())
                ? "<p><strong>Motif :</strong> " + commentaire + "</p>" : "";
        String body = "<html><body style=\"font-family:Arial,sans-serif;color:#333\">"
                + "<h2>Justificatif " + status + "</h2>"
                + "<p>Bonjour " + prenomEtudiant + ",</p>"
                + "<p>Votre justificatif a été <span style=\"color:" + color + ";font-weight:bold\">"
                + status + "</span> par la scolarité.</p>"
                + extra
                + "<p>Connectez-vous pour consulter le détail.</p>"
                + "</body></html>";
        return sendEmail(toEmail, subject, body);
    }

    public boolean sendDemandeNotifMail(String toEmail, String prenomEnseignant,
                                         String prenomEtudiant, String nomEtudiant,
                                         String nomSeance, String dateSeance, String motif) {
        String subject = "Demande d'absence — " + prenomEtudiant + " " + nomEtudiant;
        String body = "<html><body style=\"font-family:Arial,sans-serif;color:#333\">"
                + "<h2>Demande d'absence</h2>"
                + "<p>Bonjour " + prenomEnseignant + ",</p>"
                + "<p>L'étudiant(e) <strong>" + prenomEtudiant + " " + nomEtudiant
                + "</strong> vous informe de son absence prévue à :</p>"
                + "<ul><li><strong>Séance :</strong> " + nomSeance + "</li>"
                + "<li><strong>Date :</strong> " + dateSeance + "</li>"
                + "<li><strong>Motif :</strong> " + motif + "</li></ul>"
                + "<p>Cette demande est en cours de validation par la scolarité.</p>"
                + "</body></html>";
        return sendEmail(toEmail, subject, body);
    }

    public boolean sendResetEmail(String toEmail, String resetLink) {
        String subject = "Réinitialisation du mot de passe";
        String body = buildResetEmailBody(resetLink);
        return sendEmail(toEmail, subject, body);
    }
    
    public boolean sendDemandeStudentJustificatif(String fromEmail, String fromName, String toEmail, String nomCours, 
    		String date, String heureDeb, String heureFin) {
		String subject = "Absence à justifier";
		String body = "<html><body style=\"font-family:Arial,sans-serif;color:#333\">"
		+ "<h2>Absence à justifier</h2>"
		+ "<p>Bonjour</p>" 
		+ "<p>Vous avez été déclaré absent(e) pour le cours " + nomCours 
		+ " du " + date + " de " + heureDeb + " à " + heureFin + ".</p>"
		+ "<p>Veuillez déposer un justificatif dans votre espace étudiant.</p>"
		+ "<p>Cordialement,</p>"
		+ "<p>Le Service de Scolarite</p>"
		+ "</body></html>";
		return sendEmail(this.senderEmail, fromName, toEmail, subject, body);
		//TODO: uncomment when the email exists
		// return sendEmail(fromEmail, fromName, toEmail, subject, body);
	}
    
    public boolean sendNotificationScolariteJustificatif(String fromEmail, String toEmail) {
		String subject = "Justificatif d'absence à vérifier";
		String body = "<html><body style=\"font-family:Arial,sans-serif;color:#333\">"
		+ "<h2>Justificatif d'absence à vérifier</h2>"
		+ "<p>Vous avez un nouveau justificatif d'absence à vérifier."
		+ "<p>Veuillez vous connecter à votre espace.</p>"
		+ "</body></html>";
		return sendEmail(this.senderEmail, "noreply", this.senderEmail, subject, body);
		//TODO: uncomment when the email exists
		// return sendEmail(fromEmail, "noreply", toEmail, subject, body);
	}
    
    private Session buildSession() {
    	// Create an authenticated session using our properties and environment variables
        Session session = Session.getInstance(this.mailProperties, new Authenticator() {
            @Override
            protected PasswordAuthentication getPasswordAuthentication() {
                return new PasswordAuthentication(senderUser, senderPassword);
            }
        });
		return session;
    }
    
    private boolean sendEmail(String fromEmail, String fromName, String to,String subject, String htmlBody) {
        Session session = buildSession();

        try {
            MimeMessage message = new MimeMessage(session);
            message.setFrom(new InternetAddress(fromEmail, fromName));
            message.setRecipients(Message.RecipientType.TO, InternetAddress.parse(to));
            message.setSubject(subject, "UTF-8");
            message.setSentDate(new Date());
            message.setContent(htmlBody, "text/html; charset=UTF-8");

            Transport.send(message);
            
            return true;

        } catch (MessagingException | UnsupportedEncodingException e) {
            //throw new RuntimeException("Email sending error : " + to, e);
        	e.printStackTrace();
            return false;
        }
    }
    
    private boolean sendEmail(String to, String subject, String htmlBody) {
        Session session = buildSession();

        try {
            MimeMessage message = new MimeMessage(session);
            message.setFrom(new InternetAddress(this.senderEmail, this.senderName));
            message.setRecipients(Message.RecipientType.TO, InternetAddress.parse(to));
            message.setSubject(subject, "UTF-8");
            message.setSentDate(new Date());
            message.setContent(htmlBody, "text/html; charset=UTF-8");

            Transport.send(message);
            
            return true;

        } catch (MessagingException | UnsupportedEncodingException e) {
            //throw new RuntimeException("Email sending error : " + to, e);
        	e.printStackTrace();
            return false;
        }
    }

    private String buildResetEmailBody(String resetLink) {
        return "<html>" +
               "<body style=\"font-family: Arial, sans-serif; color: #333;\">" +
                   "<h2>Réinitialisation de votre mot de passe</h2>" +
                   "<p>Vous avez demandé à réinitialiser votre mot de passe.</p>" +
                   "<p>Cliquez sur le bouton ci-dessous (lien valable <strong>1 heure</strong>) :</p>" +
                   "<a href=\"" + resetLink + "\"" +
                      " style=\"display:inline-block; padding:12px 24px; background:#4F46E5;" +
                              " color:#fff; text-decoration:none; border-radius:6px;\">" +
                       "Réinitialiser mon mot de passe" +
                   "</a>" +
                   "<p style=\"margin-top:20px; font-size:12px; color:#888;\">" +
                       "Si vous n'êtes pas à l'origine de cette demande, ignorez cet email.<br>" +
                       "Ce lien expirera automatiquement dans 1 heure." +
                   "</p>" +
               "</body>" +
               "</html>";
    }
    
    public static boolean isAValidEmail(String email) {
    	return EmailValidator.getInstance()
    	      .isValid(email);

    }
}