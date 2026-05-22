<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions" %>
<%@ page import="miage.utils.DateFormatUtil" %>
<!DOCTYPE html>
<html lang="fr">

<head>
    <title>Appel (Visualisation) — UT Capitole</title>
    <jsp:include page="/WEB-INF/jsp/partials/head.jsp" />
</head>

<body>
    <jsp:include page="/WEB-INF/jsp/partials/navbar.jsp" />
    <div class="page-wrapper">

        <a href="${pageContext.request.contextPath}/seances" class="back-link"><i class="fas fa-arrow-left"></i> Retour aux séances</a>

        <div class="page-header">
            <div>
                <h1 class="page-title"><i class="fas fa-clipboard-list"></i> Fiche d'Appel</h1>
                <div class="appel-meta">
                    <c:if test="${not empty seance.heureDebut}">
                        <span><i class="fas fa-calendar-day"></i>
                            ${DateFormatUtil.formatDateOnly(seance.heureDebut)}
                        </span>
                        <span><i class="fas fa-clock"></i>
                            <c:if test="${not empty seance.heureFin}">
								${DateFormatUtil.formatTimeOnly(seance.heureDebut)} – ${DateFormatUtil.formatTimeOnly(seance.heureFin)}
                            </c:if>
                        </span>
                    </c:if>
					<span>
						<c:forEach var="nomClasse" items="${nomClasses}" varStatus="loopStatus">
							${nomClasse}<c:if test="${!loopStatus.last}">, </c:if>
						</c:forEach>
						<c:if test="${not empty seance.groupes}">
						    <span class="text-muted" style="margin-left: 6px; border-left: 1px solid #ccc; padding-left: 6px;">
						        <i class="fas fa-users"></i> <c:forEach var="g" items="${seance.groupes}" varStatus="st">${g.nomGroupe}<c:if test="${!st.last}">, </c:if></c:forEach>
						    </span>
						</c:if>
					</span>
                    <span><i class="fas fa-chalkboard"></i> <strong>${not empty seance.cours ? seance.cours.nomCours : '—'}</strong></span>
                    <c:if test="${not empty seance.enseignant}">
                        <span><i class="fas fa-user-tie"></i> ${seance.enseignant.prenom} ${seance.enseignant.nom}</span>
                    </c:if>
                </div>
            </div>
            <div style="display:flex;align-items:center;gap:8px;">
                <span class="badge badge-valide" style="font-size:0.9rem;"><i class="fas fa-check-circle"></i> Appel effectué</span>
                <button type="button" onclick="window.open('${pageContext.request.contextPath}/appel/print?idSeance=${seance.idSeance}', '_blank')" class="btn btn-outline-secondary no-print">
                    <i class="fas fa-print"></i> Imprimer
                </button>
            </div>
        </div>

        <c:choose>
            <c:when test="${empty etudiants}">
                <div class="card-section">
                    <p class="empty-state">Aucun étudiant inscrit dans les classes de cette séance.</p>
                </div>
            </c:when>
            <c:otherwise>

                <%-- ABJ --%>
                <c:if test="${not empty declarationMap}">
                    <div class="appel-section-abj mb-4">
                        <h3><i class="fas fa-check-circle"></i> Absences justifiées (ABJ)</h3>
                        <p class="text-sm text-muted mb-3">Ces étudiants avaient une déclaration validée — statut enregistré automatiquement.</p>
                        <table class="miage-table">
                            <thead>
                                <tr>
                                    <th>Photo</th>
                                    <th>Étudiant</th>
                                    <th>FI/FA</th>
                                    <th>Statut</th>
                                    <th>Motif</th>
                                    <th>Période</th>
                                </tr>
                            </thead>
                            <tbody>
                                <c:forEach var="e" items="${etudiants}">
                                    <c:set var="decl" value="${declarationMap[e.id]}" />
                                    <c:if test="${not empty decl}">
                                        <tr>
                                            <td>
                                                <img src="${pageContext.request.contextPath}/userPhoto?idUser=${e.id}" alt="" class="appel-avatar" onerror="this.style.display='none';this.nextElementSibling.style.display='inline-flex';" />
                                                <span class="appel-avatar-fallback" style="display:none;">${fn:substring(e.prenom,0,1)}${fn:substring(e.nom,0,1)}</span>
                                            </td>
                                            <td class="text-bold">${e.prenom} ${e.nom}</td>
                                            <td>
                                                <c:choose>
                                                    <c:when test="${e.role.name == 'ELEVEFI'}">
                                                        <span class="badge badge-fi">FI</span>
                                                    </c:when>
                                                    <c:when test="${e.role.name == 'ELEVEFA'}">
                                                        <span class="badge badge-fa">FA</span>
                                                    </c:when>
                                                    <c:otherwise>—</c:otherwise>
                                                </c:choose>
                                            </td>
                                            <td><span class="badge badge-abj"><i class="fas fa-check"></i> ABJ</span></td>
                                            <td class="text-sm">${not empty decl.commentaire ? decl.commentaire : '—'}</td>
                                            <td class="text-sm text-muted">${decl.dateDebut} → ${decl.dateFin}</td>
                                        </tr>
                                    </c:if>
                                </c:forEach>
                            </tbody>
                        </table>
                    </div>
                </c:if>

                <%-- Résumé des statuts inclus étudiants inscrits et ponctuels --%>
                <c:set var="nbPresent" value="0" />
                <c:set var="nbAbsent" value="0" />
                <c:set var="nbRetard" value="0" />
                <c:set var="enrolledIds" value="," />
                
                <c:forEach var="e" items="${etudiants}">
                    <c:set var="enrolledIds" value="${enrolledIds}${e.id}," />
                    <%-- Ignorer l'étudiant s'il a été rajouté à la classe APRÈS la fin de l'appel --%>
                    <c:if test="${not (seance.appelFait and empty presenceMap[e.id] and empty declarationMap[e.id])}">
                        <c:set var="decl" value="${declarationMap[e.id]}" />
                        <c:if test="${empty decl}">
                            <c:set var="p" value="${presenceMap[e.id]}" />
                            <c:choose>
                                <c:when test="${p != null and p.statut == 'ABSENT'}"><c:set var="nbAbsent" value="${nbAbsent + 1}" /></c:when>
                                <c:when test="${p != null and p.statut == 'EN_RETARD'}"><c:set var="nbRetard" value="${nbRetard + 1}" /></c:when>
                                <c:when test="${p != null and p.statut == 'PRESENT'}"><c:set var="nbPresent" value="${nbPresent + 1}" /></c:when>
                                <c:when test="${not seance.appelFait}"><c:set var="nbPresent" value="${nbPresent + 1}" /></c:when>
                            </c:choose>
                        </c:if>
                    </c:if>
                </c:forEach>

                <c:forEach var="entry" items="${presenceMap}">
                    <c:set var="p" value="${entry.value}" />
                    <c:set var="searchStr" value=",${p.etudiant.id}," />
                    <c:if test="${not fn:contains(enrolledIds, searchStr)}">
                        <c:choose>
                            <c:when test="${p.statut == 'ABSENT'}"><c:set var="nbAbsent" value="${nbAbsent + 1}" /></c:when>
                            <c:when test="${p.statut == 'EN_RETARD'}"><c:set var="nbRetard" value="${nbRetard + 1}" /></c:when>
                            <c:otherwise><c:set var="nbPresent" value="${nbPresent + 1}" /></c:otherwise>
                        </c:choose>
                    </c:if>
                </c:forEach>

                <div class="card-section mb-4" style="display:flex;gap:24px;flex-wrap:wrap;align-items:center;">
                    <span style="display:flex;align-items:center;gap:6px;">
                        <span class="badge badge-valide" style="font-size:0.85rem;"><i class="fas fa-user-check"></i> Présents : ${nbPresent}</span>
                    </span>
                    <span style="display:flex;align-items:center;gap:6px;">
                        <span class="badge badge-pending" style="font-size:0.85rem;"><i class="fas fa-clock"></i> Retards : ${nbRetard}</span>
                    </span>
                    <span style="display:flex;align-items:center;gap:6px;">
                        <span class="badge badge-danger" style="font-size:0.85rem;"><i class="fas fa-user-times"></i> Absents : ${nbAbsent}</span>
                    </span>
                    <c:if test="${not empty declarationMap}">
                        <span style="display:flex;align-items:center;gap:6px;">
                            <span class="badge badge-abj" style="font-size:0.85rem;"><i class="fas fa-check"></i> ABJ : ${fn:length(declarationMap)}</span>
                        </span>
                    </c:if>
                </div>

                <%-- Tableau appel en lecture seule --%>
                <div class="card-section">
                    <div class="section-title">
                        <span><i class="fas fa-list-ul"></i> Appel</span>
                    </div>
                    <div class="table-responsive">
                        <table class="miage-table">
                            <thead>
                                <tr>
                                    <th>Étudiant</th>
                                    <th>FI/FA</th>
                                    <th>Statut</th>
                                    <th>Annotation</th>
                                </tr>
                            </thead>
                            <tbody>
                                <c:forEach var="e" items="${etudiants}">
                                    <c:if test="${not (seance.appelFait and empty presenceMap[e.id] and empty declarationMap[e.id])}">
                                        <c:set var="decl" value="${declarationMap[e.id]}" />
                                        <c:if test="${empty decl}">
                                            <c:set var="p" value="${presenceMap[e.id]}" />
                                            <tr class="${p!=null and p.statut=='ABSENT' ? 'row-absent' : (p!=null and p.statut=='EN_RETARD' ? 'row-retard' : '')}">
                                                <td>
                                                    <div class="appel-student">
                                                        <img src="${pageContext.request.contextPath}/userPhoto?idUser=${e.id}" alt="" class="appel-avatar" onerror="this.style.display='none';this.nextElementSibling.style.display='inline-flex';" />
                                                        <span class="appel-avatar-fallback" style="display:none;">${fn:substring(e.prenom,0,1)}${fn:substring(e.nom,0,1)}</span>
                                                        <div class="appel-student-text">
                                                            <span class="appel-student-name">${e.prenom} ${e.nom}</span>
                                                            <c:set var="history" value="${historyMap[e.id]}" />
                                                            <c:if test="${not empty history and history.total > 0}">
                                                                <span class="appel-history ${history.levelCss}">
                                                                    <span class="appel-history-gauge" aria-hidden="true">
                                                                        <i class="${history.level >= 1 ? 'filled' : ''}"></i>
                                                                        <i class="${history.level >= 2 ? 'filled' : ''}"></i>
                                                                        <i class="${history.level >= 3 ? 'filled' : ''}"></i>
                                                                    </span>
                                                                    <span class="appel-history-label">${history.absences} abs. / ${history.retards} ret.</span>
                                                                </span>
                                                            </c:if>
                                                        </div>
                                                    </div>
                                                </td>
                                                <td>
                                                    <c:choose>
                                                        <c:when test="${e.role.name == 'ELEVEFI'}">
                                                            <span class="badge badge-fi">FI</span>
                                                        </c:when>
                                                        <c:when test="${e.role.name == 'ELEVEFA'}">
                                                            <span class="badge badge-fa">FA</span>
                                                        </c:when>
                                                        <c:otherwise>—</c:otherwise>
                                                    </c:choose>
                                                </td>
                                                <td>
                                                    <c:choose>
                                                        <c:when test="${p != null and p.statut == 'EN_RETARD'}">
                                                            <span class="badge badge-pending"><i class="fas fa-clock"></i> En retard</span>
                                                        </c:when>
                                                        <c:when test="${p != null and p.statut == 'ABSENT'}">
                                                            <span class="badge badge-danger"><i class="fas fa-times-circle"></i> Absent</span>
                                                        </c:when>
                                                        <c:when test="${p != null and p.statut == 'PRESENT'}">
                                                            <span class="badge badge-valide"><i class="fas fa-check-circle"></i> Présent</span>
                                                        </c:when>
                                                        <c:when test="${not seance.appelFait}">
                                                            <span class="badge badge-valide"><i class="fas fa-check-circle"></i> Présent</span>
                                                        </c:when>
                                                        <c:otherwise>
                                                            <span class="badge badge-secondary" style="background:#eee;color:#555;border:1px solid #ccc;"><i class="fas fa-minus-circle"></i> Non inscrit</span>
                                                        </c:otherwise>
                                                    </c:choose>
                                                </td>
                                                <td class="text-sm text-muted">
                                                    ${not empty p and not empty p.annotation ? p.annotation : '—'}
                                                </td>
                                            </tr>
                                        </c:if>
                                    </c:if>
                                </c:forEach>

                                <%-- Ponctuels ajoutés manuellement --%>
                                <c:forEach var="entry" items="${presenceMap}">
                                    <c:set var="p" value="${entry.value}" />
                                    <c:set var="ep" value="${p.etudiant}" />
                                    <c:set var="searchStr" value=",${ep.id}," />
                                    <c:if test="${not fn:contains(enrolledIds, searchStr)}">
                                        <tr class="ponctuel-row ${p.statut=='ABSENT' ? 'row-absent' : (p.statut=='EN_RETARD' ? 'row-retard' : '')}">
                                            <td>
                                                <div class="appel-student">
                                                    <img src="${pageContext.request.contextPath}/userPhoto?idUser=${ep.id}" alt="" class="appel-avatar" onerror="this.style.display='none';this.nextElementSibling.style.display='inline-flex';" />
                                                    <span class="appel-avatar-fallback" style="display:none;">${fn:substring(ep.prenom,0,1)}${fn:substring(ep.nom,0,1)}</span>
                                                    <div class="appel-student-text">
                                                        <span class="appel-student-name">${ep.prenom} ${ep.nom}</span>
                                                        <c:set var="history" value="${historyMap[ep.id]}" />
                                                        <c:if test="${not empty history and history.total > 0}">
                                                            <span class="appel-history ${history.levelCss}">
                                                                <span class="appel-history-gauge" aria-hidden="true">
                                                                    <i class="${history.level >= 1 ? 'filled' : ''}"></i>
                                                                    <i class="${history.level >= 2 ? 'filled' : ''}"></i>
                                                                    <i class="${history.level >= 3 ? 'filled' : ''}"></i>
                                                                </span>
                                                                <span class="appel-history-label">${history.absences} abs. / ${history.retards} ret.</span>
                                                            </span>
                                                        </c:if>
                                                    </div>
                                                    <span class="ponctuel-badge">Ponctuel</span>
                                                </div>
                                            </td>
                                            <td>
                                                <c:choose>
                                                    <c:when test="${ep.role.name == 'ELEVEFI'}"><span class="badge badge-fi">FI</span></c:when>
                                                    <c:when test="${ep.role.name == 'ELEVEFA'}"><span class="badge badge-fa">FA</span></c:when>
                                                    <c:otherwise>—</c:otherwise>
                                                </c:choose>
                                            </td>
                                            <td>
                                                <c:choose>
                                                    <c:when test="${p.statut == 'EN_RETARD'}"><span class="badge badge-pending"><i class="fas fa-clock"></i> En retard</span></c:when>
                                                    <c:when test="${p.statut == 'ABSENT'}"><span class="badge badge-danger"><i class="fas fa-times-circle"></i> Absent</span></c:when>
                                                    <c:otherwise><span class="badge badge-valide"><i class="fas fa-check-circle"></i> Présent</span></c:otherwise>
                                                </c:choose>
                                            </td>
                                            <td class="text-sm text-muted">${not empty p.annotation ? p.annotation : '—'}</td>
                                        </tr>
                                    </c:if>
                                </c:forEach>

                            </tbody>
                        </table>
                    </div>
                </div>

            </c:otherwise>
        </c:choose>
    </div>
    <jsp:include page="/WEB-INF/jsp/partials/scripts.jsp" />
</body>
</html>