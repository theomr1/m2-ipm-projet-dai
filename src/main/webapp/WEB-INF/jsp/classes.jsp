<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html lang="fr">
<head>
    <meta charset="UTF-8">
    <title>Gestion des classes</title>
    <style>
        body { font-family: Arial, sans-serif; max-width: 700px; margin: 40px auto; }
        table { width: 100%; border-collapse: collapse; margin-top: 20px; }
        th, td { border: 1px solid #ccc; padding: 8px 12px; text-align: left; }
        th { background: #f0f0f0; }
        input[type=text] { padding: 6px; width: 220px; }
        button { padding: 6px 12px; cursor: pointer; }
        .add-form { margin-top: 20px; display: flex; gap: 8px; align-items: center; }
        a { color: #333; }
    </style>
</head>
<body>
    <h2>Gestion des classes</h2>
    <a href="${pageContext.request.contextPath}/home">← Accueil</a>

    <c:if test="${not readOnly}">
    <form method="post" action="${pageContext.request.contextPath}/classes" class="add-form">
        <input type="hidden" name="action" value="create"/>
        <input type="text" name="nomClasse" placeholder="Nom de la classe" required/>
        <button type="submit">Créer</button>
    </form>
    </c:if>

    <table>
        <tr><th>Nom</th><th>Élèves</th><th></th><c:if test="${not readOnly}"><th></th></c:if></tr>
        <c:forEach var="cl" items="${classes}">
            <tr>
                <td>${cl.nomClasse}</td>
                <td>${cl.eleves.size()}</td>
                <td>
                    <a href="${pageContext.request.contextPath}/classe?idClasse=${cl.idClasse}">Gérer les élèves →</a>
                </td>
                <c:if test="${not readOnly}">
                <td>
                    <form method="post" action="${pageContext.request.contextPath}/classes">
                        <input type="hidden" name="action" value="delete"/>
                        <input type="hidden" name="id" value="${cl.idClasse}"/>
                        <button type="submit">Supprimer</button>
                    </form>
                </td>
                </c:if>
            </tr>
        </c:forEach>
    </table>
</body>
</html>
