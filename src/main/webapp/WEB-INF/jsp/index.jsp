<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ page import="miage.utils.DateFormatUtil" %>
<!DOCTYPE html>
<html lang="fr">
<head>
    <title>Accueil — UT Capitole</title>
    <jsp:include page="/WEB-INF/jsp/partials/head.jsp"/>
</head>
<body>
<jsp:include page="/WEB-INF/jsp/partials/navbar.jsp"/>

<div class="page-wrapper">

<c:choose>
<%-- ── Non connecté ── --%>
<c:when test="${empty sessionScope.user}">
    <div class="row justify-content-center mt-5">
        <div class="col-md-8 text-center">
            <div class="card-section py-5">
                <i class="fas fa-university fa-3x text-primary mb-3"></i>
                <h1 style="font-size:2rem; font-weight:700;">UT Capitole</h1>
                <p class="text-muted mb-4">Plateforme de gestion de la scolarité, des absences et des justificatifs.</p>
                <a href="${pageContext.request.contextPath}/connection"   class="btn btn-primary mr-2"><i class="fas fa-sign-in-alt"></i> Se connecter</a>
                <a href="${pageContext.request.contextPath}/registration" class="btn btn-outline-primary"><i class="fas fa-user-plus"></i> S'inscrire</a>
            </div>
        </div>
    </div>
</c:when>

<%-- ── Connecté ── --%>
<c:otherwise>

<%-- ════ ADMIN ════ --%>
<c:if test="${roleName == 'ADMIN'}">
    <div class="page-header">
        <h1 class="page-title"><i class="fas fa-tachometer-alt"></i> Tableau de bord</h1>
    </div>
    <div class="stat-grid">
        <div class="stat-card">
            <span class="stat-card-label"><i class="fas fa-users"></i> Utilisateurs</span>
            <span class="stat-card-value">${nbUsers}</span>
            <div class="stat-card-link"><a href="${pageContext.request.contextPath}/utilisateurs">Gérer →</a></div>
        </div>
        <div class="stat-card">
            <span class="stat-card-label"><i class="fas fa-clock"></i> Séances</span>
            <span class="stat-card-value">${nbSeances}</span>
            <div class="stat-card-link"><a href="${pageContext.request.contextPath}/seances">Gérer →</a></div>
        </div>
        <div class="stat-card">
            <span class="stat-card-label"><i class="fas fa-file-medical"></i> Justificatifs en attente</span>
            <span class="stat-card-value">${nbJustifEnAttente}</span>
            <div class="stat-card-link"><a href="${pageContext.request.contextPath}/gestion-justificatifs?filtre=en_cours">Traiter →</a></div>
        </div>
        <div class="stat-card">
            <span class="stat-card-label"><i class="fas fa-calendar-times"></i> Déclarations en attente</span>
            <span class="stat-card-value">${nbDeclEnAttente}</span>
            <div class="stat-card-link"><a href="${pageContext.request.contextPath}/gestion-justificatifs">Voir →</a></div>
        </div>
    </div>
    <div class="shortcut-grid">
        <div class="shortcut-card">
            <i class="fas fa-chalkboard"></i>
            <h4>Classes & Groupes</h4>
            <p>Gérer les promotions et les groupes de TD</p>
            <a href="${pageContext.request.contextPath}/classes" class="btn btn-outline-primary btn-sm">Accéder</a>
        </div>
        <div class="shortcut-card">
            <i class="fas fa-calendar-alt"></i>
            <h4>Séances</h4>
            <p>Planifier et gérer les séances de cours</p>
            <a href="${pageContext.request.contextPath}/seances" class="btn btn-outline-primary btn-sm">Accéder</a>
        </div>
        <div class="shortcut-card">
            <i class="fas fa-user-cog"></i>
            <h4>Utilisateurs</h4>
            <p>Gérer les comptes et les rôles</p>
            <a href="${pageContext.request.contextPath}/utilisateurs" class="btn btn-outline-primary btn-sm">Accéder</a>
        </div>
    </div>
