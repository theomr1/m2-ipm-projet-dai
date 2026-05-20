<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html lang="fr">
<head>
    <title>Groupes — IPM Scolarité</title>
    <jsp:include page="/WEB-INF/jsp/partials/head.jsp"/>
</head>
<body>
<jsp:include page="/WEB-INF/jsp/partials/navbar.jsp"/>
<div class="page-wrapper">
    <div class="page-header">
        <h1 class="page-title"><i class="fas fa-users"></i> Groupes de TD</h1>
    </div>
    <div class="card-section">
        <c:if test="${not readOnly}">
        <div class="section-title"><i class="fas fa-plus-circle"></i> Nouveau groupe</div>
        <form method="post" action="${pageContext.request.contextPath}/groupes" class="form-inline mb-4">
            <input type="hidden" name="action" value="create"/>
            <div class="form-group" style="flex:1;max-width:220px;">
                <input type="text" name="nomGroupe" class="form-control" placeholder="Ex : TD1" required/>
            </div>
            <div class="form-group" style="flex:1;max-width:260px;">
                <select name="idClasse" class="form-control" required>
                    <option value="">— Choisir une classe —</option>
                    <c:forEach var="cl" items="${classes}">
                        <option value="${cl.idClasse}">${cl.nomClasse}</option>
                    </c:forEach>
                </select>
            </div>
            <button type="submit" class="btn btn-primary"><i class="fas fa-plus"></i> Créer</button>
        </form>
        <hr class="divider">
        </c:if>
        <div class="section-title"><i class="fas fa-list"></i> Groupes existants</div>
        <c:choose>
            <c:when test="${empty groupes}"><p class="empty-state">Aucun groupe créé.</p></c:when>
            <c:otherwise>
            <div class="table-responsive">
            <table class="miage-table">
                <thead><tr>
                    <th>Nom</th><th>Classe</th><th class="text-center">Élèves</th>
                    <c:if test="${not readOnly}"><th></th></c:if>
                    <th></th>
                    <c:if test="${not readOnly}"><th></th></c:if>
                </tr></thead>
                <tbody>
                <c:forEach var="g" items="${groupes}">
                    <tr>
                        <td class="text-bold">${g.nomGroupe}</td>
                        <td><span class="badge badge-abj">${g.classe.nomClasse}</span></td>
                        <td class="text-center">${g.eleves.size()}</td>
                        <c:if test="${not readOnly}">
                        <td><form method="post" action="${pageContext.request.contextPath}/groupes" style="display:flex;gap:6px;">
                            <input type="hidden" name="action" value="update"/><input type="hidden" name="id" value="${g.idGroupe}"/>
                            <input type="text" name="nomGroupe" value="${g.nomGroupe}" class="form-control" style="width:130px;" required/>
                            <button type="submit" class="btn btn-secondary btn-sm"><i class="fas fa-save"></i></button>
                        </form></td>
                        </c:if>
                        <td><a href="${pageContext.request.contextPath}/groupe-eleves?idGroupe=${g.idGroupe}" class="btn btn-outline-primary btn-sm"><i class="fas fa-user-friends"></i> Élèves</a></td>
                        <c:if test="${not readOnly}">
                        <td><form method="post" action="${pageContext.request.contextPath}/groupes">
                            <input type="hidden" name="action" value="delete"/><input type="hidden" name="id" value="${g.idGroupe}"/>
                            <button type="submit" class="btn btn-outline-danger btn-sm" onclick="return confirm('Supprimer ?');"><i class="fas fa-trash"></i></button>
                        </form></td>
                        </c:if>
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
