<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html lang="fr">
<head>
    <meta charset="UTF-8">
    <title>Gestion des séances</title>
    <style>
        body { font-family: Arial, sans-serif; max-width: 900px; margin: 40px auto; }
        table { width: 100%; border-collapse: collapse; margin-top: 20px; }
        th, td { border: 1px solid #ccc; padding: 8px 12px; text-align: left; }
        th { background: #f0f0f0; }
        input[type=text], input[type=datetime-local], select { padding: 6px; }
        button { padding: 6px 12px; cursor: pointer; }
        .create-form { margin-top: 20px; display: grid; grid-template-columns: 1fr 1fr; gap: 10px; max-width: 600px; }
        .create-form label { font-weight: bold; }
        .create-form .full { grid-column: 1 / -1; }
        a { color: #333; }
    </style>
</head>
<body>
    <h2>Gestion des séances</h2>
    <a href="${pageContext.request.contextPath}/home">← Accueil</a>
    <a href="${pageContext.request.contextPath}/classes" style="margin-left:16px;">Gérer les classes</a>

    <form method="post" action="${pageContext.request.contextPath}/seances" class="create-form">
        <input type="hidden" name="action" value="create"/>

        <div>
            <label>Nom de la séance</label><br/>
            <input type="text" name="nomSeance" placeholder="ex: Mathématiques TD" required style="width:100%;"/>
        </div>

        <div>
            <label>Classe</label><br/>
            <select name="idClasse" style="width:100%;">
                <option value="">— Aucune —</option>
                <c:forEach var="cl" items="${classes}">
                    <option value="${cl.idClasse}">${cl.nomClasse}</option>
                </c:forEach>
            </select>
        </div>

        <div>
            <label>Heure de début</label><br/>
            <input type="datetime-local" name="heureDebut" required style="width:100%;"/>
        </div>

        <div>
            <label>Heure de fin</label><br/>
            <input type="datetime-local" name="heureFin" required style="width:100%;"/>
        </div>

        <div class="full">
            <label>Enseignant</label><br/>
            <select name="idEnseignant" style="width:50%;">
                <option value="">— Aucun —</option>
                <c:forEach var="u" items="${utilisateurs}">
                    <option value="${u.id}">${u.prenom} ${u.nom}</option>
                </c:forEach>
            </select>
        </div>

        <div class="full">
            <button type="submit">Créer la séance</button>
        </div>
    </form>

    <table>
        <tr>
            <th>ID</th><th>Nom</th><th>Début</th><th>Fin</th>
            <th>Enseignant</th><th>Classe</th><th>Appel fait</th><th>Supprimer</th>
        </tr>
        <c:forEach var="s" items="${seances}">
            <tr>
                <td>${s.idSeance}</td>
                <td>${s.nomSeance}</td>
                <td>${s.heureDebut}</td>
                <td>${s.heureFin}</td>
                <td>
                    <c:choose>
                        <c:when test="${not empty s.enseignant}">${s.enseignant.prenom} ${s.enseignant.nom}</c:when>
                        <c:otherwise>—</c:otherwise>
                    </c:choose>
                </td>
                <td>
                    <c:choose>
                        <c:when test="${not empty s.classe}">${s.classe.nomClasse}</c:when>
                        <c:otherwise>—</c:otherwise>
                    </c:choose>
                </td>
                <td>${s.appelFait ? 'Oui' : 'Non'}</td>
                <td>
                    <form method="post" action="${pageContext.request.contextPath}/seances">
                        <input type="hidden" name="action" value="delete"/>
                        <input type="hidden" name="id" value="${s.idSeance}"/>
                        <button type="submit">Supprimer</button>
                    </form>
                </td>
            </tr>
        </c:forEach>
    </table>
</body>
</html>
