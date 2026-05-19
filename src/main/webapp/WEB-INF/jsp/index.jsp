<%@ page contentType="text/html;charset=UTF-8" language="java" %>
    <%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
        <!DOCTYPE html>
        <html lang="fr">

        <head>
            <meta charset="UTF-8" />
            <title>Accueil — Scolarité</title>
        </head>

        <body style="padding: 24px;">
            <c:choose>
                <c:when test="${empty sessionScope.user}">
                    <h1>Scolarité MIAGE</h1>
                    <p>Connectez-vous pour accéder à la plateforme.</p>
                    <ul>
                        <li><a href="${pageContext.request.contextPath}/connection">Se connecter</a></li>
                        <li><a href="${pageContext.request.contextPath}/registration">S'inscrire</a></li>
                    </ul>
                </c:when>

                <c:otherwise>
                    <h1>Scolarité MIAGE</h1>
                    <p>
                        Bonjour, <strong>${sessionScope.user.prenom} ${sessionScope.user.nom}</strong>
                        <c:if test="${not empty sessionScope.user.role}"> — ${sessionScope.user.role}</c:if>
                        &nbsp;|&nbsp; <a href="${pageContext.request.contextPath}/profil">Profil</a>
                        &nbsp;|&nbsp; <a href="${pageContext.request.contextPath}/deconnection">Déconnexion</a>
                    </p>

                    <p>
                        <a href="${pageContext.request.contextPath}/seances">Séances</a> |
                        <a href="${pageContext.request.contextPath}/classes">Classes</a> |
                        <a href="${pageContext.request.contextPath}/groupes">Groupes</a> |

                        <c:if test="${sessionScope.user.role.getName() == 'ADMIN'}">
                            <a href="${pageContext.request.contextPath}/utilisateurs">Utilisateurs</a>
                        </c:if>

                        <c:if
                            test="${sessionScope.user.role.getName() == 'ELEVEFI' || sessionScope.user.role.getName() == 'ELEVEFA'}">
                            | <a href="${pageContext.request.contextPath}/justificatif">Mes absences</a>
                        </c:if>

                        <c:if test="${sessionScope.user.role.getName() == 'SCOLARITE'}">
                            | <a
                                href="${pageContext.request.contextPath}/scolarite/listing-pdf?year=<%= java.time.LocalDateTime.now().getYear() %>&month=<%= java.time.LocalDateTime.now().getMonthValue() %>">Listing
                                mensuel FCV2A (Mois courant)</a>
                        </c:if>
                    </p>

                    <h2>Séances (
                        <c:out value="${empty seances ? 0 : seances.size()}" />)
                    </h2>
                    <c:choose>
                        <c:when test="${empty seances}">
                            <p>Aucune séance créée.</p>
                        </c:when>
                        <c:otherwise>
                            <table border="1" cellpadding="8">
                                <thead>
                                    <tr>
                                        <th>Nom</th>
                                        <th>Début</th>
                                        <th>Enseignant</th>
                                        <th>Classes</th>
                                        <th>Groupes</th>
                                    </tr>
                                </thead>
                                <tbody>
                                    <c:forEach var="s" items="${seances}">
                                        <tr>
                                            <td>${s.nomSeance}</td>
                                            <td>${s.heureDebut}</td>
                                            <td>
                                                <c:choose>
                                                    <c:when test="${not empty s.enseignant}">${s.enseignant.prenom}
                                                        ${s.enseignant.nom}</c:when>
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
                                        </tr>
                                    </c:forEach>
                                </tbody>
                            </table>
                        </c:otherwise>
                    </c:choose>

                    <h2>Classes (
                        <c:out value="${empty classes ? 0 : classes.size()}" />)
                    </h2>
                    <c:choose>
                        <c:when test="${empty classes}">
                            <p>Aucune classe créée.</p>
                        </c:when>
                        <c:otherwise>
                            <ul>
                                <c:forEach var="cl" items="${classes}">
                                    <li><a
                                            href="${pageContext.request.contextPath}/classe?idClasse=${cl.idClasse}">${cl.nomClasse}</a>
                                        — ${cl.eleves.size()} élève(s)</li>
                                </c:forEach>
                            </ul>
                        </c:otherwise>
                    </c:choose>

                    <h2>Groupes (
                        <c:out value="${empty groupes ? 0 : groupes.size()}" />)
                    </h2>
                    <c:choose>
                        <c:when test="${empty groupes}">
                            <p>Aucun groupe créé.</p>
                        </c:when>
                        <c:otherwise>
                            <ul>
                                <c:forEach var="g" items="${groupes}">
                                    <li>
                                        ${g.nomGroupe}
                                        <c:if test="${not empty g.classe}"> (${g.classe.nomClasse})</c:if>
                                        — ${g.eleves.size()} élève(s)
                                    </li>
                                </c:forEach>
                            </ul>
                        </c:otherwise>
                    </c:choose>

                </c:otherwise>
            </c:choose>

        </body>

        </html>