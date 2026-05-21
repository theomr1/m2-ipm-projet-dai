<%@ page contentType="text/html;charset=UTF-8" language="java" %>
    <%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
        <%@ taglib uri="http://java.sun.com/jsp/jstl/fmt" prefix="fmt" %>
            <!DOCTYPE html>
            <html lang="fr">

            <head>
                <title>Statistiques d'Absences</title>
                <jsp:include page="/WEB-INF/jsp/partials/head.jsp" />
            </head>

            <body>
                <jsp:include page="/WEB-INF/jsp/partials/navbar.jsp" />

                <div class="page-wrapper stats-page">
                    <div class="card-section stats-hero">
                        <div>
                            <div class="section-title"><i class="fas fa-chart-line"></i> Statistiques d'Absences</div>
                            <p class="stats-lead">Sélectionnez un étudiant, un cours, ou les deux pour analyser les
                                absences et retards.</p>
                        </div>
                    </div>

                    <form action="${pageContext.request.contextPath}/enseignant/statistiques-absences" method="GET"
                        class="card-section card-section-sm stats-filter-form">
                        <div class="stats-filter-grid">
                            <div class="form-group">
                                <label for="etudiantId" class="form-label">Étudiant</label>
                                <div class="ms-wrapper" id="ms-stats-etudiant"
                                     data-single="true" data-name="etudiantId"
                                     data-placeholder="-- Sélectionner un étudiant --">
                                    <div class="ms-control" onclick="msToggle('ms-stats-etudiant')">
                                        <div class="ms-tags" id="ms-stats-etudiant-tags">
                                            <span class="ms-placeholder" id="ms-stats-etudiant-placeholder">-- Sélectionner un étudiant --</span>
                                        </div>
                                        <span class="ms-chevron">&#9660;</span>
                                    </div>
                                    <div class="ms-dropdown">
                                        <div class="ms-search-wrap">
                                            <input type="text" class="ms-search" placeholder="Rechercher…"
                                                   oninput="msFilter('ms-stats-etudiant', this.value)"
                                                   onclick="event.stopPropagation()"/>
                                        </div>
                                        <ul class="ms-list" id="ms-stats-etudiant-list">
                                            <c:forEach var="etudiant" items="${etudiants}">
                                                <li data-value="${etudiant.id}"
                                                    data-label="${etudiant.nom} ${etudiant.prenom}"
                                                    data-search="${etudiant.nom} ${etudiant.prenom}"
                                                    onclick="msToggleItem('ms-stats-etudiant', this)">
                                                    ${etudiant.nom} ${etudiant.prenom}
                                                </li>
                                            </c:forEach>
                                        </ul>
                                    </div>
                                </div>
                                <div id="ms-stats-etudiant-inputs">
                                    <c:if test="${not empty selectedEtudiantId}">
                                        <input type="hidden" name="etudiantId" data-ms-val="${selectedEtudiantId}" value="${selectedEtudiantId}"/>
                                    </c:if>
                                </div>
                            </div>

                            <div class="form-group">
                                <label for="cours" class="form-label">Cours</label>
                                <select name="cours" id="cours" class="form-control">
                                    <option value="">-- Sélectionner un cours --</option>
                                    <c:forEach var="c" items="${cours}">
                                        <option value="${c}" ${c==selectedCours ? 'selected' : '' }>${c}</option>
                                    </c:forEach>
                                </select>
                            </div>
                        </div>

                        <div class="stats-actions">
                            <button type="submit" class="btn btn-primary"><i class="fas fa-search"></i>
                                Rechercher</button>
                        </div>
                    </form>

                    <c:if test="${not empty selectedEtudiant}">
                        <div class="card-section stats-results-header">
                            <div class="section-title">Résultats pour ${selectedEtudiant.nom} ${selectedEtudiant.prenom}
                                <c:if test="${not empty selectedCours}"> en ${selectedCours}</c:if>
                            </div>
                        </div>

                        <div class="stats-summary-grid">
                            <div class="card-section stats-metric">
                                <div class="stats-metric-label">Taux d'absence</div>
                                <div class="stats-metric-value text-danger">
                                    <fmt:formatNumber value="${tauxAbsence}" maxFractionDigits="2" /> %
                                </div>
                                <div class="stats-metric-hint">Basé sur ${totalAbsences} absence(s) sur ${totalAppels}
                                    appel(s)</div>
                            </div>
                            <div class="card-section stats-metric">
                                <div class="stats-metric-label">Taux de retard</div>
                                <div class="stats-metric-value text-warning">
                                    <fmt:formatNumber value="${tauxRetard}" maxFractionDigits="2" /> %
                                </div>
                                <div class="stats-metric-hint">Basé sur ${totalRetards} retard(s) sur ${totalAppels}
                                    appel(s)</div>
                            </div>
                        </div>

                        <div class="card-section">
                            <div class="section-title"><i class="fas fa-list"></i> Liste des absences et retards</div>
                            <c:choose>
                                <c:when test="${empty infractions}">
                                    <p class="empty-state stats-empty">Aucune absence ou retard pour cet étudiant.</p>
                                </c:when>
                                <c:otherwise>
                                    <div class="table-responsive">
                                        <table class="miage-table">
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
                                    </div>
                                </c:otherwise>
                            </c:choose>
                        </div>
                    </c:if>

                    <c:if test="${bilanCours}">
                        <div class="card-section stats-course-section">
                            <div class="section-title"><i class="fas fa-book"></i> Bilan du cours : ${selectedCours}
                            </div>

                            <div class="stats-summary-grid">
                                <div class="card-section stats-metric stats-metric-wide">
                                    <div class="stats-metric-label">Nombre moyen d'absences par étudiant</div>
                                    <div class="stats-metric-value">
                                        <fmt:formatNumber value="${averageAbsencesCours}" maxFractionDigits="2" />
                                    </div>
                                </div>
                            </div>

                            <div class="section-title section-title-sm">Étudiants avec plus de 3 absences injustifiées
                            </div>
                            <c:choose>
                                <c:when test="${empty etudiantsAProblem}">
                                    <p class="empty-state stats-empty">Aucun étudiant ne dépasse 3 absences injustifiées
                                        pour ce cours.</p>
                                </c:when>
                                <c:otherwise>
                                    <div class="table-responsive stats-table-spacer">
                                        <table class="miage-table">
                                            <thead>
                                                <tr>
                                                    <th>Étudiant</th>
                                                    <th>Email</th>
                                                    <th>Nombre d'absences injustifiées</th>
                                                </tr>
                                            </thead>
                                            <tbody>
                                                <c:forEach var="entry" items="${etudiantsAProblem}">
                                                    <tr>
                                                        <td>${entry.key.nom} ${entry.key.prenom}</td>
                                                        <td>${entry.key.mail}</td>
                                                        <td class="text-danger text-bold">${entry.value}</td>
                                                    </tr>
                                                </c:forEach>
                                            </tbody>
                                        </table>
                                    </div>
                                </c:otherwise>
                            </c:choose>

                            <div class="section-title section-title-sm">Taux d'absence dans le temps</div>
                            <div class="stats-chart-wrap">
                                <canvas id="tauxAbsenceChart"></canvas>
                            </div>
                        </div>

                        <script src="https://cdn.jsdelivr.net/npm/chart.js"></script>
                        <script>
                            document.addEventListener("DOMContentLoaded", function () {
                                var labels = [];
                                var dataRates = [];

                                <c:forEach var="entry" items="${tauxAbsenceParDate}">
                                    labels.push("${entry.key}");
                                    dataRates.push(parseFloat("${entry.value}".replace(',', '.')));
                                </c:forEach>

                                if (labels.length > 0) {
                                    var ctx = document.getElementById('tauxAbsenceChart').getContext('2d');
                                    new Chart(ctx, {
                                        type: 'line',
                                        data: {
                                            labels: labels,
                                            datasets: [{
                                                label: 'Taux d\'absence (%)',
                                                data: dataRates,
                                                borderColor: 'rgba(121, 31, 31, 1)',
                                                backgroundColor: 'rgba(121, 31, 31, 0.12)',
                                                borderWidth: 2,
                                                tension: 0.1,
                                                fill: true,
                                                pointBackgroundColor: 'rgba(121, 31, 31, 1)'
                                            }]
                                        },
                                        options: {
                                            responsive: true,
                                            maintainAspectRatio: false,
                                            scales: {
                                                y: {
                                                    beginAtZero: true,
                                                    max: 100,
                                                    title: {
                                                        display: true,
                                                        text: 'Taux (%)'
                                                    }
                                                },
                                                x: {
                                                    title: {
                                                        display: true,
                                                        text: 'Dates des séances'
                                                    }
                                                }
                                            }
                                        }
                                    });
                                }
                            });
                        </script>
                    </c:if>
                </div>
                <jsp:include page="/WEB-INF/jsp/partials/scripts.jsp"/>
                <c:if test="${not empty selectedEtudiantId}">
                <script>
                    document.addEventListener('DOMContentLoaded', function() { msRefreshTags('ms-stats-etudiant'); });
                </script>
                </c:if>
            </body>

            </html>