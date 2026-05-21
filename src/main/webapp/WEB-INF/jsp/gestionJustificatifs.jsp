<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html lang="fr">
<head>
    <title>Gestion des justificatifs — IPM Scolarité</title>
    <jsp:include page="/WEB-INF/jsp/partials/head.jsp"/>
</head>
<body>
<jsp:include page="/WEB-INF/jsp/partials/navbar.jsp"/>
<div class="page-wrapper">

    <div class="page-header">
        <h1 class="page-title"><i class="fas fa-file-medical-alt"></i> Gestion des justificatifs</h1>
    </div>

    <%-- Section 1 : justificatifs de présence --%>
    <div class="card-section mb-4">
        <div class="section-title"><i class="fas fa-file-upload"></i> Justificatifs déposés pour des absences</div>
        <div class="filter-tabs mb-4">
            <a href="?filtre=en_cours" class="filter-tab ${filtre=='en_cours'?'active':''}"><i class="fas fa-hourglass-half"></i> En attente</a>
            <a href="?filtre=all"      class="filter-tab ${filtre=='all'     ?'active':''}">Tous</a>
            <a href="?filtre=valide"   class="filter-tab ${filtre=='valide'  ?'active':''}"><i class="fas fa-check"></i> Validés</a>
            <a href="?filtre=refuse"   class="filter-tab ${filtre=='refuse'  ?'active':''}"><i class="fas fa-times"></i> Refusés</a>
        </div>
        <c:choose>
            <c:when test="${empty presences}"><p class="empty-state">Aucun justificatif dans cette catégorie.</p></c:when>
            <c:otherwise>
            <div class="table-responsive">
            <table class="miage-table">
                <thead><tr><th>Étudiant</th><th>Séance</th><th>Absence</th><th>Déposé le</th><th>Fichier</th><th>Statut</th><th>Commentaire</th><th>Actions</th></tr></thead>
                <tbody>
                <c:forEach var="p" items="${presences}">
                    <tr>
                        <td><span class="text-bold">${p.etudiant.prenom} ${p.etudiant.nom}</span><br/><span class="text-sm text-muted">${p.etudiant.mail}</span></td>
                        <td class="text-sm">${not empty p.seance.cours ? p.seance.cours.nomCours : '—'}<br/><span class="text-muted">${p.seance.heureDebut}</span></td>
                        <td>
                            <c:choose>
                                <c:when test="${p.statut=='ABSENT'}"><span class="badge badge-absent">Absent</span></c:when>
                                <c:when test="${p.statut=='EN_RETARD'}"><span class="badge badge-retard">En retard</span></c:when>
                                <c:otherwise><span class="badge badge-present">Présent</span></c:otherwise>
                            </c:choose>
                            <c:if test="${not empty p.annotation}"><div class="text-sm text-muted">${p.annotation}</div></c:if>
                        </td>
                        <td class="text-sm">${p.justificatif.dateDepot}</td>
                        <td><a href="${pageContext.request.contextPath}/justificatif-pdf?id=${p.justificatif.idJustificatif}" target="_blank" class="btn btn-link btn-sm"><i class="fas fa-file-pdf text-danger"></i> ${p.justificatif.nomFichier}</a></td>
                        <td>
                            <c:choose>
                                <c:when test="${p.justificatif.validation=='EN_COURS_DE_VALIDATION'}"><span class="badge badge-pending">En attente</span></c:when>
                                <c:when test="${p.justificatif.validation=='VALIDE'}"><span class="badge badge-valide">Validé</span></c:when>
                                <c:otherwise><span class="badge badge-refuse">Refusé</span></c:otherwise>
                            </c:choose>
                        </td>
                        <td class="text-sm">${not empty p.justificatif.commentaire ? p.justificatif.commentaire : '—'}</td>
                        <td>
                            <c:if test="${p.justificatif.validation=='EN_COURS_DE_VALIDATION'}">
                                <form style="display:inline;" method="post" action="${pageContext.request.contextPath}/gestion-justificatifs">
                                    <input type="hidden" name="idJustificatif" value="${p.justificatif.idJustificatif}"/>
                                    <input type="hidden" name="action" value="valider"/>
                                    <button type="submit" class="btn btn-success btn-sm"><i class="fas fa-check"></i> Valider</button>
                                </form>
                                <form method="post" action="${pageContext.request.contextPath}/gestion-justificatifs" class="mt-8">
                                    <input type="hidden" name="idJustificatif" value="${p.justificatif.idJustificatif}"/>
                                    <input type="hidden" name="action" value="refuser"/>
                                    <div class="refus-inline">
                                        <input type="text" name="commentaire" class="form-control" placeholder="Motif…" style="width:140px;"/>
                                        <button type="submit" class="btn btn-danger btn-sm"><i class="fas fa-times"></i> Refuser</button>
                                    </div>
                                </form>
                            </c:if>
                            <c:if test="${p.justificatif.validation!='EN_COURS_DE_VALIDATION'}">
                                <span class="text-muted text-sm">Traité</span>
                            </c:if>
                        </td>
                    </tr>
                </c:forEach>
                </tbody>
            </table>
            </div>
            </c:otherwise>
        </c:choose>
    </div>

    <%-- Section 2 : déclarations --%>
    <div class="card-section mb-4">
        <div class="section-title"><i class="fas fa-calendar-times"></i> Absences déclarées (plage de dates)</div>
        <c:choose>
            <c:when test="${empty declarations}"><p class="empty-state">Aucune déclaration d'absence.</p></c:when>
            <c:otherwise>
            <div class="table-responsive">
            <table class="miage-table">
                <thead><tr><th>Étudiant</th><th>Du</th><th>Au</th><th>Motif</th><th>Fichier</th><th>Statut</th><th>Actions</th></tr></thead>
                <tbody>
                <c:forEach var="d" items="${declarations}">
                    <tr>
                        <td><span class="text-bold">${d.etudiant.prenom} ${d.etudiant.nom}</span><br/><span class="text-sm text-muted">${d.etudiant.mail}</span></td>
                        <td class="text-sm">${d.dateDebut}</td>
                        <td class="text-sm">${d.dateFin}</td>
                        <td class="text-sm">${not empty d.commentaire ? d.commentaire : '—'}</td>
                        <td>
                            <c:if test="${not empty d.nomFichier}">
                                <a href="${pageContext.request.contextPath}/justificatif-pdf?id=${d.idJustificatif}" target="_blank" class="btn btn-link btn-sm"><i class="fas fa-file-pdf text-danger"></i> ${d.nomFichier}</a>
                            </c:if>
                        </td>
                        <td>
                            <c:choose>
                                <c:when test="${d.validation=='EN_COURS_DE_VALIDATION'}"><span class="badge badge-pending">En attente</span></c:when>
                                <c:when test="${d.validation=='VALIDE'}"><span class="badge badge-valide">Validée</span></c:when>
                                <c:otherwise><span class="badge badge-refuse">Refusée</span></c:otherwise>
                            </c:choose>
                        </td>
                        <td>
                            <div class="edit-dates-form mb-8">
                                <form method="post" action="${pageContext.request.contextPath}/gestion-justificatifs">
                                    <input type="hidden" name="idJustificatif" value="${d.idJustificatif}"/>
                                    <input type="hidden" name="action" value="modifier_declaration"/>
                                    <label>Modifier les dates</label>
                                    <input type="datetime-local" name="dateDebut" value="${d.dateDebut}" required/>
                                    <input type="datetime-local" name="dateFin"   value="${d.dateFin}"   required/>
                                    <button type="submit" class="btn btn-secondary btn-sm"><i class="fas fa-save"></i> Sauvegarder</button>
                                </form>
                            </div>
                            <c:if test="${d.validation=='EN_COURS_DE_VALIDATION'}">
                                <form style="display:inline;" method="post" action="${pageContext.request.contextPath}/gestion-justificatifs">
                                    <input type="hidden" name="idJustificatif" value="${d.idJustificatif}"/>
                                    <input type="hidden" name="action" value="valider"/>
                                    <button type="submit" class="btn btn-success btn-sm"><i class="fas fa-check"></i> Valider</button>
                                </form>
                                <form method="post" action="${pageContext.request.contextPath}/gestion-justificatifs" class="mt-8">
                                    <input type="hidden" name="idJustificatif" value="${d.idJustificatif}"/>
                                    <input type="hidden" name="action" value="refuser"/>
                                    <div class="refus-inline">
                                        <input type="text" name="commentaire" class="form-control" placeholder="Motif…" style="width:120px;"/>
                                        <button type="submit" class="btn btn-danger btn-sm"><i class="fas fa-times"></i></button>
                                    </div>
                                </form>
                            </c:if>
                            <form style="display:inline;" method="post" action="${pageContext.request.contextPath}/gestion-justificatifs"
                                  onsubmit="return confirm('Supprimer ?');">
                                <input type="hidden" name="idJustificatif" value="${d.idJustificatif}"/>
                                <input type="hidden" name="action" value="supprimer_declaration"/>
                                <button type="submit" class="btn btn-outline-danger btn-sm mt-4"><i class="fas fa-trash"></i></button>
                            </form>
                        </td>
                    </tr>
                </c:forEach>
                </tbody>
            </table>
            </div>
            </c:otherwise>
        </c:choose>
    </div>

    <%-- Section 3 : créer une déclaration --%>
    <div class="card-section">
        <div class="section-title"><i class="fas fa-plus-circle"></i> Créer une absence justifiée pour un étudiant</div>
        <div class="justif-demande-form">
        <form method="post" action="${pageContext.request.contextPath}/gestion-justificatifs" enctype="multipart/form-data">
            <input type="hidden" name="action" value="creer_declaration"/>
            <div class="form-group">
                <label class="form-label">Étudiant *</label>
                <select name="idEtudiant" class="form-control" required>
                    <option value="">— Sélectionner —</option>
                    <c:forEach var="u" items="${utilisateurs}">
                        <c:if test="${u.role != null and (u.role.name=='ELEVEFI' or u.role.name=='ELEVEFA')}">
                            <option value="${u.id}">${u.prenom} ${u.nom} (${u.mail})</option>
                        </c:if>
                    </c:forEach>
                </select>
            </div>
            <div class="form-row form-row-2">
                <div class="form-group"><label class="form-label">Date de début *</label><input type="datetime-local" name="dateDebut" class="form-control" required/></div>
                <div class="form-group"><label class="form-label">Date de fin *</label><input type="datetime-local" name="dateFin" class="form-control" required/></div>
            </div>
            <div class="form-group"><label class="form-label">Motif</label><input type="text" name="motif" class="form-control" placeholder="Ex : hospitalisation…"/></div>
            <div class="form-group"><label class="form-label">Justificatif PDF (optionnel)</label><input type="file" name="fichierPdf" class="form-control" accept=".pdf"/></div>
            <button type="submit" class="btn btn-primary"><i class="fas fa-plus"></i> Créer l'absence justifiée</button>
        </form>
        </div>
    </div>

</div>
<jsp:include page="/WEB-INF/jsp/partials/scripts.jsp"/>
</body>
</html>
