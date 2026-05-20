<%@ page contentType="text/html;charset=UTF-8" %>
<!DOCTYPE html>
<html lang="fr">
<head>
    <title>Mot de passe oublié — IPM Scolarité</title>
    <jsp:include page="/WEB-INF/jsp/partials/head.jsp"/>
</head>
<body style="padding-top:0;">
<div class="auth-page">
    <div class="auth-card">
        <div class="text-center mb-4">
            <i class="fas fa-key fa-2x text-primary"></i>
            <h1 class="auth-title mt-2">Mot de passe oublié</h1>
            <p class="auth-subtitle">Saisissez votre adresse e-mail pour recevoir un lien de réinitialisation.</p>
        </div>

        <form method="post" action="${pageContext.request.contextPath}/forgot-password">
            <div class="form-group">
                <label class="form-label"><i class="fas fa-envelope text-primary"></i> Adresse e-mail</label>
                <input type="email" name="email" class="form-control"
                       placeholder="prenom.nom@universite.fr" required autofocus/>
            </div>
            <button type="submit" class="btn btn-primary btn-block">
                <i class="fas fa-paper-plane"></i> Envoyer le lien
            </button>
        </form>

        <div class="auth-footer">
            <a href="${pageContext.request.contextPath}/connection">
                <i class="fas fa-arrow-left"></i> Retour à la connexion
            </a>
        </div>
    </div>
</div>
<jsp:include page="/WEB-INF/jsp/partials/scripts.jsp"/>
</body>
</html>
