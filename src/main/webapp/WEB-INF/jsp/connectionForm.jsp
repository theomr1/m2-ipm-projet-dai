<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html lang="fr">
<head>
    <title>Connexion — IPM Scolarité</title>
    <jsp:include page="/WEB-INF/jsp/partials/head.jsp"/>
</head>
<body style="padding-top:0;">
<div class="auth-page">
    <div class="auth-card">
        <div class="text-center mb-4">
            <i class="fas fa-university fa-2x text-primary"></i>
            <h1 class="auth-title mt-2">IPM Scolarité</h1>
            <p class="auth-subtitle">Connectez-vous à votre espace</p>
        </div>

        <c:if test="${not empty sessionScope.error_msg}">
            <div class="alert alert-danger">
                <i class="fas fa-exclamation-circle"></i> ${sessionScope.error_msg}
            </div>
        </c:if>

        <form method="post" action="${pageContext.request.contextPath}/connection">
            <div class="form-group">
                <label class="form-label"><i class="fas fa-envelope text-primary"></i> Adresse e-mail</label>
                <input type="email" name="email" class="form-control"
                       placeholder="prenom.nom@universite.fr" required autofocus/>
            </div>
            <div class="form-group">
                <label class="form-label"><i class="fas fa-lock text-primary"></i> Mot de passe</label>
                <input type="password" name="pwd" class="form-control" placeholder="••••••••" required/>
            </div>
            <button type="submit" class="btn btn-primary btn-block mt-3">
                <i class="fas fa-sign-in-alt"></i> Se connecter
            </button>
        </form>

        <hr class="auth-divider">
        <div class="auth-footer">
            <a href="${pageContext.request.contextPath}/forgot-password">Mot de passe oublié ?</a>
            &nbsp;·&nbsp;
            <a href="${pageContext.request.contextPath}/registration">Créer un compte</a>
        </div>
    </div>
</div>
<jsp:include page="/WEB-INF/jsp/partials/scripts.jsp"/>
</body>
</html>
