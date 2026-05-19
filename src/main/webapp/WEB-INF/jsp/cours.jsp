<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/functions" prefix="fn" %>
<!DOCTYPE html>
<html lang="fr">
<head>
    <meta charset="UTF-8">
    <title>Gestion des cours</title>
    <style>
        details > summary { cursor: pointer; user-select: none; }
        details[open] > summary { font-weight: bold; }
        .seances-list { margin: 6px 0 0 16px; padding: 0; list-style: disc; }
        .seances-list li { padding: 2px 0; font-size: 0.92em; color: #333; }
        .btn-edit-toggle { background: none; border: none; cursor: pointer; color: #2980b9; text-decoration: underline; font-size: 0.95em; }
        .edit-form { display: none; margin-top: 4px; }
        .edit-form.active { display: flex; gap: 6px; align-items: center; }
        .edit-form input[type=text] { padding: 3px 6px; font-size: 0.95em; border: 1px solid #aaa; border-radius: 3px; }
        .edit-form button { padding: 3px 10px; font-size: 0.9em; border-radius: 3px; cursor: pointer; }
        tr.inactif td { opacity: 0.55; }
    </style>
</head>
<body style="padding: 24px;">

    <nav>
        <a href="${pageContext.request.contextPath}/home">← Accueil</a> |
        <a href="${pageContext.request.contextPath}/classes">Classes</a> |
        <a href="${pageContext.request.contextPath}/groupes">Groupes</a> |
        <a href="${pageContext.request.contextPath}/utilisateurs">Utilisateurs</a> |
        <a href="${pageContext.request.contextPath}/seances">Séances</a>
    </nav>

    <h2>Gestion des cours</h2>

    <%-- ===== Formulaire de création ===== --%>
    <form method="post" action="${pageContext.request.contextPath}/cours">
        <input type="hidden" name="action" value="create"/>
        <p>
            <label>Nom du cours<br/>
                <input type="text" name="nomCours" placeholder="ex: Algorithmique" required/>
            </label>
            &nbsp;
            <button type="submit">Ajouter le cours</button>
        </p>
    </form>

    <%-- ===== Tableau des cours ===== --%>
    <h3>Cours existants</h3>
    <table border="1" cellpadding="8">
        <thead>
            <tr>
                <th>Nom du cours</th>
                <th>Séances associées</th>
                <th>Statut</th>
            </tr>
        </thead>
        <tbody>
            <c:forEach var="c" items="${cours}">
                <tr class="${c.actif ? '' : 'inactif'}">

                    <%-- ===== Nom + formulaire de modification inline ===== --%>
                    <td>
                        <span id="label-${c.idCours}">${c.nomCours}</span>
                        <br/>
                        <button class="btn-edit-toggle" onclick="toggleEdit(${c.idCours})">✏ Modifier</button>

                        <form method="post" action="${pageContext.request.contextPath}/cours"
                              class="edit-form" id="edit-form-${c.idCours}">
                            <input type="hidden" name="action"  value="update"/>
                            <input type="hidden" name="idCours" value="${c.idCours}"/>
                            <input type="text"   name="nomCours" value="${c.nomCours}" required/>
                            <button type="submit">Valider</button>
                            <button type="button" onclick="toggleEdit(${c.idCours})">Annuler</button>
                        </form>
                    </td>

                    <%-- ===== Liste déroulante des séances ===== --%>
                    <td>
                        <c:choose>
                            <c:when test="${not empty c.seances}">
                                <details>
                                    <summary>${fn:length(c.seances)} séance(s) — cliquer pour afficher</summary>
                                    <ul class="seances-list">
                                        <c:forEach var="s" items="${c.seances}">
                                            <li>
                                                <strong>${s.nomSeance}</strong>
                                                — ${s.heureDebut} → ${s.heureFin}
                                                <c:if test="${not empty s.enseignant}">
                                                    (${s.enseignant.prenom} ${s.enseignant.nom})
                                                </c:if>
                                            </li>
                                        </c:forEach>
                                    </ul>
                                </details>
                            </c:when>
                            <c:otherwise>
                                <em style="color: #999;">Aucune séance</em>
                            </c:otherwise>
                        </c:choose>
                    </td>

                    <%-- ===== Activation / Désactivation ===== --%>
                    <td>
                        <c:choose>
                            <c:when test="${c.actif}">
                                <span style="color: green;">✔ Actif</span>
                                &nbsp;
                                <form method="post" action="${pageContext.request.contextPath}/cours" style="display:inline;">
                                    <input type="hidden" name="action"  value="desactiver"/>
                                    <input type="hidden" name="idCours" value="${c.idCours}"/>
                                    <button type="submit" style="color: #c0392b; cursor: pointer;">Désactiver</button>
                                </form>
                            </c:when>
                            <c:otherwise>
                                <span style="color: #999;">✘ Inactif</span>
                                &nbsp;
                                <form method="post" action="${pageContext.request.contextPath}/cours" style="display:inline;">
                                    <input type="hidden" name="action"  value="activer"/>
                                    <input type="hidden" name="idCours" value="${c.idCours}"/>
                                    <button type="submit" style="color: green; cursor: pointer;">Activer</button>
                                </form>
                            </c:otherwise>
                        </c:choose>
                    </td>

                </tr>
            </c:forEach>
            <c:if test="${empty cours}">
                <tr><td colspan="3">Aucun cours créé.</td></tr>
            </c:if>
        </tbody>
    </table>

    <script>
        function toggleEdit(id) {
            var form = document.getElementById('edit-form-' + id);
            form.classList.toggle('active');
        }
    </script>
</body>
</html>
