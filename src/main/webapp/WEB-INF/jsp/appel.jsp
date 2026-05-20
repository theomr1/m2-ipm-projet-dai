<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib prefix="c"   uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<%@ taglib prefix="fn"  uri="http://java.sun.com/jsp/jstl/functions" %>
<!DOCTYPE html>
<html lang="fr">
<head>
    <title>Appel — IPM Scolarité</title>
    <jsp:include page="/WEB-INF/jsp/partials/head.jsp"/>
</head>
<body>
<jsp:include page="/WEB-INF/jsp/partials/navbar.jsp"/>
<div class="page-wrapper">

    <a href="${pageContext.request.contextPath}/seances" class="back-link"><i class="fas fa-arrow-left"></i> Retour aux séances</a>

    <div class="page-header">
        <div>
            <h1 class="page-title"><i class="fas fa-clipboard-list"></i> Fiche d'Appel</h1>
            <div class="appel-meta">
                <c:if test="${not empty seance.heureDebut}">
                    <c:set var="dtDebut" value="${seance.heureDebut}"/>
                    <fmt:parseDate value="${dtDebut}" pattern="yyyy-MM-dd'T'HH:mm" var="parsedDebut"/>
                    <span><i class="fas fa-calendar-day"></i> <fmt:formatDate value="${parsedDebut}" pattern="dd/MM/yyyy"/></span>
                    <span><i class="fas fa-clock"></i> <fmt:formatDate value="${parsedDebut}" pattern="HH:mm"/>
                    <c:if test="${not empty seance.heureFin}">
                        <c:set var="dtFin" value="${seance.heureFin}"/>
                        <fmt:parseDate value="${dtFin}" pattern="yyyy-MM-dd'T'HH:mm" var="parsedFin"/>
                        – <fmt:formatDate value="${parsedFin}" pattern="HH:mm"/>
                    </c:if>
                    </span>
                </c:if>
                <span><i class="fas fa-chalkboard"></i> <strong>${seance.nomSeance}</strong></span>
                <c:if test="${not empty seance.enseignant}">
                    <span><i class="fas fa-user-tie"></i> ${seance.enseignant.prenom} ${seance.enseignant.nom}</span>
                </c:if>
            </div>
        </div>
        <div style="display:flex;align-items:center;gap:8px;">
            <c:if test="${seance.appelFait}">
                <span class="badge badge-valide" style="font-size:0.9rem;"><i class="fas fa-check-circle"></i> Appel effectué</span>
            </c:if>
                <button type="button" onclick="window.open('${pageContext.request.contextPath}/appel/print?idSeance=${seance.idSeance}', '_blank')" class="btn btn-outline-secondary no-print">
                    <i class="fas fa-print"></i> Imprimer
                </button>
        </div>
    </div>

    <c:choose>
        <c:when test="${empty etudiants}">
            <div class="card-section"><p class="empty-state">Aucun étudiant inscrit dans les classes de cette séance.</p></div>
        </c:when>
        <c:otherwise>

        <form method="post" action="${pageContext.request.contextPath}/appel">
            <input type="hidden" name="idSeance" value="${seance.idSeance}"/>

            <%-- ABJ --%>
            <c:if test="${not empty declarationMap}">
            <div class="appel-section-abj mb-4">
                <h3><i class="fas fa-check-circle"></i> Absences justifiées (ABJ)</h3>
                <p class="text-sm text-muted mb-3">Ces étudiants ont une déclaration validée — statut enregistré automatiquement.</p>
                <table class="miage-table">
                    <thead><tr><th>Photo</th><th>Étudiant</th><th>FI/FA</th><th>Statut</th><th>Motif</th><th>Période</th></tr></thead>
                    <tbody>
                    <c:forEach var="e" items="${etudiants}">
                        <c:set var="decl" value="${declarationMap[e.id]}"/>
                        <c:if test="${not empty decl}">
                            <input type="hidden" name="idEtudiant"         value="${e.id}"/>
                            <input type="hidden" name="statut_${e.id}"     value="ABSENT"/>
                            <input type="hidden" name="annotation_${e.id}" value="ABJ"/>
                            <tr>
                                <td><div class="avatar-initial">${fn:substring(e.prenom,0,1)}</div></td>
                                <td class="text-bold">${e.prenom} ${e.nom}</td>
                                <td>
                                    <c:choose>
                                        <c:when test="${e.role.name == 'ELEVEFI'}"><span class="badge badge-fi">FI</span></c:when>
                                        <c:when test="${e.role.name == 'ELEVEFA'}"><span class="badge badge-fa">FA</span></c:when>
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

            <%-- Appel normal --%>
            <div class="card-section">
                <div class="section-title"><i class="fas fa-list-ul"></i> Appel</div>
                <div class="table-responsive">
                <table class="miage-table">
                    <thead><tr><th>Étudiant</th><th>Statut</th><th>Annotation</th><th class="no-print"></th></tr></thead>
                    <tbody>
                    <c:forEach var="e" items="${etudiants}">
                        <c:set var="decl" value="${declarationMap[e.id]}"/>
                        <c:if test="${empty decl}">
                            <c:set var="p" value="${presenceMap[e.id]}"/>
                            <c:set var="isPonctuel" value="${p != null and p.annotation == 'changement de groupe'}"/>
                            <input type="hidden" name="idEtudiant" value="${e.id}"/>
                            <tr class="${isPonctuel ? 'ponctuel-row' : ''} ${p!=null and p.statut=='ABSENT' ? 'row-absent' : (p!=null and p.statut=='EN_RETARD' ? 'row-retard' : '')}">
                                <td>${e.prenom} ${e.nom}
                                    <c:if test="${isPonctuel}"><span class="ponctuel-badge">Ponctuel</span></c:if>
                                </td>
                                <td>
                                    <div class="radio-group">
                                        <label><input type="radio" name="statut_${e.id}" value="PRESENT"   ${(p==null or p.statut=='PRESENT')  ?'checked':''}/> <span class="text-success">Présent</span></label>
                                        <label><input type="radio" name="statut_${e.id}" value="EN_RETARD" ${(p!=null and p.statut=='EN_RETARD')?'checked':''}/> <span class="text-warning">Retard</span></label>
                                        <label><input type="radio" name="statut_${e.id}" value="ABSENT"    ${(p!=null and p.statut=='ABSENT')   ?'checked':''}/> <span class="text-danger">Absent</span></label>
                                    </div>
                                    <span class="print-statut"><c:choose><c:when test="${p!=null and p.statut=='EN_RETARD'}">En retard</c:when><c:when test="${p!=null and p.statut=='ABSENT'}">Absent</c:when><c:otherwise>Présent</c:otherwise></c:choose></span>
                                </td>
                                <td>
                                    <input type="text" name="annotation_${e.id}" value="${p!=null?p.annotation:''}" class="form-control" style="width:220px;" placeholder="Commentaire…"/>
                                    <span class="print-annot">${p!=null?p.annotation:''}</span>
                                </td>
                                <td class="no-print">
                                    <c:if test="${isPonctuel}">
                                        <button type="submit"
                                                formaction="${pageContext.request.contextPath}/appel/etudiant-ponctuel?idSeance=${seance.idSeance}&amp;idEtudiant=${e.id}&amp;actionPonctuelle=retirerPonctuel"
                                                formmethod="post" class="btn btn-outline-danger btn-sm"
                                                onclick="return confirm('Retirer ?');"><i class="fas fa-times"></i></button>
                                    </c:if>
                                </td>
                            </tr>
                        </c:if>
                    </c:forEach>
                    <c:forEach var="e" items="${etudiantsPonctuels}">
                        <c:set var="p" value="${presenceMap[e.id]}"/>
                        <input type="hidden" name="idEtudiant" value="${e.id}"/>
                        <tr class="ponctuel-row ${p!=null and p.statut=='ABSENT' ? 'row-absent' : (p!=null and p.statut=='EN_RETARD' ? 'row-retard' : '')}">
                            <td>${e.prenom} ${e.nom} <span class="ponctuel-badge">Ponctuel</span></td>
                            <td>
                                <div class="radio-group">
                                    <label><input type="radio" name="statut_${e.id}" value="PRESENT"   ${(p==null or p.statut=='PRESENT')  ?'checked':''}/> <span class="text-success">Présent</span></label>
                                    <label><input type="radio" name="statut_${e.id}" value="EN_RETARD" ${(p!=null and p.statut=='EN_RETARD')?'checked':''}/> <span class="text-warning">Retard</span></label>
                                    <label><input type="radio" name="statut_${e.id}" value="ABSENT"    ${(p!=null and p.statut=='ABSENT')   ?'checked':''}/> <span class="text-danger">Absent</span></label>
                                </div>
                                <span class="print-statut"><c:choose><c:when test="${p!=null and p.statut=='EN_RETARD'}">En retard</c:when><c:when test="${p!=null and p.statut=='ABSENT'}">Absent</c:when><c:otherwise>Présent</c:otherwise></c:choose></span>
                            </td>
                            <td>
                                <input type="text" name="annotation_${e.id}" value="${p!=null and not empty p.annotation?p.annotation:'changement de groupe'}" class="form-control" style="width:220px;"/>
                                <span class="print-annot">${p!=null and not empty p.annotation?p.annotation:'changement de groupe'}</span>
                            </td>
                            <td class="no-print"><button type="submit"
                                    formaction="${pageContext.request.contextPath}/appel/etudiant-ponctuel?idSeance=${seance.idSeance}&amp;idEtudiant=${e.id}&amp;actionPonctuelle=retirerPonctuel"
                                    formmethod="post" class="btn btn-outline-danger btn-sm"
                                    onclick="return confirm('Retirer ?');"><i class="fas fa-times"></i></button></td>
                        </tr>
                    </c:forEach>
                    </tbody>
                </table>
                </div>
                <div class="mt-16 no-print">
                    <button type="submit" class="btn btn-primary"><i class="fas fa-save"></i> Valider l'appel</button>
                </div>
            </div>
        </form>

        <%-- Ajout ponctuel --%>
        <div class="card-section appel-ponctuel-section">
            <div class="section-title"><i class="fas fa-user-plus"></i> Ajouter ponctuellement</div>
            <c:choose>
                <c:when test="${empty etudiantsDisponibles}">
                    <p class="text-muted text-sm">Tous les étudiants sont déjà dans cette séance.</p>
                </c:when>
                <c:otherwise>
                    <form method="post" action="${pageContext.request.contextPath}/appel/etudiant-ponctuel" class="form-inline">
                        <input type="hidden" name="actionPonctuelle" value="ajouterPonctuel"/>
                        <input type="hidden" name="idSeance" value="${seance.idSeance}"/>
                        <div class="form-group" style="flex:1;max-width:320px;">
                            <select name="idEtudiant" class="form-control">
                                <option value="">— Sélectionner —</option>
                                <c:forEach var="u" items="${etudiantsDisponibles}">
                                    <option value="${u.id}">${u.nom} ${u.prenom} (${u.role.name=='ELEVEFI'?'FI':'FA'})</option>
                                </c:forEach>
                            </select>
                        </div>
                        <button type="submit" class="btn btn-primary"><i class="fas fa-plus"></i> Ajouter</button>
                    </form>
                </c:otherwise>
            </c:choose>
        </div>

        </c:otherwise>
    </c:choose>
</div>
<jsp:include page="/WEB-INF/jsp/partials/scripts.jsp"/>
</body>
</html>
