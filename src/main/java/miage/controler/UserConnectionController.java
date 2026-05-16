package miage.controler;

import java.io.IOException;
import javax.servlet.RequestDispatcher;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

import miage.dao.UserDao;
import miage.metier.User;
import miage.utils.Hash;

@WebServlet(
		name = "UserConnection", 
		urlPatterns = "/connection")
public class UserConnectionController extends HttpServlet {
	private final String CONNEXION_FORM = "/WEB-INF/jsp/connectionForm.jsp";
	private final String ACCUEIL = "/WEB-INF/jsp/index.jsp";
	
	private final UserDao userDao = new UserDao();
	 
	 @Override
	protected void doGet(HttpServletRequest request, HttpServletResponse response) 
			throws ServletException, IOException {
		 HttpSession s = request.getSession(true);
		 User u = (User) s.getAttribute("user");
		 
		 if (u == null) {
			 RequestDispatcher dispatcher = request.getRequestDispatcher(CONNEXION_FORM);
			 dispatcher.forward(request, response);
		 } else {
			 response.sendRedirect(request.getContextPath() + "/home");
		 }
	}
 
	@Override
	protected void doPost(HttpServletRequest request, HttpServletResponse response) 
			throws ServletException, IOException {
		
		String email = request.getParameter("email");
		String pwd = request.getParameter("pwd");
		String wrongMessage = "Informations incorrectes : email et/ou mot de passe incorrects";
		
		String hashedPwd = Hash.hash(pwd);
		HttpSession s = request.getSession(true);
		
		User u = userDao.getByEmail(email);
		
		
		if (u == null) {
			s.setAttribute("error_msg", wrongMessage);
			request.getRequestDispatcher(CONNEXION_FORM).forward(request, response);
			return;
		} 
		
		if (!u.getMdp().equals(hashedPwd)) {
			s.setAttribute("error_msg", wrongMessage);
			request.getRequestDispatcher(CONNEXION_FORM).forward(request, response);
			return;
		} 
			
		s.removeAttribute("error_msg");
		s.setAttribute("user", u);
		
		response.sendRedirect(request.getContextPath() + "/home");
	}
}