<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<%@ page import="miage.utils.DateFormatUtil" %>
<!DOCTYPE html>
<html lang="fr">
<head>
    <title>Séances — UT Capitole</title>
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
        <h1 class="page-title"><i class="fas fa-calendar-alt"></i> Séances</h1>
    </div>

    <div class="row">
        <c:if test="${not readOnly}">
        <div class="col-lg-4 mb-4">
        <div class="card-section h-100">
            <div class="section-title"><i class="fas fa-plus-circle"></i> Nouvelle séance</div>
            <form method="post" action="${pageContext.request.contextPath}/seances">
                <input type="hidden" name="action" value="create"/>
                <div class="form-group"><label class="form-label">Cours</label>
                    <select name="idCours" class="form-control">
                        <option value="">— Aucun —</option>
                        <c:forEach var="c" items="${cours}"><option value="${c.idCours}">${c.nomCours}</option></c:forEach>
                    </select>
                </div>
                <div class="form-row form-row-2">
                    <div class="form-group"><label class="form-label">Début</label><input type="datetime-local" name="heureDebut" class="form-control" required/></div>
                    <div class="form-group"><label class="form-label">Fin</label><input type="datetime-local" name="heureFin" class="form-control" required/></div>
                </div>
                <div class="form-group"><label class="form-label">Enseignant</label>
                    <select name="idEnseignant" class="form-control">
                        <option value="">— Aucun —</option>
                        <c:forEach var="u" items="${utilisateurs}">
                            <c:if test="${u.role == 'ENSEIGNANT'}">
                                <option value="${u.id}">${u.prenom} ${u.nom}</option>
                            </c:if>
                        </c:forEach>
                    </select>
                </div>
                <div class="form-group"><label class="form-label">Classes</label>
                    <div style="display:flex;flex-wrap:wrap;gap:8px;">
                    <c:forEach var="cl" items="${classes}">
                        <label style="display:flex;align-items:center;gap:4px;font-weight:normal;">
                            <input type="checkbox" name="idClasses" value="${cl.idClasse}" data-classe-id="${cl.idClasse}" class="classe-cb" onchange="syncGroupes()"/>
                            ${cl.nomClasse}
                        </label>
                    </c:forEach>
                    </div>
                </div>
                <div class="form-group"><label class="form-label">Groupes <small class="text-muted">(filtrés par classe)</small></label>
                    <div style="display:flex;flex-wrap:wrap;gap:8px;">
                    
                    <%-- Déduplication propre utilisant fn:contains de la JSTL standard --%>
                    <c:set var="idsAffiches" value="," />
                    <c:forEach var="g" items="${groupes}">
                        <c:set var="rechercheId" value=",${g.idGroupe}," />
                        <c:if test="${not fn:contains(idsAffiches, rechercheId)}">
                            <c:set var="idsAffiches" value="${idsAffiches}${g.idGroupe}," />
                            <label class="groupe-item" data-classe-id="${g.classe.idClasse}" style="display:flex;align-items:center;gap:4px;font-weight:normal;">
                                <input type="checkbox" name="idGroupes" value="${g.idGroupe}" data-classe-id="${g.classe.idClasse}" class="groupe-cb" onchange="syncClasses(this)"/>
                                ${g.nomGroupe} <small class="text-muted">(${g.classe.nomClasse})</small>
                            </label>
                        </c:if>
                    </c:forEach>
                    
                    </div>
                </div>
                <button type="submit" class="btn btn-primary btn-block"><i class="fas fa-save"></i> Créer la séance</button>
            </form>
        </div>
        </div>
        </c:if>

        <div class="${readOnly ? 'col-12' : 'col-lg-8'} mb-4">
        <div class="card-section">
            <div class="section-title"><i class="fas fa-list"></i> Séances existantes</div>
            
            <div class="filter-panel">
                <div class="form-row form-row-3">
                    <div class="form-group">
                        <label class="form-label">Rechercher un cours / enseignant</label>
                        <input type="text" id="searchBar" class="form-control" placeholder="Ex: Java, Nom..." onkeyup="filterSeances()"/>
                    </div>
                    <div class="form-group">
                        <label class="form-label">Statut Appel</label>
                        <select id="statusFilter" class="form-control" onchange="filterSeances()">
                            <option value="ALL">Tous les statuts</option>
                            <option value="FAIT">Fait</option>
                            <option value="AFAIRE">À faire</option>
                        </select>
                    </div>
                    <div class="form-group">
                        <label class="form-label">Filtrer par Date</label>
                        <input type="date" id="dateFilter" class="form-control" onchange="filterSeances()"/>
                    </div>
                </div>
            </div>

            <c:choose>
                <c:when test="${empty seances}"><p class="empty-state">Aucune séance créée.</p></c:when>
                <c:otherwise>
                <div class="table-responsive">
                <table class="miage-table" id="seancesTable">
                    <thead><tr><th>Cours</th><th>Début</th><th>Fin</th><th>Enseignant</th><th>Classes / Groupes</th><th class="text-center">Appel</th><th></th></tr></thead>
                    <tbody>
                    <c:forEach var="s" items="${seances}">
                        <tr class="seance-row" data-cours="${not empty s.cours ? s.cours.nomCours : ''}" data-enseignant="${not empty s.enseignant ? s.enseignant.prenom.concat(' ').concat(s.enseignant.nom) : ''}" data-date="${s.heureDebut}" data-status="${s.appelFait ? 'FAIT' : 'AFAIRE'}">
                            <td class="text-bold row-cours">${not empty s.cours ? s.cours.nomCours : '—'}</td>
                            <td class="text-sm row-debut">
								${DateFormatUtil.formatDateTime(s.heureDebut)}
							</td>
                            <td class="text-sm row-fin">
								${DateFormatUtil.formatDateTime(s.heureFin)}
							</td>
                            <td class="text-sm row-enseignant">${not empty s.enseignant ? s.enseignant.prenom.concat(' ').concat(s.enseignant.nom) : '—'}</td>
                            <td class="text-sm">
                                <div>
                                    <c:forEach var="cl" items="${s.classes}" varStatus="st">${cl.nomClasse}<c:if test="${!st.last}">, </c:if></c:forEach>
                                </div>
                                <c:if test="${not empty s.groupes}">
                                    <div class="text-muted" style="font-size: 0.85em; margin-top: 2px;">
                                        <i class="fas fa-users"></i> <c:forEach var="g" items="${s.groupes}" varStatus="st">${g.nomGroupe}<c:if test="${!st.last}">, </c:if></c:forEach>
                                    </div>
                                </c:if>
                            </td>
                            <td class="text-center">
                                <c:choose>
                                    <c:when test="${s.appelFait}"><span class="badge badge-valide"><i class="fas fa-check"></i> Fait</span></c:when>
                                    <c:otherwise><span class="badge badge-pending">À faire</span></c:otherwise>
                                </c:choose>
                            </td>
                            <td class="actions">
                                <c:choose>
                                    <c:when test="${s.appelFait}">
                                        <a href="${pageContext.request.contextPath}/appel?idSeance=${s.idSeance}&readOnly=true" class="btn btn-outline-secondary btn-sm">
                                            <i class="fas fa-eye"></i> Visualiser
                                        </a>
                                    </c:when>
                                    <c:otherwise>
                                        <a href="${pageContext.request.contextPath}/appel?idSeance=${s.idSeance}" class="btn btn-outline-primary btn-sm">
                                            <i class="fas fa-clipboard-list"></i> Appel
                                        </a>
                                    </c:otherwise>
                                </c:choose>
                                <c:if test="${not readOnly}">
                                    <form method="post" action="${pageContext.request.contextPath}/seances" style="display:inline;">
                                        <input type="hidden" name="action" value="delete"/>
                                        <input type="hidden" name="id" value="${s.idSeance}"/>
                                        <button type="submit" class="btn btn-outline-danger btn-sm" onclick="return confirm('Supprimer ?');"><i class="fas fa-trash"></i></button>
                                    </form>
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
        </div>
    </div>
