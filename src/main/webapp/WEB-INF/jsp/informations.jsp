<%@ page contentType="text/html;charset=UTF-8" %>
<!DOCTYPE html>
<html lang="fr">
<head>
    <title>${title} — UT Capitole</title>
    <jsp:include page="/WEB-INF/jsp/partials/head.jsp"/>
</head>
<body style="padding-top:0;">
<div class="error-page">
    <div class="card-section text-center py-5 px-5">
        <i class="fas fa-3x text-primary mb-3"></i>
        <p>${titleInfo}<p>
        <a href="${pageContext.request.contextPath}/connection" class="btn btn-primary">
            <i class="fas fa-home"></i> Connexion
        </a>
    </div>
</div>
<jsp:include page="/WEB-INF/jsp/partials/scripts.jsp"/>
</body>
</html>
