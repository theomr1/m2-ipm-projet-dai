<%@ page contentType="text/html;charset=UTF-8" language="java" %>
    <%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
        <!DOCTYPE html>
        <html lang="fr">

        <head>
            <meta charset="UTF-8" />
            <title>Générer Listing PDF</title>
        </head>

        <body style="padding:24px; font-family:Arial,sans-serif; max-width:600px;">
            <h2>Générer un listing de présence</h2>

            <form action="${pageContext.request.contextPath}/scolarite/listing-pdf" method="GET">

                <div style="margin-bottom: 12px;">
                    <label for="etudiantId">Étudiant :</label><br>
                    <select name="etudiantId" id="etudiantId" style="width: 100%; padding: 4px;">
                        <option value="">-- Tous les étudiants --</option>
                        <c:forEach var="etudiant" items="${etudiants}">
                            <option value="${etudiant.id}">${etudiant.nom} ${etudiant.prenom}</option>
                        </c:forEach>
                    </select>
                </div>

                <div style="margin-bottom: 12px;">
                    <label for="cours">Cours :</label><br>
                    <select name="cours" id="cours" style="width: 100%; padding: 4px;">
                        <option value="">-- Tous les cours --</option>
                        <c:forEach var="c" items="${cours}">
                            <option value="${c}">${c}</option>
                        </c:forEach>
                    </select>
                </div>

                <div style="margin-bottom: 12px;">
                    <label>Période (optionnel) :</label><br>
                    <div style="display: flex; gap: 12px;">
                        <div style="flex: 1;">
                            <label for="jour" style="font-size: 0.9em; color: #555;">Jour spécifique</label><br>
                            <input type="date" name="jour" id="jour" style="width: 100%; padding: 4px;">
                        </div>
                        <div style="flex: 1;">
                            <label for="mois" style="font-size: 0.9em; color: #555;">Ou Mois spécifique</label><br>
                            <input type="month" name="mois" id="mois" style="width: 100%; padding: 4px;">
                        </div>
                    </div>
                </div>

                <div style="margin-bottom: 16px;">
                    <label for="statut">Statut Présence :</label><br>
                    <select name="statut" id="statut" style="width: 100%; padding: 4px;">
                        <option value="">-- Tous les statuts --</option>
                        <option value="PRESENT">Présent</option>
                        <option value="ABSENT">Absent</option>
                        <option value="EN_RETARD">En Retard</option>
                    </select>
                </div>

                <button type="submit"
                    style="padding: 8px 16px; background-color: #007bff; color: white; border: none; cursor: pointer;">
                    Générer le PDF
                </button>
                <a href="${pageContext.request.contextPath}/"
                    style="margin-left: 12px; text-decoration: none;">Annuler</a>
            </form>
        </body>

        </html>