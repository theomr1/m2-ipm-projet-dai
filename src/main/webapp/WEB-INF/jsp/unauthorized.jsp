<%@ page contentType="text/html;charset=UTF-8" %>
<!DOCTYPE html>
<html lang="fr">
<head>
    <title>Accès interdit — IPM Scolarité</title>
    <jsp:include page="/WEB-INF/jsp/partials/head.jsp"/>
</head>
<body style="padding-top:0;">
<div class="error-page">
    <div>
        <i class="fas fa-ban fa-3x text-primary mb-3"></i>
        <h1>403</h1>
        <p>Vous n'avez pas les droits pour accéder à cette page.</p>
        <button onclick="window.history.back()" class="btn btn-outline-primary mr-2">
            <i class="fas fa-arrow-left"></i> Retour
        </button>
        <a href="${pageContext.request.contextPath}/home" class="btn btn-primary">
            <i class="fas fa-home"></i> Accueil
        </a>
    </div>
</div>
<jsp:include page="/WEB-INF/jsp/partials/scripts.jsp"/>
</body>
</html>
