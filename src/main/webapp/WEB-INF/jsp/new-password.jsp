<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html lang="fr">
<head>
    <title>Nouveau mot de passe — IPM Scolarité</title>
    <jsp:include page="/WEB-INF/jsp/partials/head.jsp"/>
</head>
<body style="padding-top:0;">
<div class="auth-page">
    <div class="auth-card">
        <div class="text-center mb-4">
            <i class="fas fa-lock fa-2x text-primary"></i>
            <h1 class="auth-title mt-2">Nouveau mot de passe</h1>
            <p class="auth-subtitle">Choisissez un mot de passe sécurisé (8 caractères minimum).</p>
        </div>

        <c:if test="${not empty error}">
            <div class="alert alert-danger">
                <i class="fas fa-exclamation-circle"></i> ${error}
            </div>
        </c:if>

        <form method="post" action="${pageContext.request.contextPath}/reset-password">
            <input type="hidden" name="token" value="${token}"/>
            <div class="form-group">
                <label class="form-label"><i class="fas fa-lock text-primary"></i> Nouveau mot de passe</label>
                <input type="password" name="password" class="form-control"
                       placeholder="••••••••" minlength="8" required/>
            </div>
            <div class="form-group">
                <label class="form-label"><i class="fas fa-lock text-primary"></i> Confirmer le mot de passe</label>
                <input type="password" name="confirmPassword" class="form-control"
                       placeholder="••••••••" minlength="8" required/>
            </div>
            <button type="submit" class="btn btn-primary btn-block">
                <i class="fas fa-save"></i> Enregistrer le mot de passe
            </button>
        </form>
    </div>
</div>
<jsp:include page="/WEB-INF/jsp/partials/scripts.jsp"/>
</body>
</html>
