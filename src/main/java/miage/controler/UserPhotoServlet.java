package miage.controler;

import java.io.IOException;
import java.io.OutputStream;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

import miage.dao.UserDao;
import miage.metier.User;

@WebServlet(
		name = "UserPhotoServlet",
		urlPatterns = "/userPhoto")
public class UserPhotoServlet extends HttpServlet {
	
	private final UserDao userDao = new UserDao();
	
	@Override
	protected void doGet(HttpServletRequest request, HttpServletResponse response) 
			throws ServletException, IOException {
	
		User user = null;
		
		String idUser = request.getParameter("idUser");
		if (idUser != null) {
			user = userDao.getUser(Integer.parseInt(idUser));
		} else {
			HttpSession session = request.getSession();
			user = (User) session.getAttribute("user");
		}
		
		if (user != null && user.getPhoto() != null && user.getPhoto().length > 0) {
			response.setContentType("image/jpeg");
			response.setContentLength(user.getPhoto().length);
			
			try (OutputStream out = response.getOutputStream()) {
				out.write(user.getPhoto());
				out.flush();
			}
		} else {
			response.sendError(HttpServletResponse.SC_NOT_FOUND, "Photo non disponible");
		}
	}
}
