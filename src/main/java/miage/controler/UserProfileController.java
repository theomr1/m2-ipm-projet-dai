package miage.controler;

import java.io.IOException;
import java.sql.Date;

import javax.servlet.RequestDispatcher;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

import miage.dao.UserDao;
import miage.metier.User;
import miage.service.EmailService;
import miage.utils.Hash;

@WebServlet(
		name = "UserProfile", 
		urlPatterns = "/profil")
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

			if (mail == null || mail.isEmpty() || !EmailService.isAValidEmail(mail)) {
				errorMessage = "L'email est invalide !";
			} else {
				User existingUser = userDao.getByEmail(mail);
				if (existingUser != null && existingUser.getId() != persistedUser.getId()) {
					errorMessage = "L'utilisateur existe déjà !";
				}
			}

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

			if (dateStr != null && !dateStr.isEmpty()) {
				persistedUser.setDateNaissance(Date.valueOf(dateStr));
			}

			if (newPassword != null && !newPassword.isEmpty()) {
				persistedUser.setMdp(Hash.hash(newPassword));
			}

			userDao.update(persistedUser);
			session.setAttribute("user", persistedUser);
		}

		response.sendRedirect(request.getContextPath() + "/profil");
	}
}
