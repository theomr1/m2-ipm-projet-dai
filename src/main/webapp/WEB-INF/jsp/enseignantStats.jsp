<%@ page contentType="text/html;charset=UTF-8" language="java" %>
    <%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
        <%@ taglib uri="http://java.sun.com/jsp/jstl/fmt" prefix="fmt" %>
            <!DOCTYPE html>
            <html lang="fr">

            <head>
                <meta charset="UTF-8" />
                <title>Statistiques d'Absences</title>
            </head>

            <body style="padding:24px; font-family:Arial,sans-serif; max-width:800px;">
                <h2>Statistiques d'Absences d'un Étudiant</h2>

                <form action="${pageContext.request.contextPath}/enseignant/statistiques-absences" method="GET"
                    style="margin-bottom: 24px; padding: 12px; border: 1px solid #ccc;">
                    <div style="margin-bottom: 12px;">
                        <label for="etudiantId">Étudiant :</label><br>
                        <select name="etudiantId" id="etudiantId" style="width: 100%; padding: 4px;" required>
                            <option value="">-- Sélectionner un étudiant --</option>
                            <c:forEach var="etudiant" items="${etudiants}">
                                <option value="${etudiant.id}" ${etudiant.id==selectedEtudiantId ? 'selected' : '' }>
                                    ${etudiant.nom} ${etudiant.prenom}</option>
                            </c:forEach>
                        </select>
                    </div>

                    <div style="margin-bottom: 12px;">
                        <label for="cours">Cours :</label><br>
                        <select name="cours" id="cours" style="width: 100%; padding: 4px;">
                            <option value="">-- Tous les cours --</option>
                            <c:forEach var="c" items="${cours}">
                                <option value="${c}" ${c==selectedCours ? 'selected' : '' }>${c}</option>
                            </c:forEach>
                        </select>
                    </div>

                    <button type="submit"
                        style="padding: 8px 16px; background-color: #007bff; color: white; border: none; cursor: pointer;">
                        Rechercher
                    </button>
                    <a href="${pageContext.request.contextPath}/"
                        style="margin-left: 12px; text-decoration: none;">Retour au tableau de bord</a>
                </form>

                <c:if test="${not empty selectedEtudiant}">
                    <h3>Résultats pour ${selectedEtudiant.nom} ${selectedEtudiant.prenom}
                        <c:if test="${not empty selectedCours}"> en ${selectedCours}</c:if>
                    </h3>

                    <div style="background-color: #f8f9fa; padding: 16px; margin-bottom: 24px; border-radius: 4px;">
                        <p><strong>Taux d'absence : </strong>
                            <fmt:formatNumber value="${tauxAbsence}" maxFractionDigits="2" /> %
                        </p>
                        <p style="font-size: 0.9em; color: #555;">(Basé sur ${totalAbsences} absence(s) sur
                            ${totalAppels} appel(s) effectué(s))</p>
                        <p><strong>Taux de retard : </strong>
                            <fmt:formatNumber value="${tauxRetard}" maxFractionDigits="2" /> %
                        </p>
                        <p style="font-size: 0.9em; color: #555;">(Basé sur ${totalRetards} retard(s) sur ${totalAppels}
                            appel(s) effectué(s))</p>
                    </div>

                    <h4>Liste des Absences et Retards</h4>
                    <c:choose>
                        <c:when test="${empty infractions}">
                            <p>Aucune absence ou retard pour cet étudiant.</p>
                        </c:when>
                        <c:otherwise>
                            <table border="1" cellpadding="8" style="border-collapse: collapse; width: 100%;">
                                <thead>
                                    <tr>
                                        <th>Séance</th>
                                        <th>Date</th>
                                        <th>Statut</th>
                                        <th>Annotation</th>
                                    </tr>
                                </thead>
                                <tbody>
                                    <c:forEach var="infraction" items="${infractions}">
                                        <tr>
                                            <td>${infraction.seance.cours.nomCours}</td>
                                            <td>
                                                <fmt:formatNumber pattern="00"
                                                    value="${infraction.seance.heureDebut.dayOfMonth}" />/
                                                <fmt:formatNumber pattern="00"
                                                    value="${infraction.seance.heureDebut.monthValue}" />
                                                /${infraction.seance.heureDebut.year} à
                                                <fmt:formatNumber pattern="00"
                                                    value="${infraction.seance.heureDebut.hour}" /> h
                                            </td>
                                            <td>${infraction.statut}</td>
                                            <td>${infraction.annotation}</td>
                                        </tr>
                                    </c:forEach>
                                </tbody>
                            </table>
                        </c:otherwise>
                    </c:choose>
                </c:if>
            </body>

            </html>