</c:if>

<%-- ════ SCOLARITE ════ --%>
<c:if test="${roleName == 'SCOLARITE'}">
    <div class="page-header">
        <h1 class="page-title"><i class="fas fa-tachometer-alt"></i> Tableau de bord</h1>
    </div>
    <div class="stat-grid">
        <div class="stat-card">
            <span class="stat-card-label"><i class="fas fa-hourglass-half"></i> Justificatifs en attente</span>
            <span class="stat-card-value">${nbJustifEnAttente}</span>
            <div class="stat-card-link"><a href="${pageContext.request.contextPath}/gestion-justificatifs?filtre=en_cours">Traiter →</a></div>
        </div>
        <div class="stat-card">
            <span class="stat-card-label"><i class="fas fa-calendar-times"></i> Demandes d'absence en attente</span>
            <span class="stat-card-value">${nbDeclEnAttente}</span>
            <div class="stat-card-link"><a href="${pageContext.request.contextPath}/gestion-justificatifs">Voir →</a></div>
        </div>
    </div>
    <div class="shortcut-grid">
        <div class="shortcut-card">
            <i class="fas fa-file-medical-alt"></i>
            <h4>Gestion des justificatifs</h4>
            <p>Valider ou refuser les justificatifs déposés</p>
            <a href="${pageContext.request.contextPath}/gestion-justificatifs" class="btn btn-outline-primary btn-sm">Accéder</a>
        </div>
        <div class="shortcut-card">
            <i class="fas fa-calendar-alt"></i>
            <h4>Calendrier</h4>
            <p>Voir le calendrier hebdomadaire des séances</p>
            <a href="${pageContext.request.contextPath}/calendrier" class="btn btn-outline-primary btn-sm">Accéder</a>
        </div>
    </div>
</c:if>

<%-- ════ ENSEIGNANT ════ --%>
<c:if test="${roleName == 'ENSEIGNANT'}">
    <div class="page-header">
        <h1 class="page-title"><i class="fas fa-chalkboard-teacher"></i> Mes séances</h1>
    </div>
    <c:if test="${not empty appelAFaire}">
        <div class="card-section mb-3">
            <div class="section-title"><i class="fas fa-bell text-danger"></i> Appel en attente (${appelAFaire.size()})</div>
            <table class="miage-table">
                <thead><tr><th>Séance</th><th>Date</th><th></th></tr></thead>
                <tbody>
                <c:forEach var="s" items="${appelAFaire}">
                    <tr>
                        <td class="text-bold">${not empty s.cours ? s.cours.nomCours : '—'}</td>
                        <td>${DateFormatUtil.formatDateTime(s.heureDebut)}</td>
                        <td class="text-right">
                            <a href="${pageContext.request.contextPath}/appel?idSeance=${s.idSeance}"
                               class="btn btn-primary btn-sm">
                                <i class="fas fa-clipboard-list"></i> Faire l'appel
                            </a>
                        </td>
                    </tr>
                </c:forEach>
                </tbody>
            </table>
        </div>
    </c:if>
    <div class="card-section">
        <div class="section-title"><i class="fas fa-calendar-alt"></i> Séances à venir</div>
        <c:choose>
            <c:when test="${empty seancesAVenir}">
                <p class="empty-state">Aucune séance à venir.</p>
            </c:when>
            <c:otherwise>
                <table class="miage-table">
                    <thead><tr><th>Séance</th><th>Début</th><th>Fin</th></tr></thead>
                    <tbody>
                    <c:forEach var="s" items="${seancesAVenir}">
                        <tr>
                            <td class="text-bold">${not empty s.cours ? s.cours.nomCours : '—'}</td>
                            <td>${DateFormatUtil.formatDateTime(s.heureDebut)}</td>
                            <td>${DateFormatUtil.formatDateTime(s.heureFin)}</td>
                        </tr>
                    </c:forEach>
                    </tbody>
                </table>
            </c:otherwise>
        </c:choose>
        <div class="mt-16">
            <a href="${pageContext.request.contextPath}/seances" class="btn btn-outline-primary btn-sm">
                <i class="fas fa-list"></i> Toutes mes séances
            </a>
        </div>
    </div>
