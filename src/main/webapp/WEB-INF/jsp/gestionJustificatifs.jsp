<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html lang="fr">
<head>
    <title>Gestion des justificatifs — IPM Scolarité</title>
    <jsp:include page="/WEB-INF/jsp/partials/head.jsp"/>
    <style>
        .filter-panel {
            background: #fafafa;
            border: 1px solid #e3e3e3;
            border-radius: 4px;
            padding: 15px;
            margin-bottom: 20px;
        }
    </style>
</head>
<body>
<jsp:include page="/WEB-INF/jsp/partials/navbar.jsp"/>
<div class="page-wrapper">
    <div class="page-header">
        <h1 class="page-title"><i class="fas fa-file-contract"></i> Traitement des Justificatifs</h1>
    </div>

    <%-- Section 1 : Filtres Avancés --%>
    <div class="card-section mb-4">
        <div class="section-title"><i class="fas fa-search"></i> Filtres de Recherche Dynamiques</div>
        <div class="filter-panel">
            <div class="form-row form-row-3">
                <div class="form-group">
                    <label class="form-label">Étudiant ou Motif</label>
                    <input type="text" id="justifSearch" class="form-control" placeholder="Rechercher étudiant, motif..." onkeyup="filterJustificatifs()"/>
                </div>
                <div class="form-group">
                    <label class="form-label">Statut Validation (Enum)</label>
                    <select id="justifStatus" class="form-control" onchange="filterJustificatifs()">
                        <option value="ALL">Tous les statuts</option>
                        <option value="EN_ATTENTE">En attente</option>
                        <option value="VALIDE">Validé</option>
                        <option value="REFUSE">Refusé</option>
                    </select>
                </div>
                <div class="form-group">
                    <label class="form-label">Date Début Absence</label>
                    <input type="date" id="justifDate" class="form-control" onchange="filterJustificatifs()"/>
                </div>
            </div>
        </div>
    </div>

    <%-- Section 2 : Tableau Principal --%>
    <div class="card-section">
        <div class="section-title"><i class="fas fa-list-ul"></i> Demandes reçues</div>
        <c:choose>
            <c:when test="${empty justificatifs}">
                <p class="empty-state">Aucun justificatif déposé pour le moment.</p>
            </c:when>
            <c:otherwise>
                <div class="table-responsive">
                    <table class="miage-table" id="justifTable">
                        <thead>
                        <tr>
                            <th>Étudiant</th>
                            <th>Période / Séance</th>
                            <th>Motif</th>
                            <th>Fichier</th>
                            <th>Validation</th>
                            <th>Actions</th>
                        </tr>
                        </thead>
                        <tbody>
                        <c:forEach var="d" items="${justificatifs}">
                            <tr class="justif-row" data-student="${d.etudiant.prenom} ${d.etudiant.nom}" data-motif="${d.motif}" data-status="${d.validation}" data-start="${d.dateDebut}">
                                <td>
                                    <span class="text-bold">${d.etudiant.nom} ${d.etudiant.prenom}</span><br/>
                                    <small class="text-muted">${d.etudiant.role}</small>
                                </td>
                                <td class="text-sm">
                                    <c:choose>
                                        <c:when test="${not empty d.seance}">
                                            <span class="badge badge-pending">Séance unique</span><br/>
                                            ${d.seance.cours.nomCours} du ${d.seance.heureDebut}
                                        </c:when>
                                        <c:otherwise>
                                            <span class="badge badge-valide">Période libre</span><br/>
                                            Du : ${d.dateDebut}<br/>Au : ${d.dateFin}
                                        </c:otherwise>
                                    </c:choose>
                                </td>
                                <td><i class="text-muted">"${d.motif}"</i></td>
                                <td>
                                    <c:choose>
                                        <c:when test="${d.hasFichier}">
                                            <a href="${pageContext.request.contextPath}/justificatif/pdf?id=${d.idJustificatif}" target="_blank" class="btn btn-outline-secondary btn-sm">
                                                <i class="fas fa-file-pdf text-danger"></i> Voir le PDF
                                            </a>
                                        </c:when>
                                        <c:otherwise><span class="text-muted">Aucun fichier</span></c:otherwise>
                                    </c:choose>
                                </td>
                                <td>
                                    <span class="badge ${d.validation == 'VALIDE' ? 'badge-valide' : (d.validation == 'REFUSE' ? 'badge-danger' : 'badge-pending')}">
                                        ${d.validation}
                                    </span>
                                </td>
                                <td>
                                    <div style="display:flex; gap:4px;">
                                        <form method="post" action="${pageContext.request.contextPath}/justificatifs/gestion" style="margin:0;">
                                            <input type="hidden" name="idJustificatif" value="${d.idJustificatif}"/>
                                            <input type="hidden" name="action" value="valider"/>
                                            <button type="submit" class="btn btn-success btn-sm" title="Valider"><i class="fas fa-check"></i></button>
                                        </form>
                                        <form method="post" action="${pageContext.request.contextPath}/justificatifs/gestion" style="margin:0;">
                                            <input type="hidden" name="idJustificatif" value="${d.idJustificatif}"/>
                                            <input type="hidden" name="action" value="refuser"/>
                                            <button type="submit" class="btn btn-danger btn-sm" title="Refuser"><i class="fas fa-times"></i></button>
                                        </form>
                                        <form method="post" action="${pageContext.request.contextPath}/justificatifs/gestion" style="margin:0;" onclick="return confirm('Supprimer cette demande ?');">
                                            <input type="hidden" name="idJustificatif" value="${d.idJustificatif}"/>
                                            <input type="hidden" name="action" value="supprimer_declaration"/>
                                            <button type="submit" class="btn btn-outline-danger btn-sm" title="Supprimer"><i class="fas fa-trash"></i></button>
                                        </form>
                                    </div>
                                </td>
                            </tr>
                        </c:forEach>
                        </tbody>
                    </table>
                </div>
            </c:otherwise>
        </c:choose>
    </div>

    <%-- Section 3 : Création manuelle par l'administration --%>
    <div class="card-section mt-4">
        <div class="section-title"><i class="fas fa-plus-circle"></i> Créer une absence justifiée d'office</div>
        <div class="justif-demande-form">
            <form method="post" action="${pageContext.request.contextPath}/justificatifs/gestion" enctype="multipart/form-data">
                <input type="hidden" name="action" value="creer_d_office"/>
                <div class="form-row form-row-2">
                    <div class="form-group">
                        <label class="form-label">Sélectionner l'Étudiant *</label>
                        <div class="ms-wrapper" id="ms-justif-etudiant"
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
<script>
function filterJustificatifs() {
    const textQuery = document.getElementById('justifSearch').value.toLowerCase();
    const statusQuery = document.getElementById('justifStatus').value;
    const dateQuery = document.getElementById('justifDate').value; // Format: YYYY-MM-DD

    const rows = document.querySelectorAll('.justif-row');
    rows.forEach(row => {
        const student = row.getAttribute('data-student').toLowerCase();
        const motif = row.getAttribute('data-motif').toLowerCase();
        const status = row.getAttribute('data-status');
        const startStr = row.getAttribute('data-start'); // Chaîne de date complète ou partielle

        const matchesText = student.includes(textQuery) || motif.includes(textQuery);
        const matchesStatus = (statusQuery === 'ALL') || (status === statusQuery);
        
        let matchesDate = true;
        if (dateQuery && startStr) {
            matchesDate = startStr.startsWith(dateQuery);
        }

        if (matchesText && matchesStatus && matchesDate) {
            row.style.display = '';
        } else {
            row.style.display = 'none';
        }
    });
}
</script>
</body>
</html>