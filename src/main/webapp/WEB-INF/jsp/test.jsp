<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>CRUD - TestTable</title>
    <style>
        body { font-family: Arial, sans-serif; max-width: 700px; margin: 40px auto; }
        table { width: 100%; border-collapse: collapse; margin-top: 20px; }
        th, td { border: 1px solid #ccc; padding: 8px 12px; text-align: left; }
        th { background: #f0f0f0; }
        input[type=text] { padding: 6px; width: 200px; }
        button { padding: 6px 12px; cursor: pointer; }
        .add-form { margin-top: 20px; display: flex; gap: 8px; }
    </style>
</head>
<body>
    <h2>CRUD - TestTable</h2>

    <!-- ADD -->
    <form method="post" action="${pageContext.request.contextPath}/test" class="add-form">
        <input type="hidden" name="action" value="create"/>
        <input type="text" name="testAttribute" placeholder="Nouvelle valeur" required/>
        <button type="submit">Ajouter</button>
    </form>

    <!-- LIST -->
    <table>
        <tr><th>ID</th><th>testAttribute</th><th>Actions</th></tr>
        <c:forEach var="item" items="${items}">
            <tr>
                <td>${item.id}</td>
                <td>
                    <form method="post" action="${pageContext.request.contextPath}/test" style="display:flex;gap:6px;">
                        <input type="hidden" name="action" value="update"/>
                        <input type="hidden" name="id" value="${item.id}"/>
                        <input type="text" name="testAttribute" value="${item.testAttribute}"/>
                        <button type="submit">Modifier</button>
                    </form>
                </td>
                <td>
                    <form method="post" action="${pageContext.request.contextPath}/test">
                        <input type="hidden" name="action" value="delete"/>
                        <input type="hidden" name="id" value="${item.id}"/>
                        <button type="submit">Supprimer</button>
                    </form>
                </td>
            </tr>
        </c:forEach>
    </table>
</body>
</html>
