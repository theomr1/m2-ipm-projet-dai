<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html lang="fr">
<head>
    <meta charset="UTF-8">
    <title>Gestion des séances</title>
</head>
<body style="padding: 24px;">
    <nav>
        <a href="${pageContext.request.contextPath}/home">← Accueil</a> |
        <a href="${pageContext.request.contextPath}/classes">Classes</a> |
        <a href="${pageContext.request.contextPath}/groupes">Groupes</a> |
        <a href="${pageContext.request.contextPath}/utilisateurs">Utilisateurs</a>
    </nav>

    <h2>Gestion des séances</h2>

    <c:if test="${not readOnly}">
    <form method="post" action="${pageContext.request.contextPath}/seances">
        <input type="hidden" name="action" value="create"/>

        <p>
            <label>Nom de la séance<br/>
            <input type="text" name="nomSeance" placeholder="ex: Mathématiques TD" required/></label>
        </p>
        <p>
            <label>Heure de début<br/>
            <input type="datetime-local" name="heureDebut" required/></label>
            &nbsp;&nbsp;
            <label>Heure de fin<br/>
            <input type="datetime-local" name="heureFin" required/></label>
        </p>
        <p>
            <label>Enseignant<br/>
            <select name="idEnseignant">
                <option value="">— Aucun —</option>
                <c:forEach var="u" items="${utilisateurs}">
                    <option value="${u.id}">${u.prenom} ${u.nom}</option>
                </c:forEach>
            </select></label>
        </p>
        <p>
            <label>Cours<br/>
            <select name="idCours">
                <option value="">— Aucun —</option>
                <c:forEach var="c" items="${cours}">
                    <option value="${c.idCours}">${c.nomCours}</option>
                </c:forEach>
            </select></label>
        </p>

        <fieldset style="padding: 12px;">
            <legend>Classes</legend>
            <c:forEach var="cl" items="${classes}">
                <label style="padding-right: 16px;">
                    <input type="checkbox" name="idClasses" value="${cl.idClasse}"
                           data-classe-id="${cl.idClasse}" class="classe-cb" onchange="syncGroupes()"/>
                    ${cl.nomClasse}
                </label>
            </c:forEach>
            <c:if test="${empty classes}">Aucune classe disponible.</c:if>
        </fieldset>

        <fieldset style="padding: 12px; margin-top: 8px;">
            <legend>Groupes <small>(filtrés par classe sélectionnée)</small></legend>
            <c:forEach var="g" items="${groupes}">
                <label style="padding-right: 16px;" class="groupe-item" data-classe-id="${g.classe.idClasse}">
                    <input type="checkbox" name="idGroupes" value="${g.idGroupe}"
                           data-classe-id="${g.classe.idClasse}" class="groupe-cb" onchange="syncClasses(this)"/>
                    ${g.nomGroupe} <small>(${g.classe.nomClasse})</small>
                </label>
            </c:forEach>
            <c:if test="${empty groupes}">Aucun groupe disponible.</c:if>
            <br/><small>Sélectionner un groupe associe automatiquement sa classe.</small>
        </fieldset>

        <p><button type="submit">Créer la séance</button></p>
    </form>
    </c:if>

    <h3>Séances existantes</h3>
    <table border="1" cellpadding="8">
        <thead>
            <tr>
                <th>Nom</th><th>Cours</th><th>Début</th><th>Fin</th><th>Enseignant</th>
                <th>Classes</th><th>Groupes</th><th>Appel</th><th></th>
            </tr>
        </thead>
        <tbody>
            <c:forEach var="s" items="${seances}">
                <tr>
                    <td>${s.nomSeance}</td>
                    <td>
                        <c:choose>
                            <c:when test="${not empty s.cours}">${s.cours.nomCours}</c:when>
                            <c:otherwise>—</c:otherwise>
                        </c:choose>
                    </td>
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
                            <c:when test="${not empty s.classes}">
                                <c:forEach var="cl" items="${s.classes}" varStatus="st">
                                    ${cl.nomClasse}<c:if test="${!st.last}">, </c:if>
                                </c:forEach>
                            </c:when>
                            <c:otherwise>—</c:otherwise>
                        </c:choose>
                    </td>
                    <td>
                        <c:choose>
                            <c:when test="${not empty s.groupes}">
                                <c:forEach var="g" items="${s.groupes}" varStatus="st">
                                    ${g.nomGroupe}<c:if test="${!st.last}">, </c:if>
                                </c:forEach>
                            </c:when>
                            <c:otherwise>—</c:otherwise>
                        </c:choose>
                    </td>
                    <td>
                        <c:choose>
                            <c:when test="${s.appelFait}">
                                <span style="color: green;">✓ Fait</span>
                            </c:when>
                            <c:otherwise>
                                <span style="color: gray;">Non</span>
                            </c:otherwise>
                        </c:choose>
                    </td>
                    <td>
                        <a href="${pageContext.request.contextPath}/appel?idSeance=${s.idSeance}">
                            ${s.appelFait ? 'Modifier l\'appel' : 'Faire l\'appel'}
                        </a>
                        <c:if test="${not readOnly}">
                        &nbsp;
                        <form method="post" action="${pageContext.request.contextPath}/seances" style="display:inline;">
                            <input type="hidden" name="action" value="delete"/>
                            <input type="hidden" name="id" value="${s.idSeance}"/>
                            <button type="submit">Supprimer</button>
                        </form>
                        </c:if>
                    </td>
                </tr>
            </c:forEach>
            <c:if test="${empty seances}">
                <tr><td colspan="9">Aucune séance créée.</td></tr>
            </c:if>
        </tbody>
    </table>

    <script>
        function getSelectedClasseIds() {
            return Array.from(document.querySelectorAll('.classe-cb:checked'))
                        .map(cb => cb.dataset.classeId);
        }

        function syncGroupes() {
            const selected = getSelectedClasseIds();
            document.querySelectorAll('.groupe-item').forEach(item => {
                item.style.opacity = (selected.length === 0 || selected.includes(item.dataset.classeId)) ? '1' : '0.3';
            });
        }

        function syncClasses(groupeCb) {
            if (groupeCb.checked) {
                const cb = document.querySelector('.classe-cb[data-classe-id="' + groupeCb.dataset.classeId + '"]');
                if (cb) cb.checked = true;
                syncGroupes();
            }
        }
    </script>
</body>
</html>