</c:if>

<%-- ════ ÉLÈVE (FI / FA) ════ --%>
<c:if test="${roleName == 'ELEVEFI' or roleName == 'ELEVEFA'}">
    <div class="page-header">
        <h1 class="page-title"><i class="fas fa-user-graduate"></i> Mon espace</h1>
    </div>
    <div class="stat-grid">
        <div class="stat-card">
            <span class="stat-card-label"><i class="fas fa-times-circle text-danger"></i> Absences</span>
            <span class="stat-card-value">${nbAbsent}</span>
        </div>
        <div class="stat-card">
            <span class="stat-card-label"><i class="fas fa-clock text-warning"></i> Retards</span>
            <span class="stat-card-value">${nbEnRetard}</span>
        </div>
        <div class="stat-card">
            <span class="stat-card-label"><i class="fas fa-hourglass-half"></i> Justificatifs en attente</span>
            <span class="stat-card-value">${nbJustifEnAttente}</span>
        </div>
        <div class="stat-card">
            <span class="stat-card-label"><i class="fas fa-check-circle text-success"></i> Validés</span>
            <span class="stat-card-value">${nbJustifValide}</span>
        </div>
        <div class="stat-card">
            <span class="stat-card-label"><i class="fas fa-ban text-danger"></i> Refusés</span>
            <span class="stat-card-value">${nbJustifRefuse}</span>
        </div>
        <div class="stat-card">
            <span class="stat-card-label"><i class="fas fa-calendar-times"></i> Demandes en attente</span>
            <span class="stat-card-value">${nbDeclEnAttente}</span>
        </div>
    </div>
    <div class="shortcut-grid">
        <div class="shortcut-card">
            <i class="fas fa-file-medical-alt"></i>
            <h4>Mes absences</h4>
            <p>Consulter vos absences et déposer des justificatifs</p>
            <a href="${pageContext.request.contextPath}/justificatif" class="btn btn-outline-primary btn-sm">Accéder</a>
        </div>
        <div class="shortcut-card">
            <i class="fas fa-calendar-alt"></i>
            <h4>Calendrier</h4>
            <p>Voir le calendrier des séances</p>
            <a href="${pageContext.request.contextPath}/calendrier" class="btn btn-outline-primary btn-sm">Accéder</a>
        </div>
    </div>
</c:if>

<c:if test="${roleName == '' or roleName == null}">
    <div class="page-header">
        <h1 class="page-title"><i class="fas fa-user-clock"></i> En attente d'attribution de rôle</h1>
    </div>
    <div class="card-section text-center py-5 px-5" style="min-height: 70vh; display:flex; flex-direction:column; align-items:center; justify-content:center;">
        <i class="fas fa-user-clock fa-3x text-muted mb-3"></i>
        <h2>Votre compte est en cours de configuration</h2>
        <p class="text-muted mb-4">
            Un administrateur doit encore vous attribuer un rôle avant que vous puissiez accéder à la plateforme.
        </p>
        <c:if test="${adminEmail != '' && adminEmail != null}">
	        <div class="shortcut-card" style="max-width:400px; margin-top:2rem; margin-left:auto; margin-right:auto;">
	            <i class="fas fa-envelope"></i>
	            <h4>Besoin d'aide ?</h4>
	            <p>Contactez votre administrateur pour qu'il vous attribue un rôle.</p>
	            <a href="mailto:${adminEmail}"><button  class="btn btn-outline-primary btn-sm">Envoyer un mail</button></a>
	        </div>
        </c:if>
    </div>
</c:if>


</c:otherwise>
</c:choose>

</div><%-- end page-wrapper --%>
<jsp:include page="/WEB-INF/jsp/partials/scripts.jsp"/>
</body>
</html>