</div>
<jsp:include page="/WEB-INF/jsp/partials/scripts.jsp"/>
<script>
function getSelectedClasseIds(){return Array.from(document.querySelectorAll('.classe-cb:checked')).map(cb=>cb.dataset.classeId);}
function syncGroupes(){const s=getSelectedClasseIds();document.querySelectorAll('.groupe-item').forEach(item=>{item.style.opacity=(s.length===0||s.includes(item.dataset.classeId))?'1':'0.3';});}
function syncClasses(cb){if(cb.checked){const c=document.querySelector('.classe-cb[data-classe-id="'+cb.dataset.classeId+'"]');if(c)c.checked=true;syncGroupes();}}

function filterSeances() {
    const textValue = document.getElementById('searchBar').value.toLowerCase();
    const statusValue = document.getElementById('statusFilter').value;
    const dateValue = document.getElementById('dateFilter').value;

    const rows = document.querySelectorAll('.seance-row');
    rows.forEach(row => {
        const cours = row.getAttribute('data-cours').toLowerCase();
        const enseignant = row.getAttribute('data-enseignant').toLowerCase();
        const fullDateStr = row.getAttribute('data-date');
        const status = row.getAttribute('data-status');

        const matchesText = cours.includes(textValue) || enseignant.includes(textValue);
        const matchesStatus = (statusValue === 'ALL') || (status === statusValue);
        
        let matchesDate = true;
        if (dateValue) {
            matchesDate = fullDateStr.startsWith(dateValue);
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