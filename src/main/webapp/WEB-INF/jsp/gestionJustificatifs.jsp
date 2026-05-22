<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ page import="miage.utils.DateFormatUtil" %>
<!DOCTYPE html>
<html lang="fr">
<head>
    <title>Gestion des justificatifs — UT Capitole</title>
    <jsp:include page="/WEB-INF/jsp/partials/head.jsp"/>
</head>
<body>
<jsp:include page="/WEB-INF/jsp/partials/navbar.jsp"/>
<div class="page-wrapper">
    <div class="page-header">
        <h1 class="page-title"><i class="fas fa-file-contract"></i> Traitement des Justificatifs</h1>
    </div>

    <%-- Filtre --%>
    <div class="card-section mb-4">
        <div class="section-title"><i class="fas fa-filter"></i> Filtrer par statut</div>
        <div style="display:flex;gap:8px;flex-wrap:wrap;">
            <a href="?filtre=en_cours" class="btn ${filtre == 'en_cours' ? 'btn-primary' : 'btn-secondary'} btn-sm">
                <i class="fas fa-hourglass-half"></i> En attente
            </a>
            <a href="?filtre=all" class="btn ${filtre == 'all' ? 'btn-primary' : 'btn-secondary'} btn-sm">
                <i class="fas fa-list"></i> Tous
            </a>
            <a href="?filtre=valide" class="btn ${filtre == 'valide' ? 'btn-primary' : 'btn-secondary'} btn-sm">
                <i class="fas fa-check"></i> Validés
            </a>
            <a href="?filtre=refuse" class="btn ${filtre == 'refuse' ? 'btn-primary' : 'btn-secondary'} btn-sm">
                <i class="fas fa-times"></i> Refusés
            </a>
        </div>
    </div>

    <%-- Tableau unifié --%>
    <div class="card-section mb-4">
        <div class="section-title"><i class="fas fa-file-medical"></i> Justificatifs reçus</div>
        <c:set var="filtreVal" value="${filtre}"/>
        <c:set var="hasRows" value="${not empty presences}"/>
        <c:if test="${not hasRows}">
            <c:forEach var="d" items="${declarations}">
                <c:if test="${filtreVal == 'all'
                           or (filtreVal == 'en_cours' and d.validation == 'EN_COURS_DE_VALIDATION')
                           or (filtreVal == 'valide'   and d.validation == 'VALIDE')
                           or (filtreVal == 'refuse'   and d.validation == 'REFUSE')}">
                    <c:set var="hasRows" value="true"/>
                </c:if>
            </c:forEach>
        </c:if>
        <c:choose>
            <c:when test="${not hasRows}">
                <p class="empty-state">Aucun justificatif dans cette catégorie.</p>
            </c:when>
            <c:otherwise>
                <div class="table-responsive">
                    <table class="miage-table">
                        <thead>
                            <tr>
                                <th>Étudiant</th>
                                <th>Type</th>
                                <th>Période / Séance</th>
                                <th>Motif</th>
                                <th>Fichier</th>
                                <th>Statut</th>
                                <th>Actions</th>
                            </tr>
                        </thead>
                        <tbody>

                        <%-- Justificatifs liés à des absences enregistrées --%>
                        <c:forEach var="p" items="${presences}">
                            <tr>
                                <td>
                                    <span class="text-bold">${p.etudiant.nom} ${p.etudiant.prenom}</span><br/>
                                    <small class="text-muted">${p.etudiant.mail}</small>
                                </td>
                                <td><span class="badge badge-pending">Séance</span></td>
                                <td class="text-sm">
                                    <c:if test="${not empty p.seance}">
                                        <strong>${not empty p.seance.cours ? p.seance.cours.nomCours : '—'}</strong><br/>
                                        <small class="text-muted">${DateFormatUtil.formatDateTime(p.seance.heureDebut)}</small>
                                    </c:if>
                                </td>
                                <td class="text-sm">${not empty p.justificatif.commentaire ? p.justificatif.commentaire : '—'}</td>
                                <td>
                                    <c:if test="${not empty p.justificatif.nomFichier}">
                                        <a href="${pageContext.request.contextPath}/justificatif-pdf?id=${p.justificatif.idJustificatif}"
                                           target="_blank" class="btn btn-outline-secondary btn-sm">
                                            <i class="fas fa-file-pdf text-danger"></i> Voir
                                        </a>
                                    </c:if>
                                </td>
                                <td>
                                    <span class="badge ${p.justificatif.validation == 'VALIDE' ? 'badge-valide' : (p.justificatif.validation == 'REFUSE' ? 'badge-danger' : 'badge-pending')}">
                                        <c:choose>
                                            <c:when test="${p.justificatif.validation == 'VALIDE'}">Validé</c:when>
                                            <c:when test="${p.justificatif.validation == 'REFUSE'}">Refusé</c:when>
                                            <c:otherwise>En attente</c:otherwise>
                                        </c:choose>
                                    </span>
                                </td>
                                <td>
                                    <div style="display:flex;gap:4px;">
                                        <form method="post" action="${pageContext.request.contextPath}/gestion-justificatifs" style="margin:0;">
                                            <input type="hidden" name="idJustificatif" value="${p.justificatif.idJustificatif}"/>
                                            <input type="hidden" name="action" value="valider"/>
                                            <button type="submit" class="btn btn-success btn-sm" title="Valider"><i class="fas fa-check"></i></button>
                                        </form>
                                        <form method="post" action="${pageContext.request.contextPath}/gestion-justificatifs" style="margin:0;">
                                            <input type="hidden" name="idJustificatif" value="${p.justificatif.idJustificatif}"/>
                                            <input type="hidden" name="action" value="refuser"/>
                                            <button type="submit" class="btn btn-danger btn-sm" title="Refuser"><i class="fas fa-times"></i></button>
                                        </form>
                                    </div>
                                </td>
                            </tr>
                        </c:forEach>

                        <%-- Déclarations (par séance ou période) --%>
                        <c:forEach var="d" items="${declarations}">
                            <c:if test="${filtreVal == 'all'
                                       or (filtreVal == 'en_cours' and d.validation == 'EN_COURS_DE_VALIDATION')
                                       or (filtreVal == 'valide'   and d.validation == 'VALIDE')
                                       or (filtreVal == 'refuse'   and d.validation == 'REFUSE')}">
                            <tr>
                                <td>
                                    <span class="text-bold">${d.etudiant.nom} ${d.etudiant.prenom}</span><br/>
                                    <small class="text-muted">${d.etudiant.mail}</small>
                                </td>
                                <td><span class="badge badge-abj">Période</span></td>
                                <td class="text-sm">Du : ${DateFormatUtil.formatDateTime(d.dateDebut)}<br/>Au : ${DateFormatUtil.formatDateTime(d.dateFin)}</td>
                                <td class="text-sm">${not empty d.commentaire ? d.commentaire : '—'}</td>
                                <td>
                                    <c:if test="${not empty d.nomFichier}">
                                        <a href="${pageContext.request.contextPath}/justificatif-pdf?id=${d.idJustificatif}"
                                           target="_blank" class="btn btn-outline-secondary btn-sm">
                                            <i class="fas fa-file-pdf text-danger"></i> Voir
                                        </a>
                                    </c:if>
                                </td>
                                <td>
                                    <span class="badge ${d.validation == 'VALIDE' ? 'badge-valide' : (d.validation == 'REFUSE' ? 'badge-danger' : 'badge-pending')}">
                                        <c:choose>
                                            <c:when test="${d.validation == 'VALIDE'}">Validé</c:when>
                                            <c:when test="${d.validation == 'REFUSE'}">Refusé</c:when>
                                            <c:otherwise>En attente</c:otherwise>
                                        </c:choose>
                                    </span>
                                </td>
                                <td>
                                    <div style="display:flex;gap:4px;">
                                        <form method="post" action="${pageContext.request.contextPath}/gestion-justificatifs" style="margin:0;">
                                            <input type="hidden" name="idJustificatif" value="${d.idJustificatif}"/>
                                            <input type="hidden" name="action" value="valider"/>
                                            <button type="submit" class="btn btn-success btn-sm" title="Valider"><i class="fas fa-check"></i></button>
                                        </form>
                                        <form method="post" action="${pageContext.request.contextPath}/gestion-justificatifs" style="margin:0;">
                                            <input type="hidden" name="idJustificatif" value="${d.idJustificatif}"/>
                                            <input type="hidden" name="action" value="refuser"/>
                                            <button type="submit" class="btn btn-danger btn-sm" title="Refuser"><i class="fas fa-times"></i></button>
                                        </form>
                                        <form method="post" action="${pageContext.request.contextPath}/gestion-justificatifs" style="margin:0;" onsubmit="return confirm('Supprimer ?');">
                                            <input type="hidden" name="idJustificatif" value="${d.idJustificatif}"/>
                                            <input type="hidden" name="action" value="supprimer_declaration"/>
                                            <button type="submit" class="btn btn-outline-danger btn-sm" title="Supprimer"><i class="fas fa-trash"></i></button>
                                        </form>
                                    </div>
                                </td>
                            </tr>
                            </c:if>
                        </c:forEach>

                        </tbody>
                    </table>
                </div>
            </c:otherwise>
        </c:choose>
    </div>

    <%-- Section 3 : Créer une absence justifiée d'office --%>
    <div class="card-section mt-4">
        <div class="section-title"><i class="fas fa-plus-circle"></i> Créer une absence justifiée d'office</div>
        <div class="justif-demande-form">
            <form method="post" action="${pageContext.request.contextPath}/gestion-justificatifs" enctype="multipart/form-data">
                <input type="hidden" name="action" value="creer_declaration"/>
                <div class="form-row form-row-2">
                    <div class="form-group">
                        <label class="form-label">Sélectionner l'Étudiant *</label>
                        <c:choose>
                            <c:when test="${empty tousEtudiants}">
                                <p class="text-muted">Aucun étudiant disponible.</p>
                            </c:when>
                            <c:otherwise>
                                <div class="ms-wrapper ms-dropup" id="ms-justif-etudiant"
                                     data-single="true" data-name="idEtudiant"
                                     data-placeholder="Sélectionner un étudiant…">
                                    <div class="ms-control" onclick="msToggle('ms-justif-etudiant')">
                                        <div class="ms-tags" id="ms-justif-etudiant-tags">
                                            <span class="ms-placeholder" id="ms-justif-etudiant-placeholder">Sélectionner un étudiant…</span>
                                        </div>
                                        <span class="ms-chevron">&#9660;</span>
                                    </div>
                                    <div class="ms-dropdown">
                                        <div class="ms-search-wrap">
                                            <input type="text" class="ms-search" placeholder="Rechercher par nom…"
                                                   oninput="msFilter('ms-justif-etudiant', this.value)"
                                                   onclick="event.stopPropagation()"/>
                                        </div>
                                        <ul class="ms-list" id="ms-justif-etudiant-list">
                                            <c:forEach var="e" items="${tousEtudiants}">
                                                <li data-value="${e.id}"
                                                    data-label="${e.nom} ${e.prenom}"
                                                    data-search="${e.nom} ${e.prenom}"
                                                    onclick="msToggleItem('ms-justif-etudiant', this)">
                                                    ${e.nom} ${e.prenom}
                                                    <small class="text-muted">(${e.role == 'ELEVEFI' ? 'FI' : 'FA'})</small>
                                                </li>
                                            </c:forEach>
                                        </ul>
                                    </div>
                                </div>
                                <div id="ms-justif-etudiant-inputs"></div>
                            </c:otherwise>
                        </c:choose>
                    </div>
                    <div class="form-group">
                        <label class="form-label">Motif de l'absence *</label>
                        <input type="text" name="motif" class="form-control" placeholder="Ex : Convocation officielle, Maladie..." required/>
                    </div>
                </div>
                <div class="form-row form-row-2">
                    <div class="form-group">
                        <label class="form-label">Date et Heure Début *</label>
                        <input type="datetime-local" name="dateDebut" class="form-control" required/>
                    </div>
                    <div class="form-group">
                        <label class="form-label">Date et Heure Fin *</label>
                        <input type="datetime-local" name="dateFin" class="form-control" required/>
                    </div>
                </div>
                <div class="form-group">
                    <label class="form-label">Pièce jointe PDF (optionnel)</label>
                    <input type="file" name="fichierPdf" class="form-control" accept=".pdf"/>
                </div>
                <button type="submit" class="btn btn-primary"><i class="fas fa-plus"></i> Créer l'absence justifiée</button>
            </form>
        </div>
    </div>
</div>

<jsp:include page="/WEB-INF/jsp/partials/scripts.jsp"/>
</body>
</html>
