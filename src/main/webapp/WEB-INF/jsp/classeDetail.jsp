<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html lang="fr">
<head>
    <meta charset="UTF-8">
    <title>${classe.nomClasse}</title>
    <style>
        body { font-family: Arial, sans-serif; max-width: 820px; margin: 40px auto; color: #222; }
        h2 { margin-bottom: 4px; }
        h3 { margin-top: 36px; border-bottom: 2px solid #ddd; padding-bottom: 6px; }
        a { color: #555; text-decoration: none; }
        a:hover { text-decoration: underline; }
        .back { font-size: 0.9em; color: #888; }
        table { width: 100%; border-collapse: collapse; margin-top: 12px; }
        th, td { border: 1px solid #ddd; padding: 8px 12px; text-align: left; }
        th { background: #f5f5f5; font-weight: 600; }
        input[type=text] { padding: 6px 8px; border: 1px solid #ccc; border-radius: 3px; }
        select { padding: 6px 8px; border: 1px solid #ccc; border-radius: 3px; }
        button { padding: 6px 12px; cursor: pointer; border: 1px solid #bbb; border-radius: 3px; background: #fff; }
        button:hover { background: #f0f0f0; }
        button.danger { border-color: #e99; color: #c00; }
        button.danger:hover { background: #fff0f0; }
        .inline { display: flex; gap: 6px; align-items: center; }
        .badge { padding: 2px 8px; border-radius: 10px; font-size: 0.82em; font-weight: 600; }
        .count { color: #888; font-size: 0.9em; }
        .rename-form { display: inline-flex; gap: 6px; align-items: center; margin-left: 12px; }
        .add-bar { margin-top: 14px; display: flex; gap: 8px; align-items: center; }
    </style>
</head>
<body>

    <p class="back"><a href="${pageContext.request.contextPath}/classes">← Toutes les classes</a></p>

    <!-- Class title + rename -->
    <div class="inline">
        <h2>${classe.nomClasse}</h2>
        <form method="post" action="${pageContext.request.contextPath}/classe" class="rename-form">
            <input type="hidden" name="action" value="rename-class"/>
            <input type="hidden" name="idClasse" value="${classe.idClasse}"/>
            <input type="text" name="nomClasse" value="${classe.nomClasse}" style="width:180px;" required/>
            <button type="submit">Renommer</button>
        </form>
    </div>

    <!-- ========== STUDENTS ========== -->
    <h3>Élèves <span class="count">(${classe.eleves.size()})</span></h3>

    <!-- Add student -->
    <c:choose>
        <c:when test="${not empty notEnrolled}">
            <form method="post" action="${pageContext.request.contextPath}/classe" class="add-bar">
                <input type="hidden" name="action" value="add-eleve"/>
                <input type="hidden" name="idClasse" value="${classe.idClasse}"/>
                <select name="idUser" required>
                    <option value="">— Choisir un étudiant —</option>
                    <c:forEach var="u" items="${notEnrolled}">
                        <option value="${u.id}">${u.prenom} ${u.nom} (${u.mail})</option>
                    </c:forEach>
                </select>
                <button type="submit">Ajouter à la classe</button>
            </form>
        </c:when>
        <c:otherwise>
            <p class="count">Tous les utilisateurs enregistrés sont déjà dans cette classe.</p>
        </c:otherwise>
    </c:choose>

    <!-- Enrolled students table -->
    <c:choose>
        <c:when test="${not empty classe.eleves}">
            <table>
                <tr><th>Prénom</th><th>Nom</th><th>Mail</th><th></th></tr>
                <c:forEach var="u" items="${classe.eleves}">
                    <tr>
                        <td>${u.prenom}</td>
                        <td>${u.nom}</td>
                        <td>${u.mail}</td>
                        <td>
                            <form method="post" action="${pageContext.request.contextPath}/classe">
                                <input type="hidden" name="action" value="remove-eleve"/>
                                <input type="hidden" name="idClasse" value="${classe.idClasse}"/>
                                <input type="hidden" name="idUser" value="${u.id}"/>
                                <button type="submit" class="danger">Retirer de la classe</button>
                            </form>
                        </td>
                    </tr>
                </c:forEach>
            </table>
        </c:when>
        <c:otherwise>
            <p class="count">Aucun élève dans cette classe.</p>
        </c:otherwise>
    </c:choose>

    <!-- ========== GROUPS ========== -->
    <h3>Groupes de TD <span class="count">(${groupes.size()})</span></h3>

    <!-- Create group -->
    <form method="post" action="${pageContext.request.contextPath}/classe" class="add-bar">
        <input type="hidden" name="action" value="create-groupe"/>
        <input type="hidden" name="idClasse" value="${classe.idClasse}"/>
        <input type="text" name="nomGroupe" placeholder="Nom du groupe (ex: TD1)" style="width:200px;" required/>
        <button type="submit">Créer un groupe</button>
    </form>

    <c:choose>
        <c:when test="${not empty groupes}">
            <table>
                <tr><th>Nom</th><th>Élèves</th><th>Gérer les élèves</th><th>Renommer</th><th></th></tr>
                <c:forEach var="g" items="${groupes}">
                    <tr>
                        <td>${g.nomGroupe}</td>
                        <td>${g.eleves.size()}</td>
                        <td>
                            <a href="${pageContext.request.contextPath}/groupe-eleves?idGroupe=${g.idGroupe}">Gérer les élèves →</a>
                        </td>
                        <td>
                            <form method="post" action="${pageContext.request.contextPath}/classe" class="inline">
                                <input type="hidden" name="action" value="rename-groupe"/>
                                <input type="hidden" name="idClasse" value="${classe.idClasse}"/>
                                <input type="hidden" name="idGroupe" value="${g.idGroupe}"/>
                                <input type="text" name="nomGroupe" value="${g.nomGroupe}" style="width:120px;" required/>
                                <button type="submit">OK</button>
                            </form>
                        </td>
                        <td>
                            <form method="post" action="${pageContext.request.contextPath}/classe">
                                <input type="hidden" name="action" value="delete-groupe"/>
                                <input type="hidden" name="idClasse" value="${classe.idClasse}"/>
                                <input type="hidden" name="idGroupe" value="${g.idGroupe}"/>
                                <button type="submit" class="danger">Supprimer</button>
                            </form>
                        </td>
                    </tr>
                </c:forEach>
            </table>
        </c:when>
        <c:otherwise>
            <p class="count">Aucun groupe dans cette classe.</p>
        </c:otherwise>
    </c:choose>

</body>
</html>
