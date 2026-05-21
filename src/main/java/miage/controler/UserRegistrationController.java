package miage.controler;

import java.awt.Graphics2D;
import java.awt.image.BufferedImage;
import java.io.ByteArrayInputStream;
import java.io.ByteArrayOutputStream;
import java.io.IOException;
import java.io.InputStream;
import java.sql.Date;
import java.time.LocalDate;
import java.time.format.DateTimeParseException;

import javax.imageio.ImageIO;
import javax.servlet.RequestDispatcher;
import javax.servlet.ServletException;
import javax.servlet.annotation.MultipartConfig;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;
import javax.servlet.http.Part;

import miage.dao.UserDao;
import miage.metier.User;
import miage.service.EmailService;

@WebServlet(
		name = "UserRegistration", 
		urlPatterns = "/registration")
@MultipartConfig(maxFileSize = 16177215)
public class UserRegistrationController extends HttpServlet {
	private final String REGISTRATION_FORM = "/WEB-INF/jsp/createUserForm.jsp";
	private final UserDao userDao = new UserDao();
	 
	@Override
	protected void doGet(HttpServletRequest request, HttpServletResponse response) 
			throws ServletException, IOException {
		HttpSession s = request.getSession(true);
		User u = (User) s.getAttribute("user");
		
		if (u == null) {
			RequestDispatcher dispatcher = request.getRequestDispatcher(REGISTRATION_FORM);
			dispatcher.forward(request, response);
		} else {
			response.sendRedirect(request.getContextPath() + "/home");
		}
	}
 
	@Override
	protected void doPost(HttpServletRequest request, HttpServletResponse response) 
			throws ServletException, IOException {
		String wrongMessage = "";
		
		HttpSession s = request.getSession(true);
		
		String prenom = request.getParameter("prenom");
		String nom = request.getParameter("nom");
		String email = request.getParameter("email");
		String dateStr = request.getParameter("birthdate");
		String pwd = request.getParameter("pwd");
		
		// Récupérer et compresser image
		byte[] picture = null;
		Part filePart = request.getPart("picture");
		if (filePart != null && filePart.getSize() > 0) {
			InputStream fileStream = filePart.getInputStream();
			byte[] originalPicture = new byte[(int) filePart.getSize()];
			fileStream.read(originalPicture);
			fileStream.close();
			picture = compressImage(originalPicture);
		}
		
	
		/* Check the dateNaissance field */

		if (dateStr == null || dateStr.trim().isEmpty()) {
			wrongMessage = "La date est invalide.";
	    }
		Date realDateN = null;
		try {
			// Convert String to Date
			LocalDate birthDate = LocalDate.parse(dateStr);
	        LocalDate today = LocalDate.now();

	        if (birthDate.isAfter(today)) {
	        	wrongMessage = "La date est invalide.";
	        } else {
	        	realDateN = Date.valueOf(dateStr);
	        }
	    } catch (DateTimeParseException e) {
	    	wrongMessage = "La date est invalide.";
	    }
		
		
		User existingUser = userDao.getByEmail(email);
		
		if (pwd.length() < 8) {
			wrongMessage = "Le mot de passe doit faire 8 caractères !";
		}
		
		if (!EmailService.isAValidEmail(email)) {
			wrongMessage = "L'email est invalide !";
		}
		
		if (existingUser != null) {
			wrongMessage = "L'utilisateur existe déjà !";
		}
		
		
		if (!wrongMessage.isEmpty()) {			
			s.setAttribute("error_msg", wrongMessage);
			request.getRequestDispatcher(REGISTRATION_FORM).forward(request, response);
			return;
		}
		
		// Create User
		User user = new User(prenom, nom, email, picture, pwd, realDateN);
		userDao.create(user);
		s.setAttribute("user", user);
		response.sendRedirect(request.getContextPath() + "/home");
	}
	
	private byte[] compressImage(byte[] imageData) {
		try {
			BufferedImage img = ImageIO.read(new ByteArrayInputStream(imageData));
			if (img == null) return imageData;

			// Center-crop to the largest square, then scale to 150×150
			int w = img.getWidth(), h = img.getHeight();
			int side = Math.min(w, h);
			int x0 = (w - side) / 2, y0 = (h - side) / 2;
			BufferedImage cropped = img.getSubimage(x0, y0, side, side);

			BufferedImage resized = new BufferedImage(150, 150, BufferedImage.TYPE_INT_RGB);
			Graphics2D g2d = resized.createGraphics();
			g2d.setRenderingHint(java.awt.RenderingHints.KEY_INTERPOLATION,
					java.awt.RenderingHints.VALUE_INTERPOLATION_BICUBIC);
			g2d.drawImage(cropped, 0, 0, 150, 150, null);
			g2d.dispose();
			
			ByteArrayOutputStream output = new ByteArrayOutputStream();
			javax.imageio.ImageWriter writer = javax.imageio.ImageIO.getImageWritersByFormatName("jpg").next();
			javax.imageio.ImageWriteParam writeParam = writer.getDefaultWriteParam();
			writeParam.setCompressionMode(javax.imageio.ImageWriteParam.MODE_EXPLICIT);
			writeParam.setCompressionQuality(0.90f);
			
			writer.setOutput(javax.imageio.ImageIO.createImageOutputStream(output));
			writer.write(null, new javax.imageio.IIOImage(resized, null, null), writeParam);
			writer.dispose();
			
			return output.toByteArray();
		} catch (Exception e) {
			return imageData;
		}
	}
}