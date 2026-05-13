package miage.controler;

import java.io.IOException;
import java.util.List;
import javax.servlet.ServletException;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import miage.dao.TestTableDao;
import miage.metier.TestTable;

public class TestController extends HttpServlet {

    private final TestTableDao dao = new TestTableDao();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        List<TestTable> items = dao.list();
        request.setAttribute("items", items);
        request.getRequestDispatcher("/WEB-INF/jsp/test.jsp").forward(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        String action = request.getParameter("action");

        if ("create".equals(action)) {
            String val = request.getParameter("testAttribute");
            dao.create(new TestTable(val));

        } else if ("update".equals(action)) {
            int id = Integer.parseInt(request.getParameter("id"));
            String val = request.getParameter("testAttribute");
            TestTable obj = dao.read(id);
            if (obj != null) {
                obj.setTestAttribute(val);
                dao.update(obj);
            }

        } else if ("delete".equals(action)) {
            int id = Integer.parseInt(request.getParameter("id"));
            dao.delete(id);
        }

        response.sendRedirect(request.getContextPath() + "/test");
    }
}
