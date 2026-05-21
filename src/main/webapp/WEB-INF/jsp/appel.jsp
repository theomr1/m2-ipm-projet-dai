<%@ page contentType="text/html;charset=UTF-8" %>
    <%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
        <%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
            <%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions" %>
                <jsp:useBean id="userDaoAppel" class="miage.dao.UserDao" scope="page" />
                <jsp:useBean id="presenceDaoAppel" class="miage.dao.PresenceDao" scope="page" />
                <!DOCTYPE html>
                <html lang="fr">

                <head>
                    <title>Appel — IPM Scolarité</title>
                    <jsp:include page="/WEB-INF/jsp/partials/head.jsp" />
                </head>

                <body>
                    <jsp:include page="/WEB-INF/jsp/partials/navbar.jsp" />
                    <div class="page-wrapper">

                        <a href="${pageContext.request.contextPath}/seances" class="back-link"><i
                                class="fas fa-arrow-left"></i> Retour aux séances</a>

                        <div class="page-header">
                            <div>
                                <h1 class="page-title"><i class="fas fa-clipboard-list"></i> Fiche d'Appel</h1>
                                <div class="appel-meta">
                                    <c:if test="${not empty seance.heureDebut}">
                                        <c:set var="dtDebut" value="${seance.heureDebut}" />
                                        <fmt:parseDate value="${dtDebut}" pattern="yyyy-MM-dd'T'HH:mm"
                                            var="parsedDebut" />
                                        <span><i class="fas fa-calendar-day"></i>
                                            <fmt:formatDate value="${parsedDebut}" pattern="dd/MM/yyyy" />
                                        </span>
                                        <span><i class="fas fa-clock"></i>
                                            <fmt:formatDate value="${parsedDebut}" pattern="HH:mm" />
                                            <c:if test="${not empty seance.heureFin}">
                                                <c:set var="dtFin" value="${seance.heureFin}" />
                                                <fmt:parseDate value="${dtFin}" pattern="yyyy-MM-dd'T'HH:mm"
                                                    var="parsedFin" />
                                                –
                                                <fmt:formatDate value="${parsedFin}" pattern="HH:mm" />
                                            </c:if>
                                        </span>
                                    </c:if>
                                    <span><i class="fas fa-chalkboard"></i> <strong>${not empty seance.cours ?
                                            seance.cours.nomCours : '—'}</strong></span>
                                    <c:if test="${not empty seance.enseignant}">
                                        <span><i class="fas fa-user-tie"></i> ${seance.enseignant.prenom}
                                            ${seance.enseignant.nom}</span>
                                    </c:if>
                                </div>
                            </div>
                            <div style="display:flex;align-items:center;gap:8px;">
                                <c:if test="${seance.appelFait}">
                                    <span class="badge badge-valide" style="font-size:0.9rem;"><i
                                            class="fas fa-check-circle"></i> Appel effectué</span>
                                </c:if>
                                <button type="button"
                                    onclick="window.open('${pageContext.request.contextPath}/appel/print?idSeance=${seance.idSeance}', '_blank')"
                                    class="btn btn-outline-secondary no-print">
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

                                <form method="post" action="${pageContext.request.contextPath}/appel">
                                    <input type="hidden" name="idSeance" value="${seance.idSeance}" />

                                    <%-- ABJ --%>
                                        <c:if test="${not empty declarationMap}">
                                            <div class="appel-section-abj mb-4">
                                                <h3><i class="fas fa-check-circle"></i> Absences justifiées (ABJ)</h3>
                                                <p class="text-sm text-muted mb-3">Ces étudiants ont une déclaration
                                                    validée — statut enregistré automatiquement.</p>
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
                                                                <input type="hidden" name="idEtudiant"
                                                                    value="${e.id}" />
                                                                <input type="hidden" name="statut_${e.id}"
                                                                    value="ABSENT" />
                                                                <input type="hidden" name="annotation_${e.id}"
                                                                    value="ABJ" />
                                                                <tr>
                                                                    <td>
                                                                        <img src="${pageContext.request.contextPath}/userPhoto?idUser=${e.id}"
                                                                            alt="" class="appel-avatar"
                                                                            onerror="this.style.display='none';this.nextElementSibling.style.display='inline-flex';" />
                                                                        <span class="appel-avatar-fallback"
                                                                            style="display:none;">${fn:substring(e.prenom,0,1)}${fn:substring(e.nom,0,1)}</span>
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
                                                                    <td><span class="badge badge-abj"><i
                                                                                class="fas fa-check"></i> ABJ</span>
                                                                    </td>
                                                                    <td class="text-sm">${not empty decl.commentaire ?
                                                                        decl.commentaire : '—'}</td>
                                                                    <td class="text-sm text-muted">${decl.dateDebut} →
                                                                        ${decl.dateFin}</td>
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
                                                        <thead>
                                                            <tr>
                                                                <th>Étudiant</th>
                                                                <th>Statut</th>
                                                                <th>Annotation</th>
                                                                <th class="no-print"></th>
                                                            </tr>
                                                        </thead>
                                                        <tbody>
                                                            <c:forEach var="e" items="${etudiants}">
                                                                <c:set var="decl" value="${declarationMap[e.id]}" />
                                                                <c:if test="${empty decl}">
                                                                    <c:set var="p" value="${presenceMap[e.id]}" />
                                                                    <c:set var="isPonctuel"
                                                                        value="${p != null and p.annotation == 'changement de groupe'}" />
                                                                    <input type="hidden" name="idEtudiant"
                                                                        value="${e.id}" />
                                                                    <tr
                                                                        class="${isPonctuel ? 'ponctuel-row' : ''} ${p!=null and p.statut=='ABSENT' ? 'row-absent' : (p!=null and p.statut=='EN_RETARD' ? 'row-retard' : '')}">
                                                                        <td>
                                                                            <div class="appel-student">
                                                                                <img src="${pageContext.request.contextPath}/userPhoto?idUser=${e.id}"
                                                                                    alt="" class="appel-avatar"
                                                                                    onerror="this.style.display='none';this.nextElementSibling.style.display='inline-flex';" />
                                                                                <span class="appel-avatar-fallback"
                                                                                    style="display:none;">${fn:substring(e.prenom,0,1)}${fn:substring(e.nom,0,1)}</span>
                                                                                <div class="appel-student-text">
                                                                                    <span
                                                                                        class="appel-student-name">${e.prenom}
                                                                                        ${e.nom}</span>
                                                                                    <c:set var="history"
                                                                                        value="${historyMap[e.id]}" />
                                                                                    <c:if
                                                                                        test="${not empty history and history.total > 0}">
                                                                                        <span
                                                                                            class="appel-history ${history.levelCss}">
                                                                                            <span
                                                                                                class="appel-history-gauge"
                                                                                                aria-hidden="true">
                                                                                                <i
                                                                                                    class="${history.level >= 1 ? 'filled' : ''}"></i>
                                                                                                <i
                                                                                                    class="${history.level >= 2 ? 'filled' : ''}"></i>
                                                                                                <i
                                                                                                    class="${history.level >= 3 ? 'filled' : ''}"></i>
                                                                                            </span>
                                                                                            <span
                                                                                                class="appel-history-count"><strong>${history.total}</strong>
                                                                                                infractions</span>
                                                                                            <span
                                                                                                class="appel-history-label">${history.absences}
                                                                                                abs. /
                                                                                                ${history.retards}
                                                                                                ret. -
                                                                                                ${history.label}</span>
                                                                                        </span>
                                                                                    </c:if>
                                                                                </div>
                                                                                <c:if test="${isPonctuel}"><span
                                                                                        class="ponctuel-badge">Ponctuel</span>
                                                                                </c:if>
                                                                            </div>
                                                                        </td>
                                                                        <td>
                                                                            <div class="radio-group">
                                                                                <label><input type="radio"
                                                                                        name="statut_${e.id}"
                                                                                        value="PRESENT" ${(p==null or
                                                                                        p.statut=='PRESENT' )
                                                                                        ?'checked':''} /> <span
                                                                                        class="text-success">Présent</span></label>
                                                                                <label><input type="radio"
                                                                                        name="statut_${e.id}"
                                                                                        value="EN_RETARD" ${(p!=null and
                                                                                        p.statut=='EN_RETARD'
                                                                                        )?'checked':''} /> <span
                                                                                        class="text-warning">Retard</span></label>
                                                                                <label><input type="radio"
                                                                                        name="statut_${e.id}"
                                                                                        value="ABSENT" ${(p!=null and
                                                                                        p.statut=='ABSENT' )
                                                                                        ?'checked':''} /> <span
                                                                                        class="text-danger">Absent</span></label>
                                                                            </div>
                                                                            <span class="print-statut">
                                                                                <c:choose>
                                                                                    <c:when
                                                                                        test="${p!=null and p.statut=='EN_RETARD'}">
                                                                                        En retard</c:when>
                                                                                    <c:when
                                                                                        test="${p!=null and p.statut=='ABSENT'}">
                                                                                        Absent</c:when>
                                                                                    <c:otherwise>Présent</c:otherwise>
                                                                                </c:choose>
                                                                            </span>
                                                                        </td>
                                                                        <td>
                                                                            <input type="text" name="annotation_${e.id}"
                                                                                value="${p!=null?p.annotation:''}"
                                                                                class="form-control"
                                                                                style="width:220px;"
                                                                                placeholder="Commentaire…" />
                                                                            <span
                                                                                class="print-annot">${p!=null?p.annotation:''}</span>
                                                                        </td>
                                                                        <td class="no-print">
                                                                            <c:if test="${isPonctuel}">
                                                                                <button type="submit"
                                                                                    formaction="${pageContext.request.contextPath}/appel/etudiant-ponctuel?idSeance=${seance.idSeance}&amp;idEtudiant=${e.id}&amp;actionPonctuelle=retirerPonctuel"
                                                                                    formmethod="post"
                                                                                    class="btn btn-outline-danger btn-sm"
                                                                                    onclick="return confirm('Retirer ?');"><i
                                                                                        class="fas fa-times"></i></button>
                                                                            </c:if>
                                                                        </td>
                                                                    </tr>
                                                                </c:if>
                                                            </c:forEach>
                                                            <%-- Ponctuels=présences avec
                                                                annotation 'changement de groupe' --%>
                                                                <c:forEach var="pres"
                                                                    items="${presenceDaoAppel.listBySeance(seance)}">
                                                                    <c:if
                                                                        test="${pres.annotation eq 'changement de groupe'}">
                                                                        <c:set var="ep" value="${pres.etudiant}" />
                                                                        <input type="hidden" name="idEtudiant"
                                                                            value="${ep.id}" />
                                                                        <tr
                                                                            class="ponctuel-row ${pres.statut=='ABSENT' ? 'row-absent' : (pres.statut=='EN_RETARD' ? 'row-retard' : '')}">
                                                                            <td>
                                                                                <div class="appel-student">
                                                                                    <img src="${pageContext.request.contextPath}/userPhoto?idUser=${ep.id}"
                                                                                        alt="" class="appel-avatar"
                                                                                        onerror="this.style.display='none';this.nextElementSibling.style.display='inline-flex';" />
                                                                                    <span class="appel-avatar-fallback"
                                                                                        style="display:none;">${fn:substring(ep.prenom,0,1)}${fn:substring(ep.nom,0,1)}</span>
                                                                                    <div class="appel-student-text">
                                                                                        <span
                                                                                            class="appel-student-name">${ep.prenom}
                                                                                            ${ep.nom}</span>
                                                                                        <c:set var="history"
                                                                                            value="${historyMap[ep.id]}" />
                                                                                        <c:if
                                                                                            test="${not empty history and history.total > 0}">
                                                                                            <span
                                                                                                class="appel-history ${history.levelCss}">
                                                                                                <span
                                                                                                    class="appel-history-gauge"
                                                                                                    aria-hidden="true">
                                                                                                    <i
                                                                                                        class="${history.level >= 1 ? 'filled' : ''}"></i>
                                                                                                    <i
                                                                                                        class="${history.level >= 2 ? 'filled' : ''}"></i>
                                                                                                    <i
                                                                                                        class="${history.level >= 3 ? 'filled' : ''}"></i>
                                                                                                </span>
                                                                                                <span
                                                                                                    class="appel-history-count"><strong>${history.total}</strong>
                                                                                                    infractions</span>
                                                                                                <span
                                                                                                    class="appel-history-label">${history.absences}
                                                                                                    abs. /
                                                                                                    ${history.retards}
                                                                                                    ret. -
                                                                                                    ${history.label}</span>
                                                                                            </span>
                                                                                        </c:if>
                                                                                    </div>
                                                                                    <span
                                                                                        class="ponctuel-badge">Ponctuel</span>
                                                                                </div>
                                                                            </td>
                                                                            <td>
                                                                                <div class="radio-group">
                                                                                    <label><input type="radio"
                                                                                            name="statut_${ep.id}"
                                                                                            value="PRESENT"
                                                                                            ${pres.statut=='PRESENT'
                                                                                            ?'checked':''} /> <span
                                                                                            class="text-success">Présent</span></label>
                                                                                    <label><input type="radio"
                                                                                            name="statut_${ep.id}"
                                                                                            value="EN_RETARD"
                                                                                            ${pres.statut=='EN_RETARD'
                                                                                            ?'checked':''} /> <span
                                                                                            class="text-warning">Retard</span></label>
                                                                                    <label><input type="radio"
                                                                                            name="statut_${ep.id}"
                                                                                            value="ABSENT"
                                                                                            ${pres.statut=='ABSENT'
                                                                                            ?'checked':''} /> <span
                                                                                            class="text-danger">Absent</span></label>
                                                                                </div>
                                                                                <span class="print-statut">
                                                                                    <c:choose>
                                                                                        <c:when
                                                                                            test="${pres.statut=='EN_RETARD'}">
                                                                                            En retard</c:when>
                                                                                        <c:when
                                                                                            test="${pres.statut=='ABSENT'}">
                                                                                            Absent</c:when>
                                                                                        <c:otherwise>Présent
                                                                                        </c:otherwise>
                                                                                    </c:choose>
                                                                                </span>
                                                                            </td>
                                                                            <td>
                                                                                <input type="text"
                                                                                    name="annotation_${ep.id}"
                                                                                    value="${not empty pres.annotation ? pres.annotation : 'changement de groupe'}"
                                                                                    class="form-control"
                                                                                    style="width:220px;" />
                                                                                <span class="print-annot">${not empty
                                                                                    pres.annotation ? pres.annotation :
                                                                                    'changement de groupe'}</span>
                                                                            </td>
                                                                            <td class="no-print"><button type="submit"
                                                                                    formaction="${pageContext.request.contextPath}/appel/etudiant-ponctuel?idSeance=${seance.idSeance}&amp;idEtudiant=${ep.id}&amp;actionPonctuelle=retirerPonctuel"
                                                                                    formmethod="post"
                                                                                    class="btn btn-outline-danger btn-sm"
                                                                                    onclick="return confirm('Retirer ?');"><i
                                                                                        class="fas fa-times"></i></button>
                                                                            </td>
                                                                        </tr>
                                                                    </c:if>
                                                                </c:forEach>
                                                        </tbody>
                                                    </table>
                                                </div>
                                                <div class="mt-16 no-print">
                                                    <button type="submit" class="btn btn-primary"><i
                                                            class="fas fa-save"></i> Valider l'appel</button>
                                                </div>
                                            </div>
                                </form>

                                <%-- Ajout ponctuel (changement de groupe) — calcul inline pour rester compatible main
                                    --%>
                                    <div class="card-section appel-ponctuel-section">
                                        <div class="section-title"><i class="fas fa-user-plus"></i> Ajouter
                                            ponctuellement <small class="text-muted">(changement de groupe)</small>
                                        </div>
                                        <form method="post"
                                            action="${pageContext.request.contextPath}/appel/etudiant-ponctuel"
                                            class="form-inline">
                                            <input type="hidden" name="actionPonctuelle" value="ajouterPonctuel" />
                                            <input type="hidden" name="idSeance" value="${seance.idSeance}" />
                                            <div class="form-group" style="flex:1;max-width:360px;">
                                                <select name="idEtudiant" class="form-control" required>
                                                    <option value="">— Sélectionner un étudiant —</option>
                                                    <c:forEach var="u" items="${userDaoAppel.list()}">
                                                        <c:if
                                                            test="${u.role.name() eq 'ELEVEFI' or u.role.name() eq 'ELEVEFA'}">
                                                            <c:set var="dejaInscrit" value="false" />
                                                            <c:forEach var="officiel" items="${etudiants}">
                                                                <c:if test="${officiel.id == u.id}">
                                                                    <c:set var="dejaInscrit" value="true" />
                                                                </c:if>
                                                            </c:forEach>
                                                            <c:set var="dejaPresence"
                                                                value="${presenceDaoAppel.findBySeanceAndEtudiant(seance.idSeance, u.id)}" />
                                                            <c:if test="${not dejaInscrit and empty dejaPresence}">
                                                                <option value="${u.id}">${fn:toUpperCase(u.nom)}
                                                                    ${u.prenom} (${u.role.name() eq 'ELEVEFI' ? 'FI' :
                                                                    'FA'})</option>
                                                            </c:if>
                                                        </c:if>
                                                    </c:forEach>
                                                </select>
                                            </div>
                                            <button type="submit" class="btn btn-primary"><i class="fas fa-plus"></i>
                                                Ajouter</button>
                                        </form>
                                    </div>

                            </c:otherwise>
                        </c:choose>
                    </div>
                    <jsp:include page="/WEB-INF/jsp/partials/scripts.jsp" />
                </body>

                </html>