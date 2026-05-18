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
		name = "UserDeconnection", 
		urlPatterns = "/deconnection")

public class UserDeconnectionController extends HttpServlet {	
	 
	 @Override
	protected void doGet(HttpServletRequest request, HttpServletResponse response) 
			throws ServletException, IOException {
		 
		 HttpSession s = request.getSession(false);
		 
		 if (s != null) {
			 s.invalidate();
		 }
		 
		 response.sendRedirect(request.getContextPath()+"/home");
		 
	 }
 
	@Override
	protected void doPost(HttpServletRequest request, HttpServletResponse response) 
			throws ServletException, IOException {
		
		doGet(request,response);
		
	}
	
}
