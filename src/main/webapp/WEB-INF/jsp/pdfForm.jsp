<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html lang="fr">
<head>
    <title>Listing FCV2A — IPM Scolarité</title>
    <jsp:include page="/WEB-INF/jsp/partials/head.jsp"/>
</head>
<body>
<jsp:include page="/WEB-INF/jsp/partials/navbar.jsp"/>
<div class="page-wrapper">

    <div class="page-header">
        <h1 class="page-title"><i class="fas fa-file-pdf"></i> Listing mensuel FCV2A</h1>
    </div>

    <div class="card-section" style="max-width:700px;">
        <div class="section-title"><i class="fas fa-filter"></i> Paramètres du listing</div>
        <form method="get" action="${pageContext.request.contextPath}/scolarite/listing-pdf">

            <%-- Période --%>
            <div class="form-row form-row-2">
                <div class="form-group">
                    <label class="form-label">Date début *</label>
                    <input type="date" name="dateDebut" class="form-control" required/>
                </div>
                <div class="form-group">
                    <label class="form-label">Date fin *</label>
                    <input type="date" name="dateFin" class="form-control" required/>
                </div>
            </div>

            <%-- Filtres optionnels --%>
            <div class="form-row form-row-2">
                <div class="form-group">
                    <label class="form-label">Étudiant <small class="text-muted">(nom ou prénom)</small></label>
                    <input type="text" name="nomEtudiant" class="form-control" placeholder="Ex: Dupont…" autocomplete="off"/>
                </div>
                <div class="form-group">
                    <label class="form-label">Classe</label>
                    <select name="idClasse" class="form-control">
                        <option value="">— Toutes les classes —</option>
                        <c:forEach var="cl" items="${classes}">
                            <option value="${cl.nomClasse}">${cl.nomClasse}</option>
                        </c:forEach>
                    </select>
                </div>
            </div>

            <div class="form-row form-row-2">
                <div class="form-group">
                    <label class="form-label">Groupe</label>
                    <select name="idGroupe" class="form-control">
                        <option value="">— Tous les groupes —</option>
                        <c:forEach var="g" items="${groupes}">
                            <option value="${g.idGroupe}">${g.nomGroupe} <c:if test="${not empty g.classe}">(${g.classe.nomClasse})</c:if></option>
                        </c:forEach>
                    </select>
                </div>
                <div class="form-group">
                    <label class="form-label">Cours</label>
                    <select name="nomCours" class="form-control">
                        <option value="">— Tous les cours —</option>
                        <c:forEach var="c" items="${cours}">
                            <option value="${c}">${c}</option>
                        </c:forEach>
                    </select>
                </div>
            </div>

            <p class="text-muted text-sm mb-4">
                <i class="fas fa-info-circle"></i>
                Génère la liste de présence des alternants (ELEVEFA) pour la période sélectionnée. Les filtres sont optionnels et insensibles à la casse.
            </p>

            <div class="d-flex gap-8">
                <button type="submit" class="btn btn-primary">
                    <i class="fas fa-download"></i> Générer le PDF
                </button>
                <a href="${pageContext.request.contextPath}/home" class="btn btn-secondary">
                    <i class="fas fa-times"></i> Annuler
                </a>
            </div>
        </form>
    </div>

</div>
<jsp:include page="/WEB-INF/jsp/partials/scripts.jsp"/>
</body>
</html>
