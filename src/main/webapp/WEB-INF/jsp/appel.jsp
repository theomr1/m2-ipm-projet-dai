<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib prefix="c"   uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<%@ taglib prefix="fn"  uri="http://java.sun.com/jsp/jstl/functions" %>
<!DOCTYPE html>
<html lang="fr">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Appel — ${seance.cours == null ? '' : seance.cours.nomCours}</title>
</head>
<body style="padding:24px; font-family:sans-serif;">

    <nav>
        <a href="${pageContext.request.contextPath}/home?noredirect=true">← Accueil</a> |
        <a href="${pageContext.request.contextPath}/seances">← Séances</a>
    </nav>

    <h2>Fiche d'Appel</h2>

    <%-- ── Infos séance ── --%>
    <section>
        <h3>Cours : ${seance.cours == null ? '—' : seance.cours.nomCours}</h3>
        <p>
            <c:set var="dtDebut" value="${seance.heureDebut}"/>
            <fmt:parseDate value="${dtDebut}" pattern="yyyy-MM-dd'T'HH:mm" var="parsedDebut"/>
            <strong>Date :</strong> <fmt:formatDate value="${parsedDebut}" pattern="dd/MM/yyyy"/>&nbsp;&nbsp;
            <strong>Début :</strong> <fmt:formatDate value="${parsedDebut}" pattern="HH:mm"/>
            <c:if test="${not empty seance.heureFin}">
                <c:set var="dtFin" value="${seance.heureFin}"/>
                <fmt:parseDate value="${dtFin}" pattern="yyyy-MM-dd'T'HH:mm" var="parsedFin"/>
                &nbsp;&nbsp;<strong>Fin :</strong> <fmt:formatDate value="${parsedFin}" pattern="HH:mm"/>
            </c:if>
        </p>
    </section>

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

                <%-- ══ Section ABJ ════════════════════════════════════════════ --%>
                <c:if test="${not empty declarationMap}">
                    <h3>Absences justifiées (ABJ)</h3>
                    <p style="color:#555; font-size:0.9em;">
                        Ces étudiants ont une déclaration validée couvrant cette séance.
                        Leur statut est enregistré automatiquement.
                    </p>
                    <table border="1" cellpadding="8">
                        <thead>
                            <tr>
                                <th>Photo</th><th>Étudiant</th><th>FI/FA</th>
                                <th>Statut</th><th>Motif</th><th>Période</th>
                            </tr>
                        </thead>
                        <tbody>
                            <c:forEach var="e" items="${etudiants}">
                                <c:set var="decl" value="${declarationMap[e.id]}"/>
                                <c:if test="${not empty decl}">
                                    <input type="hidden" name="idEtudiant"         value="${e.id}"/>
                                    <input type="hidden" name="statut_${e.id}"     value="ABSENT"/>
                                    <input type="hidden" name="annotation_${e.id}" value="ABJ"/>
                                    <tr style="background:#f0fff4;">
                                        <td>
                                            <%-- TODO : /userPhoto?id=${e.id} quand le servlet accepte un id --%>
                                            <span style="display:inline-block;width:32px;height:32px;border-radius:50%;
                                                  background:#ccc;text-align:center;line-height:32px;font-weight:bold;">
                                                ${fn:substring(e.prenom, 0, 1)}
                                            </span>
                                        </td>
                                        <td><strong>${e.prenom} ${e.nom}</strong></td>
                                        <td>
                                            <c:choose>
                                                <c:when test="${e.role.name == 'ELEVEFI'}">FI</c:when>
                                                <c:when test="${e.role.name == 'ELEVEFA'}">FA</c:when>
                                                <c:otherwise>—</c:otherwise>
                                            </c:choose>
                                        </td>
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

                <%-- ══ Appel normal + ponctuels ══════════════════════════════ --%>
                <h3>Appel</h3>
                <table border="1" cellpadding="8" style="border-collapse:collapse; width:100%;">
                    <thead>
                        <tr style="background:#eee;">
                            <th>Étudiant</th><th>Statut</th><th>Annotation</th><th>Action</th>
                        </tr>
                    </thead>
                    <tbody>

                        <%-- Étudiants inscrits dans la classe (hors ABJ) --%>
                        <c:forEach var="e" items="${etudiants}">
                            <c:set var="decl" value="${declarationMap[e.id]}"/>
                            <c:if test="${empty decl}">
                                <c:set var="p" value="${presenceMap[e.id]}"/>
                                <c:set var="isPonctuel" value="${p != null and p.annotation == 'changement de groupe'}"/>
                                <input type="hidden" name="idEtudiant" value="${e.id}"/>
                                <tr style="${isPonctuel ? 'background:#fff9e6;' : ''}">
                                    <td>
                                        ${e.prenom} ${e.nom}
                                        <c:if test="${isPonctuel}">
                                            <span style="background:#ffc107;font-size:11px;padding:2px 5px;
                                                  border-radius:3px;margin-left:5px;font-weight:bold;">Ponctuel</span>
                                        </c:if>
                                    </td>
                                    <td>
                                        <label><input type="radio" name="statut_${e.id}" value="PRESENT"
                                            ${(p == null or p.statut == 'PRESENT') ? 'checked' : ''}/> Présent</label>
                                        &nbsp;
                                        <label><input type="radio" name="statut_${e.id}" value="EN_RETARD"
                                            ${(p != null and p.statut == 'EN_RETARD') ? 'checked' : ''}/> En retard</label>
                                        &nbsp;
                                        <label><input type="radio" name="statut_${e.id}" value="ABSENT"
                                            ${(p != null and p.statut == 'ABSENT') ? 'checked' : ''}/> Absent</label>
                                    </td>
                                    <td>
                                        <input type="text" name="annotation_${e.id}"
                                               value="${p != null ? p.annotation : ''}"
                                               placeholder="Commentaire (optionnel)" style="width:240px;"/>
                                    </td>
                                    <td>
                                        <c:if test="${isPonctuel}">
                                            <button type="submit"
                                                    formaction="${pageContext.request.contextPath}/appel/etudiant-ponctuel?idSeance=${seance.idSeance}&amp;idEtudiant=${e.id}&amp;actionPonctuelle=retirerPonctuel"
                                                    formmethod="post"
                                                    style="background:#dc3545;color:#fff;border:none;padding:4px 10px;cursor:pointer;border-radius:3px;"
                                                    onclick="return confirm('Retirer cet étudiant ?');">
                                                Retirer
                                            </button>
                                        </c:if>
                                    </td>
                                </tr>
                            </c:if>
                        </c:forEach>

                        <%-- Étudiants ponctuels hors-classe (passés par le controller) --%>
                        <c:forEach var="e" items="${etudiantsPonctuels}">
                            <c:set var="p" value="${presenceMap[e.id]}"/>
                            <input type="hidden" name="idEtudiant" value="${e.id}"/>
                            <tr style="background:#fff9e6;">
                                <td>
                                    ${e.prenom} ${e.nom}
                                    <span style="background:#ffc107;font-size:11px;padding:2px 5px;
                                          border-radius:3px;margin-left:5px;font-weight:bold;">Ponctuel</span>
                                </td>
                                <td>
                                    <label><input type="radio" name="statut_${e.id}" value="PRESENT"
                                        ${(p == null or p.statut == 'PRESENT') ? 'checked' : ''}/> Présent</label>
                                    &nbsp;
                                    <label><input type="radio" name="statut_${e.id}" value="EN_RETARD"
                                        ${(p != null and p.statut == 'EN_RETARD') ? 'checked' : ''}/> En retard</label>
                                    &nbsp;
                                    <label><input type="radio" name="statut_${e.id}" value="ABSENT"
                                        ${(p != null and p.statut == 'ABSENT') ? 'checked' : ''}/> Absent</label>
                                </td>
                                <td>
                                    <input type="text" name="annotation_${e.id}"
                                           value="${p != null and not empty p.annotation ? p.annotation : 'changement de groupe'}"
                                           style="width:240px;"/>
                                </td>
                                <td>
                                    <button type="submit"
                                            formaction="${pageContext.request.contextPath}/appel/etudiant-ponctuel?idSeance=${seance.idSeance}&amp;idEtudiant=${e.id}&amp;actionPonctuelle=retirerPonctuel"
                                            formmethod="post"
                                            style="background:#dc3545;color:#fff;border:none;padding:4px 10px;cursor:pointer;border-radius:3px;"
                                            onclick="return confirm('Retirer cet étudiant ?');">
                                        Retirer
                                    </button>
                                </td>
                            </tr>
                        </c:forEach>

                    </tbody>
                </table>

                <p><button type="submit" style="padding:10px 20px;font-weight:bold;">Valider l'appel</button></p>
            </form>

            <%-- ══ Ajouter un étudiant ponctuellement ════════════════════════ --%>
            <hr style="margin-top:24px;"/>
            <h3>Ajouter un étudiant ponctuellement</h3>
            <c:choose>
                <c:when test="${empty etudiantsDisponibles}">
                    <p style="color:#888; font-size:0.9em;">Tous les étudiants sont déjà dans cette séance.</p>
                </c:when>
                <c:otherwise>
                    <form method="post" action="${pageContext.request.contextPath}/appel/etudiant-ponctuel"
                          style="display:flex; gap:8px; align-items:center;">
                        <input type="hidden" name="actionPonctuelle" value="ajouterPonctuel"/>
                        <input type="hidden" name="idSeance" value="${seance.idSeance}"/>
                        <select name="idEtudiant" style="padding:5px;">
                            <option value="">-- Sélectionner un étudiant --</option>
                            <c:forEach var="u" items="${etudiantsDisponibles}">
                                <option value="${u.id}">
                                    ${u.nom} ${u.prenom}
                                    (${u.role.name == 'ELEVEFI' ? 'FI' : 'FA'})
                                </option>
                            </c:forEach>
                        </select>
                        <button type="submit" style="padding:6px 14px;">Ajouter à la liste</button>
                    </form>
                </c:otherwise>
            </c:choose>

        </c:otherwise>
    </c:choose>

</body>
</html>
