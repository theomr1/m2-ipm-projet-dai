<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html lang="fr">
<head>
    <title>Classes — IPM Scolarité</title>
    <jsp:include page="/WEB-INF/jsp/partials/head.jsp"/>
</head>
<body>
<jsp:include page="/WEB-INF/jsp/partials/navbar.jsp"/>
<div class="page-wrapper">
    <div class="page-header">
        <h1 class="page-title"><i class="fas fa-chalkboard"></i> Gestion des classes</h1>
    </div>
    <div class="card-section">
        <c:if test="${not readOnly}">
        <div class="section-title"><i class="fas fa-plus-circle"></i> Nouvelle classe</div>
        <form method="post" action="${pageContext.request.contextPath}/classes" class="form-inline mb-4">
            <input type="hidden" name="action" value="create"/>
            <div class="form-group" style="flex:1;max-width:320px;">
                <input type="text" name="nomClasse" class="form-control" placeholder="Ex : M2 MIAGE FI" required/>
            </div>
            <button type="submit" class="btn btn-primary"><i class="fas fa-plus"></i> Créer</button>
        </form>
        <hr class="divider">
        </c:if>
        <div class="section-title"><i class="fas fa-list"></i> Classes existantes</div>
        <c:choose>
            <c:when test="${empty classes}"><p class="empty-state">Aucune classe créée.</p></c:when>
            <c:otherwise>
            <div class="table-responsive">
            <table class="miage-table">
                <thead><tr><th>Nom</th><th class="text-center">Élèves</th><th></th><c:if test="${not readOnly}"><th></th></c:if></tr></thead>
                <tbody>
                <c:forEach var="cl" items="${classes}">
                    <tr>
                        <td class="text-bold">${cl.nomClasse}</td>
                        <td class="text-center"><span class="badge badge-abj">${cl.eleves.size()}</span></td>
                        <td><a href="${pageContext.request.contextPath}/classe?idClasse=${cl.idClasse}" class="btn btn-outline-primary btn-sm"><i class="fas fa-users"></i> Gérer</a></td>
                        <c:if test="${not readOnly}">
                        <td><form method="post" action="${pageContext.request.contextPath}/classes">
                            <input type="hidden" name="action" value="delete"/><input type="hidden" name="id" value="${cl.idClasse}"/>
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
