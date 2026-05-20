<%@ page contentType="text/html;charset=UTF-8" language="java" %>
    <%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
        <!DOCTYPE html>
        <html lang="fr">

        <head>
            <meta charset="UTF-8" />
            <title>Scolarité MIAGE</title>
        </head>

        <body style="padding:24px; font-family:Arial,sans-serif; max-width:900px;">

            <c:choose>

                <%-- ═══════════════════════════════════════════════════════════════════ Non connecté
                    ═══════════════════════════════════════════════════════════════════ --%>
                    <c:when test="${empty sessionScope.user}">
                        <h1>Scolarité MIAGE</h1>
                        <p>Connectez-vous pour accéder à la plateforme.</p>
                        <ul>
                            <li><a href="${pageContext.request.contextPath}/connection">Se connecter</a></li>
                            <li><a href="${pageContext.request.contextPath}/registration">S'inscrire</a></li>
                        </ul>
                    </c:when>

                    <%-- ═══════════════════════════════════════════════════════════════════ Connecté — en-tête commun
                        ═══════════════════════════════════════════════════════════════════ --%>
                        <c:otherwise>
                            <h1>Scolarité MIAGE</h1>

                            <p>
                                Bonjour, <strong>${sessionScope.user.prenom} ${sessionScope.user.nom}</strong>
                                <c:if test="${not empty sessionScope.user.role}"> —
                                    <em>${sessionScope.user.role.name}</em>
                                </c:if>
                                &nbsp;|&nbsp; <a href="${pageContext.request.contextPath}/profil">Profil</a>
                                &nbsp;|&nbsp; <a href="${pageContext.request.contextPath}/deconnection">Déconnexion</a>
                            </p>

                            <%-- ── Navigation selon le rôle ───────────────────────────────── --%>
                                <nav
                                    style="margin-bottom:16px; padding:8px 0; border-top:1px solid #ddd; border-bottom:1px solid #ddd;">
                                    <a href="${pageContext.request.contextPath}/calendrier">Calendrier</a>

                                    <c:choose>
                                        <c:when test="${roleName == 'ADMIN'}">
                                            | <a href="${pageContext.request.contextPath}/seances">Séances</a>
                                            | <a href="${pageContext.request.contextPath}/classes">Classes</a>
                                            | <a href="${pageContext.request.contextPath}/groupes">Groupes</a>
                                            | <a href="${pageContext.request.contextPath}/utilisateurs">Utilisateurs</a>
                                            | <a
                                                href="${pageContext.request.contextPath}/gestion-justificatifs">Justificatifs</a>
                                        </c:when>
                                        <c:when test="${roleName == 'SCOLARITE'}">
                                            | <a href="${pageContext.request.contextPath}/gestion-justificatifs">Justificatifs</a>
                                            | <a href="${pageContext.request.contextPath}/scolarite/listing-pdf?year=<%= java.time.LocalDateTime.now().getYear() %>&amp;month=<%= java.time.LocalDateTime.now().getMonthValue() %>">Listing FCV2A</a>
                                        </c:when>
                                        <c:when test="${roleName == 'ENSEIGNANT'}">
                                            | <a href="${pageContext.request.contextPath}/seances">Mes séances</a>
                                        </c:when>
                                        <c:when test="${roleName == 'ELEVEFI' or roleName == 'ELEVEFA'}">
                                            | <a href="${pageContext.request.contextPath}/justificatif">Mes absences</a>
                                        </c:when>
                                    </c:choose>
                                </nav>

                                <%-- ════════════════════════════════════════════════════════════════ Dashboard ADMIN
                                    ════════════════════════════════════════════════════════════════ --%>
                                    <c:if test="${roleName == 'ADMIN'}">
                                        <h2>Tableau de bord</h2>
                                        <table border="1" cellpadding="10">
                                            <tr>
                                                <td>Utilisateurs</td>
                                                <td><strong>${nbUsers}</strong></td>
                                                <td><a href="${pageContext.request.contextPath}/utilisateurs">Gérer
                                                        →</a></td>
                                            </tr>
                                            <tr>
                                                <td>Séances</td>
                                                <td><strong>${nbSeances}</strong></td>
                                                <td><a href="${pageContext.request.contextPath}/seances">Gérer →</a>
                                                </td>
                                            </tr>
                                            <tr>
                                                <td>Justificatifs en attente</td>
                                                <td><strong>${nbJustifEnAttente}</strong></td>
                                                <td><a
                                                        href="${pageContext.request.contextPath}/gestion-justificatifs?filtre=en_cours">Traiter
                                                        →</a></td>
                                            </tr>
                                            <tr>
                                                <td>Déclarations en attente</td>
                                                <td><strong>${nbDeclEnAttente}</strong></td>
                                                <td><a href="${pageContext.request.contextPath}/gestion-justificatifs">Voir
                                                        →</a></td>
                                            </tr>
                                        </table>
                                    </c:if>

                                    <%-- ════════════════════════════════════════════════════════════════ Dashboard
                                        SCOLARITE ════════════════════════════════════════════════════════════════ --%>
                                        <c:if test="${roleName == 'SCOLARITE'}">
                                            <h2>Tableau de bord</h2>
                                            <table border="1" cellpadding="10">
                                                <tr>
                                                    <td>Justificatifs en attente de validation</td>
                                                    <td><strong>${nbJustifEnAttente}</strong></td>
                                                    <td><a
                                                            href="${pageContext.request.contextPath}/gestion-justificatifs?filtre=en_cours">Traiter
                                                            →</a></td>
                                                </tr>
                                                <tr>
                                                    <td>Demandes d'absence en attente</td>
                                                    <td><strong>${nbDeclEnAttente}</strong></td>
                                                    <td><a
                                                            href="${pageContext.request.contextPath}/gestion-justificatifs">Voir
                                                            →</a></td>
                                                </tr>
                                                <tr>
                                                    <td colspan="3"><a
                                                            href="${pageContext.request.contextPath}/scolarite/listing">Générer
                                                            un listing de présence PDF personnalisé</a></td>
                                                </tr>
                                            </table>
                                            <p style="margin-top:12px;">
                                                <a href="${pageContext.request.contextPath}/calendrier">Voir le
                                                    calendrier des séances</a>
                                            </p>
                                        </c:if>

                                        <%-- ════════════════════════════════════════════════════════════════ Dashboard
                                            ENSEIGNANT ════════════════════════════════════════════════════════════════
                                            --%>
                                            <c:if test="${roleName == 'ENSEIGNANT'}">
                                                <h2>Mes séances</h2>

                                                <c:if test="${not empty appelAFaire}">
                                                    <h3>Appel en attente (${appelAFaire.size()} séance(s))</h3>
                                                    <table border="1" cellpadding="8">
                                                        <thead>
                                                            <tr>
                                                                <th>Séance</th>
                                                                <th>Date</th>
                                                                <th></th>
                                                            </tr>
                                                        </thead>
                                                        <tbody>
                                                            <c:forEach var="s" items="${appelAFaire}">
                                                                <tr>
                                                                    <td>${s.cours == null ? '' : s.cours.nomCours}</td>
                                                                    <td>${s.heureDebut}</td>
                                                                    <td><a
                                                                            href="${pageContext.request.contextPath}/appel?idSeance=${s.idSeance}">Faire
                                                                            l'appel →</a></td>
                                                                </tr>
                                                            </c:forEach>
                                                        </tbody>
                                                    </table>
                                                </c:if>

                                                <h3>Séances à venir</h3>
                                                <c:choose>
                                                    <c:when test="${empty seancesAVenir}">
                                                        <p>Aucune séance à venir.</p>
                                                    </c:when>
                                                    <c:otherwise>
                                                        <table border="1" cellpadding="8">
                                                            <thead>
                                                                <tr>
                                                                    <th>Séance</th>
                                                                    <th>Début</th>
                                                                    <th>Fin</th>
                                                                </tr>
                                                            </thead>
                                                            <tbody>
                                                                <c:forEach var="s" items="${seancesAVenir}">
                                                                    <tr>
                                                                        <td>${s.cours == null ? '' : s.cours.nomCours}</td>
                                                                        <td>${s.heureDebut}</td>
                                                                        <td>${s.heureFin}</td>
                                                                    </tr>
                                                                </c:forEach>
                                                            </tbody>
                                                        </table>
                                                    </c:otherwise>
                                                </c:choose>
                                                <p><a href="${pageContext.request.contextPath}/seances">Toutes mes
                                                        séances →</a></p>
                                                <p><a
                                                        href="${pageContext.request.contextPath}/enseignant/statistiques-absences">Consulter
                                                        le taux d'absences des étudiants</a></p>
                                            </c:if>

                                            <%-- ════════════════════════════════════════════════════════════════
                                                Dashboard ÉLÈVE (ELEVEFI / ELEVEFA)
                                                ════════════════════════════════════════════════════════════════ --%>
                                                <c:if test="${roleName == 'ELEVEFI' or roleName == 'ELEVEFA'}">
                                                    <h2>Mes absences</h2>

                                                    <table border="1" cellpadding="10">
                                                        <tr>
                                                            <td>Absences enregistrées</td>
                                                            <td><strong>${nbAbsent}</strong></td>
                                                        </tr>
                                                        <tr>
                                                            <td>Retards enregistrés</td>
                                                            <td><strong>${nbEnRetard}</strong></td>
                                                        </tr>
                                                        <tr>
                                                            <td>Justificatifs en attente de validation</td>
                                                            <td><strong>${nbJustifEnAttente}</strong></td>
                                                        </tr>
                                                        <tr>
                                                            <td>Justificatifs validés</td>
                                                            <td><strong>${nbJustifValide}</strong></td>
                                                        </tr>
                                                        <tr>
                                                            <td>Justificatifs refusés</td>
                                                            <td><strong>${nbJustifRefuse}</strong></td>
                                                        </tr>
                                                        <tr>
                                                            <td>Demandes d'absence en attente</td>
                                                            <td><strong>${nbDeclEnAttente}</strong></td>
                                                        </tr>
                                                    </table>

                                                    <p style="margin-top:12px;">
                                                        <a href="${pageContext.request.contextPath}/justificatif">Gérer
                                                            mes absences et demandes →</a>
                                                        &nbsp;|&nbsp;
                                                        <a href="${pageContext.request.contextPath}/calendrier">Voir le
                                                            calendrier →</a>
                                                    </p>
                                                </c:if>

                        </c:otherwise>
            </c:choose>

        </body>

        </html>
