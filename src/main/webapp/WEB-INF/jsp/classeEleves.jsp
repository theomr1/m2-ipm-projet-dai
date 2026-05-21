<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html lang="fr">
<head>
    <title>Élèves de la classe — IPM Scolarité</title>
    <jsp:include page="/WEB-INF/jsp/partials/head.jsp"/>
</head>
<body>
<jsp:include page="/WEB-INF/jsp/partials/navbar.jsp"/>
<div class="page-wrapper">
    <a href="${pageContext.request.contextPath}/classes" class="back-link"><i class="fas fa-arrow-left"></i> Retour aux classes</a>
    <div class="page-header">
        <h1 class="page-title"><i class="fas fa-users"></i> Élèves — ${classe.nomClasse}</h1>
    </div>
    <div class="card-section">
        <div class="table-responsive">
        <table class="miage-table">
            <thead><tr><th>Prénom</th><th>Nom</th><th>E-mail</th><th class="text-center">Statut</th><th class="text-center">Action</th></tr></thead>
            <tbody>
            <c:forEach var="u" items="${utilisateurs}">
                <c:set var="inscrit" value="false"/>
                <c:forEach var="e" items="${classe.eleves}">
                    <c:if test="${e.id == u.id}"><c:set var="inscrit" value="true"/></c:if>
                </c:forEach>
                <tr>
                    <td>${u.prenom}</td><td>${u.nom}</td><td class="text-sm text-muted">${u.mail}</td>
                    <td class="text-center">
                        <c:choose>
                            <c:when test="${inscrit}"><span class="badge badge-valide">Dans la classe</span></c:when>
                            <c:otherwise><span class="badge badge-refuse">Non inscrit</span></c:otherwise>
                        </c:choose>
                    </td>
                    <td class="text-center">
                        <c:choose>
                            <c:when test="${inscrit}">
                                <form method="post" action="${pageContext.request.contextPath}/classe-eleves">
                                    <input type="hidden" name="action" value="remove"/>
                                    <input type="hidden" name="idClasse" value="${classe.idClasse}"/>
                                    <input type="hidden" name="idUser" value="${u.id}"/>
                                    <button type="submit" class="btn btn-outline-danger btn-sm"><i class="fas fa-times"></i> Retirer</button>
                                </form>
                            </c:when>
                            <c:otherwise>
                                <form method="post" action="${pageContext.request.contextPath}/classe-eleves">
                                    <input type="hidden" name="action" value="add"/>
                                    <input type="hidden" name="idClasse" value="${classe.idClasse}"/>
                                    <input type="hidden" name="idUser" value="${u.id}"/>
                                    <button type="submit" class="btn btn-outline-primary btn-sm"><i class="fas fa-plus"></i> Ajouter</button>
                                </form>
                            </c:otherwise>
                        </c:choose>
                    </td>
                </tr>
            </c:forEach>
            </tbody>
        </table>
        </div>
    </div>
</div>
<jsp:include page="/WEB-INF/jsp/partials/scripts.jsp"/>
</body>
</html>
