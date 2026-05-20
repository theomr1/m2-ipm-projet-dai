<%@ page pageEncoding="UTF-8" contentType="text/html; charset=UTF-8" %>
<%@ page import="miage.metier.User" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html lang="fr">
<head>
    <title>Mon profil — IPM Scolarité</title>
    <jsp:include page="/WEB-INF/jsp/partials/head.jsp"/>
</head>
<body>
<jsp:include page="/WEB-INF/jsp/partials/navbar.jsp"/>
<div class="page-wrapper">

    <div class="page-header">
        <h1 class="page-title"><i class="fas fa-id-card"></i> Mon profil</h1>
    </div>

    <%
        User u = (User) session.getAttribute("user");
    %>

    <div class="card-section" style="max-width:640px;">

        <div class="profile-header">
            <% if (u != null && u.getPhoto() != null && u.getPhoto().length > 0) { %>
                <img src="${pageContext.request.contextPath}/userPhoto" alt="Photo profil" class="profile-avatar"/>
            <% } else { %>
                <div class="profile-avatar-placeholder">
                    <i class="fas fa-user"></i>
                </div>
            <% } %>
            <div>
                <h2 style="margin:0;font-size:1.3rem;">${sessionScope.user.prenom} ${sessionScope.user.nom}</h2>
                <span class="badge badge-abj mt-8">${sessionScope.user.role.name}</span>
                <p class="text-muted text-sm mt-8">${sessionScope.user.mail}</p>
            </div>
        </div>

        <c:if test="${not empty error}">
            <div class="alert alert-danger"><i class="fas fa-exclamation-circle"></i> ${error}</div>
        </c:if>

        <form id="profileForm" method="post" action="${pageContext.request.contextPath}/profil" enctype="multipart/form-data">
            <input type="hidden" name="action" value="update"/>

            <div class="section-title mt-16"><i class="fas fa-user-edit"></i> Informations personnelles</div>
            <div class="form-row form-row-2">
                <div class="form-group">
                    <label class="form-label">Prénom</label>
                    <input type="text" id="prenom" name="prenom" value="${sessionScope.user.prenom}" class="form-control" disabled required/>
                </div>
                <div class="form-group">
                    <label class="form-label">Nom</label>
                    <input type="text" id="nom" name="nom" value="${sessionScope.user.nom}" class="form-control" disabled required/>
                </div>
            </div>
            <div class="form-row form-row-2">
                <div class="form-group">
                    <label class="form-label">E-mail</label>
                    <input type="email" id="mail" name="mail" value="${sessionScope.user.mail}" class="form-control" disabled required/>
                </div>
                <div class="form-group">
                    <label class="form-label">Date de naissance</label>
                    <input type="date" id="dateNaissance" name="dateNaissance" value="${sessionScope.user.dateNaissance}" class="form-control" disabled/>
                </div>
            </div>
            <div class="form-group">
                <label class="form-label">Photo de profil</label>
                <input type="file" id="photo" name="photo" class="form-control" accept="image/png,image/jpeg" disabled/>
            </div>

            <div id="passwordSection" style="display:none;">
                <div class="section-title mt-16"><i class="fas fa-lock"></i> Changer le mot de passe</div>
                <div class="form-row form-row-2">
                    <div class="form-group">
                        <label class="form-label">Nouveau mot de passe</label>
                        <input type="password" id="newPassword" name="newPassword" class="form-control" minlength="8" placeholder="••••••••"/>
                    </div>
                    <div class="form-group">
                        <label class="form-label">Confirmer</label>
                        <input type="password" id="confirmPassword" name="confirmPassword" class="form-control" minlength="8" placeholder="••••••••"/>
                    </div>
                </div>
            </div>

            <div class="divider"></div>
            <div class="d-flex gap-8">
                <button type="button" id="editBtn"   class="btn btn-primary"   onclick="editProfile()"><i class="fas fa-edit"></i> Modifier</button>
                <button type="submit" id="saveBtn"   class="btn btn-success"   style="display:none;"><i class="fas fa-save"></i> Enregistrer</button>
                <button type="button" id="cancelBtn" class="btn btn-secondary" style="display:none;" onclick="cancelEdit()"><i class="fas fa-times"></i> Annuler</button>
                <button type="button" id="pwdBtn"    class="btn btn-outline-primary" style="display:none;" onclick="togglePasswordSection()"><i class="fas fa-lock"></i> Changer le mot de passe</button>
            </div>
        </form>
    </div>

</div>
<jsp:include page="/WEB-INF/jsp/partials/scripts.jsp"/>
<script>
const fields = ['prenom','nom','mail','dateNaissance','photo'];
function editProfile() {
    fields.forEach(id => { const el = document.getElementById(id); if(el) el.disabled = false; });
    document.getElementById('editBtn').style.display = 'none';
    document.getElementById('saveBtn').style.display = '';
    document.getElementById('cancelBtn').style.display = '';
    document.getElementById('pwdBtn').style.display = '';
}
function cancelEdit() {
    fields.forEach(id => { const el = document.getElementById(id); if(el) el.disabled = true; });
    document.getElementById('editBtn').style.display = '';
    document.getElementById('saveBtn').style.display = 'none';
    document.getElementById('cancelBtn').style.display = 'none';
    document.getElementById('pwdBtn').style.display = 'none';
    document.getElementById('passwordSection').style.display = 'none';
}
function togglePasswordSection() {
    const s = document.getElementById('passwordSection');
    s.style.display = s.style.display === 'none' ? '' : 'none';
}
</script>
</body>
</html>
