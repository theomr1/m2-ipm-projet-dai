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

    <div class="card-section" style="max-width:520px;">
        <div class="section-title"><i class="fas fa-filter"></i> Paramètres du listing</div>
        <form method="get" action="${pageContext.request.contextPath}/scolarite/listing-pdf">
            <div class="form-row form-row-2">
                <div class="form-group">
                    <label class="form-label">Année</label>
                    <input type="number" name="year"  class="form-control" value="<%=java.time.LocalDateTime.now().getYear()%>"  min="2020" max="2099" required/>
                </div>
                <div class="form-group">
                    <label class="form-label">Mois</label>
                    <input type="number" name="month" class="form-control" value="<%=java.time.LocalDateTime.now().getMonthValue()%>" min="1" max="12" required/>
                </div>
            </div>
            <p class="text-muted text-sm mb-4">
                <i class="fas fa-info-circle"></i>
                Ce listing génère la liste de présence des alternants (ELEVEFA) pour le mois sélectionné, au format PDF.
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
