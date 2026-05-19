<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html lang="fr">
<head>
    <meta charset="UTF-8">
    <title>Gestion des groupes de TD</title>
    <style>
        body { font-family: Arial, sans-serif; max-width: 800px; margin: 40px auto; }
        table { width: 100%; border-collapse: collapse; margin-top: 20px; }
        th, td { border: 1px solid #ccc; padding: 8px 12px; text-align: left; }
        th { background: #f0f0f0; }
        input[type=text], select { padding: 6px; }
        button { padding: 6px 12px; cursor: pointer; }
        .add-form { margin-top: 20px; display: flex; gap: 8px; align-items: center; flex-wrap: wrap; }
        a { color: #333; margin-right: 12px; }
    </style>
</head>
<body>
    <h2>Gestion des groupes de TD</h2>
    <a href="${pageContext.request.contextPath}/home">← Accueil</a>
    <a href="${pageContext.request.contextPath}/classes">Gérer les classes</a>

    <c:if test="${not readOnly}">
    <form method="post" action="${pageContext.request.contextPath}/groupes" class="add-form">
        <input type="hidden" name="action" value="create"/>
        <input type="text" name="nomGroupe" placeholder="Nom du groupe (ex: TD1)" required/>
        <select name="idClasse" required>
            <option value="">— Choisir une classe —</option>
            <c:forEach var="cl" items="${classes}">
                <option value="${cl.idClasse}">${cl.nomClasse}</option>
            </c:forEach>
        </select>
        <button type="submit">Créer</button>
    </form>
    </c:if>

    <table>
        <tr><th>Nom</th><th>Classe</th><th>Élèves</th>
            <c:if test="${not readOnly}"><th>Renommer</th></c:if>
            <th>Élèves</th>
            <c:if test="${not readOnly}"><th>Supprimer</th></c:if>
        </tr>
        <c:forEach var="g" items="${groupes}">
            <tr>
                <td>${g.nomGroupe}</td>
                <td>${g.classe.nomClasse}</td>
                <td>${g.eleves.size()}</td>
                <c:if test="${not readOnly}">
                <td>
                    <form method="post" action="${pageContext.request.contextPath}/groupes" style="display:flex;gap:6px;">
                        <input type="hidden" name="action" value="update"/>
                        <input type="hidden" name="id" value="${g.idGroupe}"/>
                        <input type="text" name="nomGroupe" value="${g.nomGroupe}" required style="width:120px;"/>
                        <button type="submit">Modifier</button>
                    </form>
                </td>
                </c:if>
                <td>
                    <a href="${pageContext.request.contextPath}/groupe-eleves?idGroupe=${g.idGroupe}">Gérer</a>
                </td>
                <c:if test="${not readOnly}">
                <td>
                    <form method="post" action="${pageContext.request.contextPath}/groupes">
                        <input type="hidden" name="action" value="delete"/>
                        <input type="hidden" name="id" value="${g.idGroupe}"/>
                        <button type="submit">Supprimer</button>
                    </form>
                </td>
                </c:if>
            </tr>
        </c:forEach>
    </table>
</body>
</html>
