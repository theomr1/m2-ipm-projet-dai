<%@ page contentType="text/html;charset=UTF-8" %>
<!DOCTYPE html>
<html lang="fr">
<head>
    <title>Erreur — IPM Scolarité</title>
    <jsp:include page="/WEB-INF/jsp/partials/head.jsp"/>
</head>
<body style="padding-top:0;">
<div class="error-page">
    <div>
        <i class="fas fa-exclamation-triangle fa-3x text-primary mb-3"></i>
        <h1>Oups !</h1>
        <p>Une erreur inattendue s'est produite.</p>
        <a href="javascript:history.back()" class="btn btn-outline-primary mr-2">
            <i class="fas fa-arrow-left"></i> Retour
        </a>
        <a href="${pageContext.request.contextPath}/home" class="btn btn-primary">
            <i class="fas fa-home"></i> Accueil
        </a>
    </div>
</div>
<jsp:include page="/WEB-INF/jsp/partials/scripts.jsp"/>
</body>
</html>
