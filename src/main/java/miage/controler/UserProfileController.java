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
import miage.utils.Hash;

@WebServlet(
		name = "UserProfile", 
		urlPatterns = "/profil")
@MultipartConfig(maxFileSize = 16177215)
public class UserProfileController extends HttpServlet {

	private final UserDao userDao = new UserDao();

	@Override
	protected void doGet(HttpServletRequest request, HttpServletResponse response) 
			throws ServletException, IOException {
		
		HttpSession session = request.getSession();
		User user = (User) session.getAttribute("user");
		
		if (user == null) {
			response.sendRedirect(request.getContextPath() + "/connection");
			return;
		}
		
		request.setAttribute("user", user);
		
		RequestDispatcher dispatcher = request.getRequestDispatcher("/WEB-INF/jsp/userProfile.jsp");
		dispatcher.forward(request, response);
	}

	@Override
	protected void doPost(HttpServletRequest request, HttpServletResponse response)
			throws ServletException, IOException {
		
		HttpSession session = request.getSession();
		User user = (User) session.getAttribute("user");
		
		if (user == null) {
			response.sendRedirect(request.getContextPath() + "/connection");
			return;
		}

		String action = request.getParameter("action");
		
		if ("update".equals(action)) {
			String prenom = request.getParameter("prenom");
			String nom = request.getParameter("nom");
			String mail = request.getParameter("mail");
			String dateStr = request.getParameter("dateNaissance");
			String newPassword = request.getParameter("newPassword");
			String confirmPassword = request.getParameter("confirmPassword");

			User persistedUser = userDao.getByEmail(user.getMail());
			if (persistedUser == null) {
				session.removeAttribute("user");
				response.sendRedirect(request.getContextPath() + "/connection");
				return;
			}

			String errorMessage = null;
			
			/* Check the dateNaissance field */
			if (dateStr == null || dateStr.trim().isEmpty()) {
				errorMessage = "La date est invalide.";
		    }
			try {
		        LocalDate birthDate = LocalDate.parse(dateStr);
		        LocalDate today = LocalDate.now();

		        if (birthDate.isAfter(today)) {
		        	errorMessage = "La date est invalide.";
		        }
		    } catch (DateTimeParseException e) {
		        errorMessage = "La date est invalide.";
		    }
			
			/* Check the email */
			if (mail == null || mail.isEmpty() || !EmailService.isAValidEmail(mail)) {
				errorMessage = "L'email est invalide !";
			} else {
				User existingUser = userDao.getByEmail(mail);
				if (existingUser != null && existingUser.getId() != persistedUser.getId()) {
					errorMessage = "L'utilisateur existe déjà !";
				}
			}
			
			/* Check the password */
			if (errorMessage == null && newPassword != null && !newPassword.isEmpty()) {
				if (newPassword.length() < 8) {
					errorMessage = "Le mot de passe doit faire 8 caractères !";
				} else if (confirmPassword == null || !newPassword.equals(confirmPassword)) {
					errorMessage = "Les deux mots de passe ne correspondent pas !";
				}
			}

			if (errorMessage != null) {
				request.setAttribute("user", persistedUser);
				request.setAttribute("error_msg", errorMessage);
				RequestDispatcher dispatcher = request.getRequestDispatcher("/WEB-INF/jsp/userProfile.jsp");
				dispatcher.forward(request, response);
				return;
			}

			persistedUser.setPrenom(prenom);
			persistedUser.setNom(nom);
			persistedUser.setMail(mail);

			persistedUser.setDateNaissance(Date.valueOf(dateStr));

			if (newPassword != null && !newPassword.isEmpty()) {
				persistedUser.setMdp(Hash.hash(newPassword));
			}

			try {
				Part photoPart = request.getPart("photo");
				if (photoPart != null && photoPart.getSize() > 0) {
					InputStream fileStream = photoPart.getInputStream();
					byte[] photoBytes = new byte[(int) photoPart.getSize()];
					fileStream.read(photoBytes);
					fileStream.close();
					byte[] compressedPhoto = compressImage(photoBytes);
					persistedUser.setPhoto(compressedPhoto);
				}
			} catch (Exception e) {
				
			}

			userDao.update(persistedUser);
			session.setAttribute("user", persistedUser);
		}

		response.sendRedirect(request.getContextPath() + "/profil");
	}

	private byte[] compressImage(byte[] imageData) {
		try {
			BufferedImage img = ImageIO.read(new ByteArrayInputStream(imageData));
			if (img == null) return imageData;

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
