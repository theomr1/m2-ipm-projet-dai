<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html lang="fr">
<head>
    <title>Mes absences — IPM Scolarité</title>
    <jsp:include page="/WEB-INF/jsp/partials/head.jsp"/>
</head>
<body>
<jsp:include page="/WEB-INF/jsp/partials/navbar.jsp"/>
<div class="page-wrapper">

    <div class="page-header">
        <h1 class="page-title"><i class="fas fa-file-medical-alt"></i> Mes absences &amp; justificatifs</h1>
    </div>

    <%-- Section 1 : absences enregistrées --%>
    <div class="card-section justif-section">
        <div class="section-title"><i class="fas fa-calendar-times"></i> Absences enregistrées</div>

        <%-- Filtre Mois / Année --%>
        <form method="get" action="${pageContext.request.contextPath}/justificatif" class="form-inline mb-4" style="gap:12px;align-items:flex-end;">
            <div class="form-group" style="margin:0;">
                <label class="form-label" for="filterMonth">Mois</label>
                <select name="filterMonth" id="filterMonth" class="form-control">
                    <option value="0"  ${filterMonth==0  ? 'selected' : ''}>Tous les mois</option>
                    <option value="1"  ${filterMonth==1  ? 'selected' : ''}>Janvier</option>
                    <option value="2"  ${filterMonth==2  ? 'selected' : ''}>Février</option>
                    <option value="3"  ${filterMonth==3  ? 'selected' : ''}>Mars</option>
                    <option value="4"  ${filterMonth==4  ? 'selected' : ''}>Avril</option>
                    <option value="5"  ${filterMonth==5  ? 'selected' : ''}>Mai</option>
                    <option value="6"  ${filterMonth==6  ? 'selected' : ''}>Juin</option>
                    <option value="7"  ${filterMonth==7  ? 'selected' : ''}>Juillet</option>
                    <option value="8"  ${filterMonth==8  ? 'selected' : ''}>Août</option>
                    <option value="9"  ${filterMonth==9  ? 'selected' : ''}>Septembre</option>
                    <option value="10" ${filterMonth==10 ? 'selected' : ''}>Octobre</option>
                    <option value="11" ${filterMonth==11 ? 'selected' : ''}>Novembre</option>
                    <option value="12" ${filterMonth==12 ? 'selected' : ''}>Décembre</option>
                </select>
            </div>
            <div class="form-group" style="margin:0;">
                <label class="form-label" for="filterYear">Année</label>
                <select name="filterYear" id="filterYear" class="form-control">
                    <option value="0" ${filterYear==0 ? 'selected' : ''}>Toutes les années</option>
                    <c:forEach var="year" items="${availableYears}">
                        <option value="${year}" ${filterYear==year ? 'selected' : ''}>${year}</option>
                    </c:forEach>
                </select>
            </div>
            <button type="submit" class="btn btn-primary btn-sm"><i class="fas fa-filter"></i> Filtrer</button>
        </form>

        <c:choose>
            <c:when test="${empty presences}">
                <p class="empty-state">Aucune absence enregistrée.</p>
            </c:when>
            <c:otherwise>
            <div class="table-responsive">
            <table class="miage-table">
                <thead><tr><th>Séance</th><th>Date</th><th>Statut</th><th>Annotation</th><th>Justificatif</th></tr></thead>
                <tbody>
                <c:forEach var="p" items="${presences}">
                    <tr>
                        <td class="text-bold">${not empty p.seance.cours ? p.seance.cours.nomCours : '—'}</td>
                        <td class="text-sm">${p.seance.heureDebut}</td>
                        <td>
                            <c:choose>
                                <c:when test="${p.statut=='PRESENT'}"><span class="badge badge-present"><i class="fas fa-check"></i> Présent</span></c:when>
                                <c:when test="${p.statut=='EN_RETARD'}"><span class="badge badge-retard"><i class="fas fa-clock"></i> En retard</span></c:when>
                                <c:otherwise><span class="badge badge-absent"><i class="fas fa-times"></i> Absent</span></c:otherwise>
                            </c:choose>
                        </td>
                        <td class="text-sm text-muted">${not empty p.annotation ? p.annotation : '—'}</td>
                        <td>
                            <c:choose>
                                <c:when test="${p.justificatif != null}">
                                    <c:choose>
                                        <c:when test="${p.justificatif.validation=='EN_COURS_DE_VALIDATION'}">
                                            <span class="badge badge-pending"><i class="fas fa-hourglass-half"></i> En attente</span>
                                            <div class="text-sm text-muted mt-8">${p.justificatif.nomFichier}</div>
                                        </c:when>
                                        <c:when test="${p.justificatif.validation=='VALIDE'}">
                                            <span class="badge badge-valide"><i class="fas fa-check-circle"></i> Validé</span>
                                            <div class="text-sm text-muted mt-8">${p.justificatif.nomFichier}</div>
                                        </c:when>
                                        <c:otherwise>
                                            <span class="badge badge-refuse"><i class="fas fa-times-circle"></i> Refusé</span>
                                            <div class="text-sm text-muted mt-8">${p.justificatif.nomFichier}</div>
                                            <c:if test="${not empty p.justificatif.commentaire}">
                                                <div class="text-sm mt-8"><i class="fas fa-comment text-danger"></i> ${p.justificatif.commentaire}</div>
                                            </c:if>
                                            <form method="post" action="${pageContext.request.contextPath}/justificatif" enctype="multipart/form-data" class="mt-8">
                                                <input type="hidden" name="idPresence" value="${p.idPresence}"/>
                                                <div class="form-inline">
                                                    <input type="file" name="fichierPdf" accept=".pdf" required class="form-control" style="width:auto;"/>
                                                    <button type="submit" class="btn btn-primary btn-sm"><i class="fas fa-upload"></i> Renvoyer</button>
                                                </div>
                                            </form>
                                        </c:otherwise>
                                    </c:choose>
                                </c:when>
                                <c:when test="${p.statut=='ABSENT' or p.statut=='EN_RETARD'}">
                                    <form method="post" action="${pageContext.request.contextPath}/justificatif" enctype="multipart/form-data">
                                        <input type="hidden" name="idPresence" value="${p.idPresence}"/>
                                        <div class="form-inline">
                                            <input type="file" name="fichierPdf" accept=".pdf" required class="form-control" style="width:auto;"/>
                                            <button type="submit" class="btn btn-outline-primary btn-sm"><i class="fas fa-upload"></i> Déposer</button>
                                        </div>
                                    </form>
                                </c:when>
                                <c:otherwise><span class="text-muted">—</span></c:otherwise>
                            </c:choose>
                        </td>
                    </tr>
                </c:forEach>
                </tbody>
            </table>
            </div>
            </c:otherwise>
        </c:choose>
    </div>

    <%-- Section 2 : demandes d'absence --%>
    <div class="card-section justif-section">
        <div class="section-title"><i class="fas fa-calendar-plus"></i> Mes demandes d'absence</div>
        <c:choose>
            <c:when test="${empty declarations}">
                <p class="empty-state">Aucune demande d'absence.</p>
            </c:when>
            <c:otherwise>
            <div class="table-responsive">
            <table class="miage-table">
                <thead><tr><th>Du</th><th>Au</th><th>Motif</th><th>Déposé le</th><th>Fichier</th><th>Statut</th></tr></thead>
                <tbody>
                <c:forEach var="d" items="${declarations}">
                    <tr>
                        <td class="text-sm">${d.dateDebut}</td>
                        <td class="text-sm">${d.dateFin}</td>
                        <td class="text-sm">${not empty d.commentaire ? d.commentaire : '—'}</td>
                        <td class="text-sm text-muted">${d.dateDepot}</td>
                        <td>
                            <c:if test="${not empty d.nomFichier}">
                                <a href="${pageContext.request.contextPath}/justificatif-pdf?id=${d.idJustificatif}" target="_blank" class="btn btn-link btn-sm"><i class="fas fa-file-pdf text-danger"></i> ${d.nomFichier}</a>
                            </c:if>
                        </td>
                        <td>
                            <c:choose>
                                <c:when test="${d.validation=='EN_COURS_DE_VALIDATION'}"><span class="badge badge-pending"><i class="fas fa-hourglass-half"></i> En attente</span></c:when>
                                <c:when test="${d.validation=='VALIDE'}"><span class="badge badge-valide"><i class="fas fa-check-circle"></i> Validée</span></c:when>
                                <c:otherwise><span class="badge badge-refuse"><i class="fas fa-times-circle"></i> Refusée</span></c:otherwise>
                            </c:choose>
                        </td>
                    </tr>
                </c:forEach>
                </tbody>
            </table>
            </div>
            </c:otherwise>
        </c:choose>
    </div>

    <%-- Section 3a : prévenir pour une séance --%>
    <div class="card-section justif-section">
        <div class="section-title"><i class="fas fa-bell"></i> Prévenir d'une absence à un cours</div>
        <c:choose>
            <c:when test="${empty seancesAVenir}">
                <p class="empty-state">Aucune séance à venir trouvée pour votre classe.</p>
            </c:when>
            <c:otherwise>
            <div class="justif-demande-form">
                <p class="text-sm text-muted mb-3"><i class="fas fa-info-circle"></i> L'enseignant sera notifié par e-mail.</p>
                <form method="post" action="${pageContext.request.contextPath}/justificatif" enctype="multipart/form-data">
                    <input type="hidden" name="action" value="demande_seance"/>
                    <div class="form-group">
                        <label class="form-label">Séance concernée *</label>
                        <select name="idSeance" class="form-control" required>
                            <option value="">— Choisir —</option>
                            <c:forEach var="s" items="${seancesAVenir}">
                                <option value="${s.idSeance}">${not empty s.cours ? s.cours.nomCours : '—'} — ${s.heureDebut}</option>
                            </c:forEach>
                        </select>
                    </div>
                    <div class="form-group">
                        <label class="form-label">Motif *</label>
                        <input type="text" name="motif" class="form-control" placeholder="Ex : rendez-vous médical…" required/>
                    </div>
                    <div class="form-group">
                        <label class="form-label">Justificatif PDF (optionnel)</label>
                        <input type="file" name="fichierPdf" class="form-control" accept=".pdf"/>
                    </div>
                    <button type="submit" class="btn btn-primary"><i class="fas fa-paper-plane"></i> Envoyer</button>
                </form>
            </div>
            </c:otherwise>
        </c:choose>
    </div>

    <%-- Section 3b : déclaration sur une période --%>
    <div class="card-section justif-section">
        <div class="section-title"><i class="fas fa-calendar-week"></i> Déclarer une absence sur une période</div>
        <div class="justif-demande-form">
            <p class="text-sm text-muted mb-3"><i class="fas fa-info-circle"></i> Pour une absence couvrant plusieurs jours (hospitalisation, etc.).</p>
            <form method="post" action="${pageContext.request.contextPath}/justificatif" enctype="multipart/form-data">
                <input type="hidden" name="action" value="demande"/>
                <div class="form-row form-row-2">
                    <div class="form-group"><label class="form-label">Date et heure de début *</label><input type="datetime-local" name="dateDebut" class="form-control" required/></div>
                    <div class="form-group"><label class="form-label">Date et heure de fin *</label><input type="datetime-local" name="dateFin" class="form-control" required/></div>
                </div>
                <div class="form-group"><label class="form-label">Motif</label><input type="text" name="motif" class="form-control" placeholder="Ex : hospitalisation…"/></div>
                <div class="form-group"><label class="form-label">Justificatif PDF (optionnel)</label><input type="file" name="fichierPdf" class="form-control" accept=".pdf"/></div>
                <button type="submit" class="btn btn-primary"><i class="fas fa-paper-plane"></i> Soumettre</button>
            </form>
        </div>
    </div>

</div>
<jsp:include page="/WEB-INF/jsp/partials/scripts.jsp"/>
</body>
</html>
