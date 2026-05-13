<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html lang="fr">
<head>
    <meta charset="UTF-8">
    <title>${groupe.nomGroupe} — ${groupe.classe.nomClasse}</title>
    <style>
        body { font-family: Arial, sans-serif; max-width: 820px; margin: 40px auto; color: #222; }
        h2 { margin-bottom: 4px; }
        h3 { margin-top: 28px; border-bottom: 2px solid #ddd; padding-bottom: 6px; }
        a { color: #555; text-decoration: none; }
        a:hover { text-decoration: underline; }
        .back { font-size: 0.9em; color: #888; }
        .subtitle { color: #888; margin: 0 0 16px; font-size: 0.95em; }
        table { width: 100%; border-collapse: collapse; margin-top: 12px; }
        th, td { border: 1px solid #ddd; padding: 8px 12px; text-align: left; }
        th { background: #f5f5f5; font-weight: 600; }
        input[type=text] { padding: 6px 8px; border: 1px solid #ccc; border-radius: 3px; }
        button { padding: 6px 12px; cursor: pointer; border: 1px solid #bbb; border-radius: 3px; background: #fff; }
        button:hover { background: #f0f0f0; }
        button.danger { border-color: #e99; color: #c00; }
        button.danger:hover { background: #fff0f0; }
        .inline { display: flex; gap: 6px; align-items: center; }
        .badge { padding: 2px 8px; border-radius: 10px; font-size: 0.82em; font-weight: 600; }
        .in  { background: #d4edda; color: #155724; }
        .out { background: #f8d7da; color: #721c24; }
        .count { color: #888; font-size: 0.9em; }
        .note { color: #888; font-size: 0.88em; margin-top: 6px; }
    </style>
</head>
<body>

    <p class="back">
        <a href="${pageContext.request.contextPath}/classe?idClasse=${groupe.classe.idClasse}">← Retour à la classe ${groupe.classe.nomClasse}</a>
    </p>

    <!-- Group title + rename -->
    <div class="inline">
        <h2>${groupe.nomGroupe}</h2>
        <form method="post" action="${pageContext.request.contextPath}/groupe-eleves" class="inline" style="margin-left:12px;">
            <input type="hidden" name="action" value="rename"/>
            <input type="hidden" name="idGroupe" value="${groupe.idGroupe}"/>
            <input type="text" name="nomGroupe" value="${groupe.nomGroupe}" style="width:160px;" required/>
            <button type="submit">Renommer</button>
        </form>
    </div>
    <p class="subtitle">Classe : ${groupe.classe.nomClasse} &nbsp;·&nbsp; ${groupe.eleves.size()} élève(s) dans ce groupe</p>

    <h3>Élèves <span class="count">(inscrits dans la classe)</span></h3>
    <p class="note">Seuls les élèves inscrits dans la classe peuvent être ajoutés au groupe.</p>

    <c:choose>
        <c:when test="${not empty classeEleves}">
            <table>
                <tr><th>Prénom</th><th>Nom</th><th>Mail</th><th>Statut</th><th>Action</th></tr>
                <c:forEach var="u" items="${classeEleves}">
                    <tr>
                        <td>${u.prenom}</td>
                        <td>${u.nom}</td>
                        <td>${u.mail}</td>
                        <td>
                            <c:choose>
                                <c:when test="${groupeEleveIds.contains(u.id)}">
                                    <span class="badge in">Dans le groupe</span>
                                </c:when>
                                <c:otherwise>
                                    <span class="badge out">Non assigné</span>
                                </c:otherwise>
                            </c:choose>
                        </td>
                        <td>
                            <c:choose>
                                <c:when test="${groupeEleveIds.contains(u.id)}">
                                    <form method="post" action="${pageContext.request.contextPath}/groupe-eleves">
                                        <input type="hidden" name="action" value="remove"/>
                                        <input type="hidden" name="idGroupe" value="${groupe.idGroupe}"/>
                                        <input type="hidden" name="idUser" value="${u.id}"/>
                                        <button type="submit" class="danger">Retirer du groupe</button>
                                    </form>
                                </c:when>
                                <c:otherwise>
                                    <form method="post" action="${pageContext.request.contextPath}/groupe-eleves">
                                        <input type="hidden" name="action" value="add"/>
                                        <input type="hidden" name="idGroupe" value="${groupe.idGroupe}"/>
                                        <input type="hidden" name="idUser" value="${u.id}"/>
                                        <button type="submit">Ajouter au groupe</button>
                                    </form>
                                </c:otherwise>
                            </c:choose>
                        </td>
                    </tr>
                </c:forEach>
            </table>
        </c:when>
        <c:otherwise>
            <p class="count">Aucun élève inscrit dans la classe. <a href="${pageContext.request.contextPath}/classe?idClasse=${groupe.classe.idClasse}">Ajouter des élèves à la classe →</a></p>
        </c:otherwise>
    </c:choose>

</body>
</html>
