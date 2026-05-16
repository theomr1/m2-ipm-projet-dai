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

@WebServlet(
		name = "UserRegistration", 
		urlPatterns = "/registration")
public class UserRegistrationController extends HttpServlet {
	private final String REGISTRATION_FORM = "/WEB-INF/jsp/createUserForm.jsp";
	private final UserDao userDao = new UserDao();
	 
	 @Override
	protected void 
	doGet(HttpServletRequest request, HttpServletResponse response) 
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
	protected void 
	doPost(HttpServletRequest request, HttpServletResponse response) 
			throws ServletException, IOException {
		HttpSession s = request.getSession(true);
		
		String prenom = request.getParameter("prenom");
		String nom = request.getParameter("nom");
		String email = request.getParameter("email");
		String dateN = request.getParameter("birthdate");
		String picture = request.getParameter("picture");
		String pwd = request.getParameter("pwd");
		
		// Convert String to Date
		Date realDateN = Date.valueOf(dateN);
		
		// Create User
		User user = new User(prenom, nom, email, picture, pwd, realDateN);
		User existingUser = userDao.getByEmail(email);
		
		if (existingUser != null) {
			// the user exists, don't create it
		} else {
			userDao.create(user);
			s.setAttribute("user", user);
		}

        response.sendRedirect(request.getContextPath() + "/home");
	}
}
