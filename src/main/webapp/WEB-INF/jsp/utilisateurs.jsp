<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html lang="fr">
<head>
    <meta charset="UTF-8">
    <title>Gestion des utilisateurs</title>
</head>
<body style="padding: 24px;">
    <nav>
        <a href="${pageContext.request.contextPath}/home">← Accueil</a> |
        <a href="${pageContext.request.contextPath}/classes">Classes</a> |
        <a href="${pageContext.request.contextPath}/groupes">Groupes</a> |
        <a href="${pageContext.request.contextPath}/seances">Séances</a>
    </nav>

    <h2>Gestion des utilisateurs</h2>

    <h3>Nouvel utilisateur</h3>
    <form method="post" action="${pageContext.request.contextPath}/utilisateurs">
        <input type="hidden" name="action" value="create"/>
        <table>
            <tr>
                <td><label>Prénom</label></td>
                <td><input type="text" name="prenom" required/></td>
            </tr>
            <tr>
                <td><label>Nom</label></td>
                <td><input type="text" name="nom" required/></td>
            </tr>
            <tr>
                <td><label>Email</label></td>
                <td><input type="email" name="mail" required/></td>
            </tr>
            <tr>
                <td><label>Mot de passe</label></td>
                <td><input type="password" name="mdp" placeholder="changeme si vide"/></td>
            </tr>
            <tr>
                <td><label>Date de naissance</label></td>
                <td><input type="date" name="dateNaissance"/></td>
            </tr>
            <tr>
                <td><label>Rôle</label></td>
                <td>
                    <select name="role">
                        <option value="">— Aucun —</option>
                        <c:forEach var="r" items="${roles}">
                            <option value="${r}">${r}</option>
                        </c:forEach>
                    </select>
                </td>
            </tr>
            <tr>
                <td></td>
                <td><button type="submit">Créer</button></td>
            </tr>
        </table>
    </form>

    <h3>Utilisateurs existants (${utilisateurs.size()})</h3>
    <table border="1" cellpadding="8">
        <thead>
            <tr>
                <th>ID</th><th>Prénom</th><th>Nom</th><th>Email</th>
                <th>Rôle</th><th>Naissance</th><th>Modifier</th><th>Supprimer</th>
            </tr>
        </thead>
        <tbody>
            <c:forEach var="u" items="${utilisateurs}">
                <tr>
                    <td>${u.id}</td>
                    <td>${u.prenom}</td>
                    <td>${u.nom}</td>
                    <td>${u.mail}</td>
                    <td>${empty u.role ? '—' : u.role}</td>
                    <td>${empty u.dateNaissance ? '—' : u.dateNaissance}</td>
                    <td>
                        <form method="post" action="${pageContext.request.contextPath}/utilisateurs"
                              style="display:inline;" onsubmit="return validateEdit(this)">
                            <input type="hidden" name="action" value="edit"/>
                            <input type="hidden" name="id" value="${u.id}"/>
                            <input type="text"  name="prenom" value="${u.prenom}" size="8" required/>
                            <input type="text"  name="nom"    value="${u.nom}"    size="8" required/>
                            <input type="email" name="mail"   value="${u.mail}"   size="14" required/>
                            <select name="role">
                                <option value="">— Aucun —</option>
                                <c:forEach var="r" items="${roles}">
                                    <option value="${r}" ${u.role == r ? 'selected' : ''}>${r}</option>
                                </c:forEach>
                            </select>
                            <input type="password" name="mdp" placeholder="nouveau mdp" size="10"/>
                            <button type="submit">Enregistrer</button>
                        </form>
                    </td>
                    <td>
                        <form method="post" action="${pageContext.request.contextPath}/utilisateurs">
                            <input type="hidden" name="action" value="delete"/>
                            <input type="hidden" name="id" value="${u.id}"/>
                            <button type="submit" onclick="return confirm('Supprimer ${u.prenom} ${u.nom} ?')">Supprimer</button>
                        </form>
                    </td>
                </tr>
            </c:forEach>
            <c:if test="${empty utilisateurs}">
                <tr><td colspan="8">Aucun utilisateur.</td></tr>
            </c:if>
        </tbody>
    </table>
</body>
</html>
