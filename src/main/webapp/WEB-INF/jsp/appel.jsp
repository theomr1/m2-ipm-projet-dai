<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html lang="fr">
<head>
    <meta charset="UTF-8">
    <title>Appel — ${seance.nomSeance}</title>
</head>
<body style="padding:24px; font-family:Arial,sans-serif;">
    <nav>
        <a href="${pageContext.request.contextPath}/home?noredirect=true">← Accueil</a> |
        <a href="${pageContext.request.contextPath}/seances">← Séances</a>
    </nav>

    <h2>Appel — ${seance.nomSeance}</h2>
    <p>
        <strong>Début :</strong> ${seance.heureDebut} &nbsp;&nbsp;
        <strong>Fin :</strong> ${seance.heureFin}
    </p>

    <c:if test="${seance.appelFait}">
        <p style="color:green; font-weight:bold;">✓ Appel déjà effectué — vous pouvez modifier ci-dessous.</p>
    </c:if>

    <c:choose>
        <c:when test="${empty etudiants}">
            <p>Aucun étudiant inscrit dans les classes de cette séance.</p>
        </c:when>
        <c:otherwise>
            <form method="post" action="${pageContext.request.contextPath}/appel">
                <input type="hidden" name="idSeance" value="${seance.idSeance}"/>

                <%-- ── Section ABJ : absences justifiées déclarées ── --%>
                <c:if test="${not empty declarationMap}">
                    <h3>Absences justifiées (ABJ)</h3>
                    <p style="color:#555; font-size:0.9em;">
                        Ces étudiants ont une absence déclarée et validée couvrant cette séance.
                        Leur statut ABJ est enregistré automatiquement.
                    </p>
                    <table border="1" cellpadding="8">
                        <thead>
                            <tr><th>Étudiant</th><th>Statut</th><th>Motif déclaré</th><th>Période</th></tr>
                        </thead>
                        <tbody>
                            <c:forEach var="e" items="${etudiants}">
                                <c:set var="decl" value="${declarationMap[e.id]}"/>
                                <c:if test="${not empty decl}">
                                    <%-- Inputs cachés : soumet automatiquement ABSENT pour cet étudiant --%>
                                    <input type="hidden" name="idEtudiant"        value="${e.id}"/>
                                    <input type="hidden" name="statut_${e.id}"    value="ABSENT"/>
                                    <input type="hidden" name="annotation_${e.id}" value="ABJ"/>
                                    <tr style="background:#f0fff4;">
                                        <td><strong>${e.prenom} ${e.nom}</strong></td>
                                        <td><strong style="color:#155724;">ABJ</strong></td>
                                        <td>${not empty decl.commentaire ? decl.commentaire : '—'}</td>
                                        <td style="font-size:0.85em;">${decl.dateDebut} → ${decl.dateFin}</td>
                                    </tr>
                                </c:if>
                            </c:forEach>
                        </tbody>
                    </table>
                    <br/>
                </c:if>

                <%-- ── Section appel normal ── --%>
                <h3>Appel</h3>
                <table border="1" cellpadding="8">
                    <thead>
                        <tr><th>Étudiant</th><th>Statut</th><th>Annotation</th></tr>
                    </thead>
                    <tbody>
                        <c:forEach var="e" items="${etudiants}">
                            <c:set var="decl" value="${declarationMap[e.id]}"/>
                            <c:if test="${empty decl}">
                                <c:set var="p" value="${presenceMap[e.id]}"/>
                                <input type="hidden" name="idEtudiant" value="${e.id}"/>
                                <tr>
                                    <td>${e.prenom} ${e.nom}</td>
                                    <td>
                                        <label>
                                            <input type="radio" name="statut_${e.id}" value="PRESENT"
                                                   ${(p == null or p.statut == 'PRESENT') ? 'checked' : ''}/>
                                            Présent
                                        </label>
                                        &nbsp;
                                        <label>
                                            <input type="radio" name="statut_${e.id}" value="EN_RETARD"
                                                   ${(p != null and p.statut == 'EN_RETARD') ? 'checked' : ''}/>
                                            En retard
                                        </label>
                                        &nbsp;
                                        <label>
                                            <input type="radio" name="statut_${e.id}" value="ABSENT"
                                                   ${(p != null and p.statut == 'ABSENT') ? 'checked' : ''}/>
                                            Absent
                                        </label>
                                    </td>
                                    <td>
                                        <input type="text" name="annotation_${e.id}"
                                               value="${p != null ? p.annotation : ''}"
                                               placeholder="Commentaire (optionnel)"
                                               style="width:260px;"/>
                                    </td>
                                </tr>
                            </c:if>
                        </c:forEach>
                    </tbody>
                </table>

                <p><button type="submit">Valider l'appel</button></p>
            </form>
        </c:otherwise>
    </c:choose>
</body>
</html>
