<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html lang="fr">
<head>
    <title>${groupe.nomGroupe} — IPM Scolarité</title>
    <jsp:include page="/WEB-INF/jsp/partials/head.jsp"/>
</head>
<body>
<jsp:include page="/WEB-INF/jsp/partials/navbar.jsp"/>
<div class="page-wrapper">
    <a href="${pageContext.request.contextPath}/classe?idClasse=${groupe.classe.idClasse}" class="back-link"><i class="fas fa-arrow-left"></i> Retour à ${groupe.classe.nomClasse}</a>
    <div class="page-header">
        <h1 class="page-title"><i class="fas fa-users"></i> ${groupe.nomGroupe}</h1>
        <form method="post" action="${pageContext.request.contextPath}/groupe-eleves" class="form-inline">
            <input type="hidden" name="action" value="rename"/>
            <input type="hidden" name="idGroupe" value="${groupe.idGroupe}"/>
            <input type="text" name="nomGroupe" value="${groupe.nomGroupe}" class="form-control" style="width:160px;" required/>
            <button type="submit" class="btn btn-secondary btn-sm ml-2"><i class="fas fa-save"></i> Renommer</button>
        </form>
    </div>
    <p class="text-muted text-sm mb-3">
        <i class="fas fa-info-circle"></i> Classe parente : <strong>${groupe.classe.nomClasse}</strong>
        — Seuls les élèves de la classe peuvent être ajoutés à ce groupe.
    </p>
    <div class="card-section">
        <div class="table-responsive">
        <table class="miage-table">
            <thead><tr><th>Prénom</th><th>Nom</th><th>E-mail</th><th class="text-center">Statut</th><th class="text-center">Action</th></tr></thead>
            <tbody>
            <c:forEach var="e" items="${classeEleves}">
                <c:set var="dansGroupe" value="false"/>
                <c:forEach var="gp_e" items="${groupe.eleves}">
                    <c:if test="${gp_e.id == e.id}"><c:set var="dansGroupe" value="true"/></c:if>
                </c:forEach>
                <tr>
                    <td>${e.prenom}</td><td>${e.nom}</td><td class="text-sm text-muted">${e.mail}</td>
                    <td class="text-center">
                        <c:choose>
                            <c:when test="${dansGroupe}">
                                <span class="badge badge-valide">Dans le groupe</span>
                            </c:when>
                            <c:when test="${dejaAssignesIds.contains(e.id)}">
                                <span class="badge badge-danger">Autre groupe</span>
                            </c:when>
                            <c:otherwise>
                                <span class="badge badge-pending">Non assigné</span>
                            </c:otherwise>
                        </c:choose>
                    </td>
                    <td class="text-center">
                        <c:choose>
                            <%-- Élève dans CE groupe --%>
                            <c:when test="${dansGroupe}">
                                <form method="post" action="${pageContext.request.contextPath}/groupe-eleves">
                                    <input type="hidden" name="action" value="remove"/>
                                    <input type="hidden" name="idGroupe" value="${groupe.idGroupe}"/>
                                    <input type="hidden" name="idUser" value="${e.id}"/>
                                    <button type="submit" class="btn btn-outline-danger btn-sm">
                                        <i class="fas fa-times"></i> Retirer
                                    </button>
                                </form>
                            </c:when>
                            <%-- Élève déjà dans un AUTRE groupe --%>
                            <c:when test="${dejaAssignesIds.contains(e.id)}">
                                <button class="btn btn-secondary btn-sm" disabled title="Déjà dans un autre groupe">
                                    <i class="fas fa-ban"></i> Indisponible
                                </button>
                            </c:when>
                            <%-- Élève libre --%>
                            <c:otherwise>
                                <form method="post" action="${pageContext.request.contextPath}/groupe-eleves">
                                    <input type="hidden" name="action" value="add"/>
                                    <input type="hidden" name="idGroupe" value="${groupe.idGroupe}"/>
                                    <input type="hidden" name="idUser" value="${e.id}"/>
                                    <button type="submit" class="btn btn-success btn-sm">
                                        <i class="fas fa-plus"></i> Ajouter
                                    </button>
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
