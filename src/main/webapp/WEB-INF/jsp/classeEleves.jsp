<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html lang="fr">
<head>
    <meta charset="UTF-8">
    <title>Élèves de la classe</title>
    <style>
        body { font-family: Arial, sans-serif; max-width: 700px; margin: 40px auto; }
        table { width: 100%; border-collapse: collapse; margin-top: 20px; }
        th, td { border: 1px solid #ccc; padding: 8px 12px; text-align: left; }
        th { background: #f0f0f0; }
        button { padding: 5px 10px; cursor: pointer; }
        .badge { padding: 3px 8px; border-radius: 4px; font-size: 0.85em; }
        .in { background: #d4edda; color: #155724; }
        .out { background: #f8d7da; color: #721c24; }
        a { color: #333; }
    </style>
</head>
<body>
    <h2>Classe : ${classe.nomClasse}</h2>
    <a href="${pageContext.request.contextPath}/classes">← Retour aux classes</a>

    <table>
        <tr><th>ID</th><th>Prénom</th><th>Nom</th><th>Mail</th><th>Statut</th><th>Action</th></tr>
        <c:forEach var="u" items="${allUsers}">
            <tr>
                <td>${u.id}</td>
                <td>${u.prenom}</td>
                <td>${u.nom}</td>
                <td>${u.mail}</td>
                <td>
                    <c:choose>
                        <c:when test="${eleveIds.contains(u.id)}">
                            <span class="badge in">Dans la classe</span>
                        </c:when>
                        <c:otherwise>
                            <span class="badge out">Non inscrit</span>
                        </c:otherwise>
                    </c:choose>
                </td>
                <td>
                    <c:choose>
                        <c:when test="${eleveIds.contains(u.id)}">
                            <form method="post" action="${pageContext.request.contextPath}/classe-eleves">
                                <input type="hidden" name="action" value="remove"/>
                                <input type="hidden" name="idClasse" value="${classe.idClasse}"/>
                                <input type="hidden" name="idUser" value="${u.id}"/>
                                <button type="submit">Retirer</button>
                            </form>
                        </c:when>
                        <c:otherwise>
                            <form method="post" action="${pageContext.request.contextPath}/classe-eleves">
                                <input type="hidden" name="action" value="add"/>
                                <input type="hidden" name="idClasse" value="${classe.idClasse}"/>
                                <input type="hidden" name="idUser" value="${u.id}"/>
                                <button type="submit">Ajouter</button>
                            </form>
                        </c:otherwise>
                    </c:choose>
                </td>
            </tr>
        </c:forEach>
    </table>
</body>
</html>
