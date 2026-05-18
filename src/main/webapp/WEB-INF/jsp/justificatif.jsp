<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html lang="fr">
<head>
    <meta charset="UTF-8">
    <title>Mes absences — Justificatifs</title>
</head>
<body style="padding: 24px;">
    <nav>
        <a href="${pageContext.request.contextPath}/home">← Accueil</a>
    </nav>

    <h2>Mes absences et justificatifs</h2>

    <c:choose>
        <c:when test="${empty presences}">
            <p>Aucune absence enregistrée.</p>
        </c:when>
        <c:otherwise>
            <table border="1" cellpadding="8">
                <thead>
                    <tr>
                        <th>Séance</th>
                        <th>Date</th>
                        <th>Statut</th>
                        <th>Annotation enseignant</th>
                        <th>Justificatif</th>
                    </tr>
                </thead>
                <tbody>
                    <c:forEach var="p" items="${presences}">
                        <tr>
                            <td>${p.seance.nomSeance}</td>
                            <td>${p.seance.heureDebut}</td>
                            <td>
                                <c:choose>
                                    <c:when test="${p.statut == 'PRESENT'}">
                                        <span style="color: green;">Présent</span>
                                    </c:when>
                                    <c:when test="${p.statut == 'EN_RETARD'}">
                                        <span style="color: orange;">En retard</span>
                                    </c:when>
                                    <c:otherwise>
                                        <span style="color: red;">Absent</span>
                                    </c:otherwise>
                                </c:choose>
                            </td>
                            <td>${not empty p.annotation ? p.annotation : '—'}</td>
                            <td>
                                <c:choose>
                                    <%-- Justificatif déjà déposé --%>
                                    <c:when test="${p.justificatif != null}">
                                        <c:choose>
                                            <c:when test="${p.justificatif.validation == 'EN_COURS_DE_VALIDATION'}">
                                                <span style="color: orange;">⏳ En cours de validation</span><br/>
                                                <small>${p.justificatif.nomFichier}</small>
                                            </c:when>
                                            <c:when test="${p.justificatif.validation == 'VALIDE'}">
                                                <span style="color: green;">✓ Validé</span><br/>
                                                <small>${p.justificatif.nomFichier}</small>
                                            </c:when>
                                            <c:otherwise>
                                                <%-- Refusé : permettre le renvoi --%>
                                                <span style="color: red;">✗ Refusé</span><br/>
                                                <small>${p.justificatif.nomFichier}</small><br/>
                                                <form method="post"
                                                      action="${pageContext.request.contextPath}/justificatif"
                                                      enctype="multipart/form-data" style="margin-top: 4px;">
                                                    <input type="hidden" name="idPresence" value="${p.idPresence}"/>
                                                    <input type="file" name="fichierPdf" accept=".pdf" required/>
                                                    <button type="submit">Renvoyer</button>
                                                </form>
                                            </c:otherwise>
                                        </c:choose>
                                    </c:when>
                                    <%-- Absent ou en retard sans justificatif : proposer le dépôt --%>
                                    <c:when test="${p.statut == 'ABSENT' || p.statut == 'EN_RETARD'}">
                                        <form method="post"
                                              action="${pageContext.request.contextPath}/justificatif"
                                              enctype="multipart/form-data">
                                            <input type="hidden" name="idPresence" value="${p.idPresence}"/>
                                            <input type="file" name="fichierPdf" accept=".pdf" required/>
                                            <button type="submit">Déposer un justificatif</button>
                                        </form>
                                    </c:when>
                                    <c:otherwise>—</c:otherwise>
                                </c:choose>
                            </td>
                        </tr>
                    </c:forEach>
                </tbody>
            </table>
        </c:otherwise>
    </c:choose>
</body>
</html>
