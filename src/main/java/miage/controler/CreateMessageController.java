package miage.controler;

import java.io.IOException;
import java.util.List;
import javax.servlet.RequestDispatcher;
import javax.servlet.ServletException;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import miage.dao.TestTableDao;
import miage.metier.TestTable;

public class CreateMessageController extends HttpServlet {

    private final TestTableDao dao = new TestTableDao();

    @Override
    public void init() throws ServletException {
        // Seed initial data on first load (hbm2ddl.auto=create resets on each start)
        dao.create(new TestTable("valeur_1"));
        dao.create(new TestTable("valeur_2"));
        dao.create(new TestTable("valeur_3"));
    }

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        List<TestTable> items = dao.list();
        System.out.println("----- TestTable CRUD -----");
        items.forEach(System.out::println);

        request.setAttribute("items", items);
        RequestDispatcher dispatcher = request.getRequestDispatcher("/WEB-INF/jsp/index.jsp");
        dispatcher.forward(request, response);
    }
}
