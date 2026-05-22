<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html lang="fr">
<head>
    <title>${classe.nomClasse} — UT Capitole</title>
    <jsp:include page="/WEB-INF/jsp/partials/head.jsp"/>
</head>
<body>
<jsp:include page="/WEB-INF/jsp/partials/navbar.jsp"/>
<div class="page-wrapper">
    <a href="${pageContext.request.contextPath}/classes" class="back-link"><i class="fas fa-arrow-left"></i> Retour aux classes</a>
    <div class="page-header">
        <h1 class="page-title"><i class="fas fa-chalkboard"></i> ${classe.nomClasse}</h1>
        <form method="post" action="${pageContext.request.contextPath}/classe" class="form-inline">
            <input type="hidden" name="action" value="rename-class"/>
            <input type="hidden" name="idClasse" value="${classe.idClasse}"/>
            <input type="text" name="nomClasse" value="${classe.nomClasse}" class="form-control" style="width:200px;" required/>
            <button type="submit" class="btn btn-secondary btn-sm ml-2"><i class="fas fa-save"></i> Renommer</button>
        </form>
    </div>

    <%-- Section élèves --%>
    <div class="card-section">
        <div class="section-title"><i class="fas fa-user-graduate"></i> Élèves inscrits (${classe.eleves.size()})</div>
        <form method="post" action="${pageContext.request.contextPath}/classe" class="form-inline mb-4">
            <input type="hidden" name="action" value="add-eleve"/>
            <input type="hidden" name="idClasse" value="${classe.idClasse}"/>
            <div class="form-group" style="flex:1;max-width:360px;">
                <div class="ms-wrapper ms-dropup" id="ms-classe-eleve"
                     data-single="true" data-name="idUser"
                     data-placeholder="— Choisir un étudiant à ajouter —">
                    <div class="ms-control" onclick="msToggle('ms-classe-eleve')">
                        <div class="ms-tags" id="ms-classe-eleve-tags">
                            <span class="ms-placeholder" id="ms-classe-eleve-placeholder">— Choisir un étudiant à ajouter —</span>
                        </div>
                        <span class="ms-chevron">&#9660;</span>
                    </div>
                    <div class="ms-dropdown">
                        <div class="ms-search-wrap">
                            <input type="text" class="ms-search" placeholder="Rechercher…"
                                   oninput="msFilter('ms-classe-eleve', this.value)"
                                   onclick="event.stopPropagation()"/>
                        </div>
                        <ul class="ms-list" id="ms-classe-eleve-list">
                            <c:forEach var="u" items="${notEnrolled}">
                                <c:if test="${u.role == 'ELEVEFI' or u.role == 'ELEVEFA'}">
                                    <li data-value="${u.id}"
                                        data-label="${u.prenom} ${u.nom}"
                                        data-search="${u.prenom} ${u.nom}"
                                        onclick="msToggleItem('ms-classe-eleve', this)">
                                        ${u.prenom} ${u.nom}
                                        <small class="text-muted">(${u.role.name})</small>
                                    </li>
                                </c:if>
                            </c:forEach>
                        </ul>
                    </div>
                </div>
                <div id="ms-classe-eleve-inputs"></div>
            </div>
            <button type="submit" class="btn btn-primary"><i class="fas fa-user-plus"></i> Ajouter</button>
        </form>
        <c:choose>
            <c:when test="${empty classe.eleves}"><p class="empty-state">Aucun élève inscrit.</p></c:when>
            <c:otherwise>
            <div class="table-responsive">
            <table class="miage-table">
                <thead><tr><th>Prénom</th><th>Nom</th><th>E-mail</th><th class="text-center">Retirer</th></tr></thead>
                <tbody>
                <c:forEach var="e" items="${classe.eleves}">
                    <tr>
                        <td>${e.prenom}</td><td>${e.nom}</td><td class="text-muted text-sm">${e.mail}</td>
                        <td class="text-center">
                            <form method="post" action="${pageContext.request.contextPath}/classe">
                                <input type="hidden" name="action" value="remove-eleve"/>
                                <input type="hidden" name="idClasse" value="${classe.idClasse}"/>
                                <input type="hidden" name="idUser" value="${e.id}"/>
                                <button type="submit" class="btn btn-outline-danger btn-sm"><i class="fas fa-times"></i></button>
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

    <%-- Section groupes --%>
    <div class="card-section">
        <div class="section-title"><i class="fas fa-sitemap"></i> Groupes de TD (${classe.groupes.size()})</div>
        <form method="post" action="${pageContext.request.contextPath}/classe" class="form-inline mb-4">
            <input type="hidden" name="action" value="create-groupe"/>
            <input type="hidden" name="idClasse" value="${classe.idClasse}"/>
            <div class="form-group" style="flex:1;max-width:220px;">
                <input type="text" name="nomGroupe" class="form-control" placeholder="Ex : TD1" required/>
            </div>
            <button type="submit" class="btn btn-primary"><i class="fas fa-plus"></i> Créer</button>
        </form>
        <c:choose>
            <c:when test="${empty classe.groupes}"><p class="empty-state">Aucun groupe créé.</p></c:when>
            <c:otherwise>
            <div class="table-responsive">
            <table class="miage-table">
                <thead><tr><th>Nom</th><th class="text-center">Élèves</th><th></th><th></th></tr></thead>
                <tbody>
                <c:forEach var="g" items="${classe.groupes}">
                    <tr>
                        <td>
                            <form method="post" action="${pageContext.request.contextPath}/classe" style="display:flex;gap:6px;">
                                <input type="hidden" name="action" value="rename-groupe"/>
                                <input type="hidden" name="idGroupe" value="${g.idGroupe}"/>
                                <input type="hidden" name="idClasse" value="${classe.idClasse}"/>
                                <input type="text" name="nomGroupe" value="${g.nomGroupe}" class="form-control" style="width:130px;" required/>
                                <button type="submit" class="btn btn-secondary btn-sm"><i class="fas fa-save"></i></button>
                            </form>
                        </td>
                        <td class="text-center"><span class="badge badge-abj">${g.eleves.size()}</span></td>
                        <td><a href="${pageContext.request.contextPath}/groupe-eleves?idGroupe=${g.idGroupe}" class="btn btn-outline-primary btn-sm"><i class="fas fa-user-friends"></i> Élèves</a></td>
                        <td><form method="post" action="${pageContext.request.contextPath}/classe">
                            <input type="hidden" name="action" value="delete-groupe"/>
                            <input type="hidden" name="idGroupe" value="${g.idGroupe}"/>
                            <input type="hidden" name="idClasse" value="${classe.idClasse}"/>
                            <button type="submit" class="btn btn-outline-danger btn-sm" onclick="return confirm('Supprimer ?');"><i class="fas fa-trash"></i></button>
                        </form></td>
                    </tr>
                </c:forEach>
                </tbody>
            </table>
            </div>
            </c:otherwise>
        </c:choose>
    </div>
</div>
<jsp:include page="/WEB-INF/jsp/partials/scripts.jsp"/>
</body>
</html>
