<%@ page pageEncoding="UTF-8" %>
    <%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
        <%-- Barre de navigation fixe — inclure juste après <body> --%>
            <nav class="miage-navbar">

                <a href="${pageContext.request.contextPath}/home" class="miage-brand">
                    <i class="fas fa-university"></i> IPM Scolarité
                </a>

                <c:choose>
                    <c:when test="${not empty sessionScope.user}">

                        <div class="miage-nav">
                            <a href="${pageContext.request.contextPath}/calendrier" class="miage-nav-item">
                                <i class="fas fa-calendar-alt"></i> Calendrier
                            </a>

                            <c:choose>
                                <c:when test="${sessionScope.user.role.name == 'ADMIN'}">
                                    <a href="${pageContext.request.contextPath}/seances" class="miage-nav-item"><i
                                            class="fas fa-clock"></i> Séances</a>
                                    <a href="${pageContext.request.contextPath}/classes" class="miage-nav-item"><i
                                            class="fas fa-chalkboard"></i> Classes</a>
                                    <a href="${pageContext.request.contextPath}/groupes" class="miage-nav-item"><i
                                            class="fas fa-users"></i> Groupes</a>
                                    <a href="${pageContext.request.contextPath}/utilisateurs" class="miage-nav-item"><i
                                            class="fas fa-user-cog"></i> Utilisateurs</a>
                                    <a href="${pageContext.request.contextPath}/gestion-justificatifs"
                                        class="miage-nav-item"><i class="fas fa-file-medical"></i> Justificatifs</a>
                                </c:when>
                                <c:when test="${sessionScope.user.role.name == 'SCOLARITE'}">
                                    <a href="${pageContext.request.contextPath}/gestion-justificatifs"
                                        class="miage-nav-item"><i class="fas fa-file-medical"></i> Justificatifs</a>
                                    <a href="${pageContext.request.contextPath}/scolarite/listing"
                                        class="miage-nav-item"><i class="fas fa-file-pdf"></i> Listing FCV2A</a>
                                </c:when>
                                <c:when test="${sessionScope.user.role.name == 'ENSEIGNANT'}">
                                    <a href="${pageContext.request.contextPath}/seances" class="miage-nav-item"><i
                                            class="fas fa-clock"></i> Mes séances</a>
                                    <a href="${pageContext.request.contextPath}/enseignant/statistiques-absences"
                                        class="miage-nav-item"><i class="fas fa-chart-line"></i> Statistiques
                                        d'absences</a>
                                </c:when>
                                <c:when
                                    test="${sessionScope.user.role.name == 'ELEVEFI' or sessionScope.user.role.name == 'ELEVEFA'}">
                                    <a href="${pageContext.request.contextPath}/justificatif" class="miage-nav-item"><i
                                            class="fas fa-file-alt"></i> Mes absences</a>
                                </c:when>
                            </c:choose>
                        </div>

                        <div class="miage-nav-user">
                            <span>
                                <i class="fas fa-user-circle"></i>
                                <strong>${sessionScope.user.prenom} ${sessionScope.user.nom}</strong>
                            </span>
                            <a href="${pageContext.request.contextPath}/profil" title="Profil"><i
                                    class="fas fa-id-card"></i></a>
                            <a href="${pageContext.request.contextPath}/deconnection" title="Déconnexion"><i
                                    class="fas fa-sign-out-alt"></i></a>
                        </div>

                    </c:when>
                    <c:otherwise>
                        <div class="miage-nav">
                            <a href="${pageContext.request.contextPath}/connection" class="miage-nav-item">
                                <i class="fas fa-sign-in-alt"></i> Connexion
                            </a>
                            <a href="${pageContext.request.contextPath}/registration" class="miage-nav-item">
                                <i class="fas fa-user-plus"></i> Inscription
                            </a>
                        </div>
                    </c:otherwise>
                </c:choose>

            </nav>