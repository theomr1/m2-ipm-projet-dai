<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html lang="fr">
<head>
    <title>Inscription — IPM Scolarité</title>
    <jsp:include page="/WEB-INF/jsp/partials/head.jsp"/>
</head>
<body style="padding-top:0;">
<div class="auth-page">
    <div class="auth-card auth-card-wide">
        <div class="text-center mb-4">
            <i class="fas fa-user-plus fa-2x text-primary"></i>
            <h1 class="auth-title mt-2">Créer un compte</h1>
            <p class="auth-subtitle">Rejoignez la plateforme IPM Scolarité</p>
        </div>

        <c:if test="${not empty sessionScope.error_msg}">
            <div class="alert alert-danger">
                <i class="fas fa-exclamation-circle"></i> ${sessionScope.error_msg}
            </div>
        </c:if>

        <form method="post" action="${pageContext.request.contextPath}/registration"
              enctype="multipart/form-data">
            <div class="form-row form-row-2">
                <div class="form-group">
                    <label class="form-label">Prénom</label>
                    <input type="text" name="prenom" class="form-control" placeholder="Jean" required/>
                </div>
                <div class="form-group">
                    <label class="form-label">Nom</label>
                    <input type="text" name="nom" class="form-control" placeholder="Dupont" required/>
                </div>
            </div>
            <div class="form-row form-row-2">
                <div class="form-group">
                    <label class="form-label"><i class="fas fa-envelope text-primary"></i> E-mail</label>
                    <input type="email" name="email" class="form-control"
                           placeholder="prenom.nom@universite.fr" required/>
                </div>
                <div class="form-group">
                    <label class="form-label"><i class="fas fa-calendar text-primary"></i> Date de naissance</label>
					
					<jsp:useBean id="now" class="java.util.Date" />
										<fmt:formatDate value="${now}" pattern="yyyy-MM-dd" var="todayString" />

                    <input type="date" name="birthdate" class="form-control" max="${todayString}" required/>
                </div>
            </div>
            <div class="form-row form-row-2">
                <div class="form-group">
                    <label class="form-label"><i class="fas fa-lock text-primary"></i> Mot de passe <small class="text-muted">(8 car. min.)</small></label>
                    <input type="password" name="pwd" class="form-control"
                           placeholder="••••••••" minlength="8" required/>
                </div>
                <div class="form-group">
                    <label class="form-label"><i class="fas fa-image text-primary"></i> Photo de profil</label>
                    <input type="file" name="picture" class="form-control"
                           accept="image/png, image/jpeg"/>
                </div>
            </div>

            <hr class="auth-divider">
            <div class="d-flex gap-8">
                <button type="submit" class="btn btn-primary flex-1">
                    <i class="fas fa-user-plus"></i> Créer le compte
                </button>
                <a href="${pageContext.request.contextPath}/connection" class="btn btn-secondary">
                    Annuler
                </a>
            </div>
        </form>

        <div class="auth-footer">
            Déjà un compte ? <a href="${pageContext.request.contextPath}/connection">Se connecter</a>
        </div>
    </div>
</div>
<jsp:include page="/WEB-INF/jsp/partials/scripts.jsp"/>
</body>
</html>
