package miage.controler;

import java.io.IOException;
import java.sql.Date;

import javax.servlet.RequestDispatcher;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import miage.dao.UserDao;
import miage.metier.User;

@WebServlet(
		name = "UserRegistration", 
		urlPatterns = "/registration")
public class UserRegistrationController extends HttpServlet {

	 private final UserDao userDao = new UserDao();
	 
	 @Override
	protected void 
	doGet(HttpServletRequest request, HttpServletResponse response) 
			throws ServletException, IOException {

		RequestDispatcher dispatcher = request.getRequestDispatcher("/WEB-INF/jsp/createUserForm.jsp");
		dispatcher.forward(request, response);
	}
 
	@Override
	protected void 
	doPost(HttpServletRequest request, HttpServletResponse response) 
			throws ServletException, IOException {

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
		userDao.create(user);
      
        response.sendRedirect(request.getContextPath() + "/home");
	}
}
