package miage.controler;

import java.io.IOException;

import javax.servlet.RequestDispatcher;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import miage.dao.TestHibernate;

@WebServlet(
		name = "create-message",
		urlPatterns = "/create-message")
public class CreateMessageController extends HttpServlet {

	@Override
	public void init() throws ServletException {
		// Initialise les données de test au premier chargement du servlet
		// (nécessaire car hbm2ddl.auto=create recrée les tables à chaque démarrage)
		TestHibernate.createEmployes();
	}

	@Override
	protected void
	doGet(HttpServletRequest request, HttpServletResponse response)
			throws ServletException, IOException {

		System.out.println("----- before test hiber -----");
		TestHibernate.loadEmploye(1);
		System.out.println("----- after test hiber -----");

		RequestDispatcher dispatcher = request.getRequestDispatcher("/WEB-INF/jsp/index.jsp");
		dispatcher.forward(request, response);
	}
}