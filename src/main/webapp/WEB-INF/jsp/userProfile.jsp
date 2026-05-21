<%@ page pageEncoding="UTF-8" contentType="text/html; charset=UTF-8" %>
<%@ page import="miage.metier.User, java.text.SimpleDateFormat" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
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
        /* Prefer request attribute (set by controller on error forward), else session */
        User u = (User) request.getAttribute("user");
        if (u == null) u = (User) session.getAttribute("user");
        if (u == null) { response.sendRedirect(request.getContextPath() + "/connection"); return; }

        String dateVal = "";
        if (u.getDateNaissance() != null) {
            dateVal = new SimpleDateFormat("yyyy-MM-dd").format(u.getDateNaissance());
        }
    %>

    <div class="card-section" style="max-width:640px;">

        <div class="profile-header">
            <% if (u.getPhoto() != null && u.getPhoto().length > 0) { %>
                <img src="${pageContext.request.contextPath}/userPhoto" alt="Photo profil" class="profile-avatar"/>
            <% } else { %>
                <div class="profile-avatar-placeholder"><i class="fas fa-user"></i></div>
            <% } %>
            <div>
                <h2 style="margin:0;font-size:1.3rem;"><%= u.getPrenom() %> <%= u.getNom() %></h2>
                <span class="badge badge-abj mt-8"><%= u.getRole() != null ? u.getRole().name() : "" %></span>
                <p class="text-muted text-sm mt-8"><%= u.getMail() %></p>
            </div>
        </div>

        <%-- Error display (controller sets request attribute "error_msg") --%>
        <% String errMsg = (String) request.getAttribute("error_msg");
           if (errMsg != null && !errMsg.isEmpty()) { %>
            <div class="alert alert-danger"><i class="fas fa-exclamation-circle"></i> <%= errMsg %></div>
        <% } %>

        <form id="profileForm" method="post" action="${pageContext.request.contextPath}/profil" enctype="multipart/form-data">
            <input type="hidden" name="action" value="update"/>

            <div class="section-title mt-16"><i class="fas fa-user-edit"></i> Informations personnelles</div>
            <div class="form-row form-row-2">
                <div class="form-group">
                    <label class="form-label">Prénom</label>
                    <input type="text" id="prenom" name="prenom" value="<%= u.getPrenom() %>"
                           class="form-control" disabled required/>
                </div>
                <div class="form-group">
                    <label class="form-label">Nom</label>
                    <input type="text" id="nom" name="nom" value="<%= u.getNom() %>"
                           class="form-control" disabled required/>
                </div>
            </div>
            <div class="form-row form-row-2">
                <div class="form-group">
                    <label class="form-label">E-mail</label>
                    <input type="email" id="mail" name="mail" value="<%= u.getMail() %>"
                           class="form-control" disabled required/>
                </div>
                <div class="form-group">
                    <label class="form-label">Date de naissance</label>
					
					<jsp:useBean id="now" class="java.util.Date" />
					<fmt:formatDate value="${now}" pattern="yyyy-MM-dd" var="todayString" />
					
                    <input type="date" id="dateNaissance" name="dateNaissance" value="<%= dateVal %>"
                           class="form-control" max="${todayString}" disabled/>
                </div>
            </div>
            <div class="form-group">
                <label class="form-label">Photo de profil</label>
                <input type="file" id="photo" name="photo" class="form-control"
                       accept="image/png,image/jpeg" disabled/>
            </div>

            <div id="passwordSection" style="display:none;">
                <div class="section-title mt-16"><i class="fas fa-lock"></i> Changer le mot de passe</div>
                <div class="form-row form-row-2">
                    <div class="form-group">
                        <label class="form-label">Nouveau mot de passe</label>
                        <input type="password" id="newPassword" name="newPassword"
                               class="form-control" minlength="8" placeholder="••••••••" disabled/>
                    </div>
                    <div class="form-group">
                        <label class="form-label">Confirmer</label>
                        <input type="password" id="confirmPassword" name="confirmPassword"
                               class="form-control" minlength="8" placeholder="••••••••" disabled/>
                    </div>
                </div>
            </div>

            <div class="divider"></div>
            <div class="d-flex gap-8">
                <button type="button" id="editBtn"   class="btn btn-primary"
                        onclick="editProfile()"><i class="fas fa-edit"></i> Modifier</button>
                <button type="submit" id="saveBtn"   class="btn btn-success"
                        style="display:none;"><i class="fas fa-save"></i> Enregistrer</button>
                <button type="button" id="cancelBtn" class="btn btn-secondary"
                        style="display:none;" onclick="cancelEdit()"><i class="fas fa-times"></i> Annuler</button>
                <button type="button" id="pwdBtn"    class="btn btn-outline-primary"
                        style="display:none;" onclick="togglePasswordSection()"><i class="fas fa-lock"></i> Mot de passe</button>
            </div>
        </form>
    </div>

</div>
<jsp:include page="/WEB-INF/jsp/partials/scripts.jsp"/>
<script>
var allFields = ['prenom','nom','mail','dateNaissance','photo'];

/* Safety net: enable everything just before the form submits */
document.getElementById('profileForm').addEventListener('submit', function() {
    allFields.forEach(function(id) {
        var el = document.getElementById(id);
        if (el) el.disabled = false;
    });
    var np = document.getElementById('newPassword');
    var cp = document.getElementById('confirmPassword');
    if (np) np.disabled = false;
    if (cp) cp.disabled = false;
});

function editProfile() {
    allFields.forEach(function(id) {
        var el = document.getElementById(id); if (el) el.disabled = false;
    });
    document.getElementById('editBtn').style.display  = 'none';
    document.getElementById('saveBtn').style.display  = '';
    document.getElementById('cancelBtn').style.display = '';
    document.getElementById('pwdBtn').style.display   = '';
}

function cancelEdit() {
    allFields.forEach(function(id) {
        var el = document.getElementById(id); if (el) el.disabled = true;
    });
    var np = document.getElementById('newPassword');
    var cp = document.getElementById('confirmPassword');
    if (np) { np.disabled = true; np.value = ''; }
    if (cp) { cp.disabled = true; cp.value = ''; }
    document.getElementById('editBtn').style.display  = '';
    document.getElementById('saveBtn').style.display  = 'none';
    document.getElementById('cancelBtn').style.display = 'none';
    document.getElementById('pwdBtn').style.display   = 'none';
    document.getElementById('passwordSection').style.display = 'none';
}

function togglePasswordSection() {
    var s = document.getElementById('passwordSection');
    var np = document.getElementById('newPassword');
    var cp = document.getElementById('confirmPassword');
    var visible = s.style.display !== 'none';
    s.style.display = visible ? 'none' : '';
    if (np) np.disabled = visible;
    if (cp) cp.disabled = visible;
    if (!visible && np) np.focus();
}
</script>
</body>
</html>
