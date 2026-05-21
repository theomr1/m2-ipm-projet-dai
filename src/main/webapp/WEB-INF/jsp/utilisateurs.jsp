<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html lang="fr">
<head>
    <title>Utilisateurs — IPM Scolarité</title>
    <jsp:include page="/WEB-INF/jsp/partials/head.jsp"/>
</head>
<body>
<jsp:include page="/WEB-INF/jsp/partials/navbar.jsp"/>
<div class="page-wrapper">
    <div class="page-header">
        <h1 class="page-title"><i class="fas fa-user-cog"></i> Gestion des utilisateurs</h1>
    </div>

    <div class="card-section mb-4">
        <div class="section-title"><i class="fas fa-user-plus"></i> Nouvel utilisateur</div>
        <form method="post" action="${pageContext.request.contextPath}/utilisateurs">
            <input type="hidden" name="action" value="create"/>
            <div class="form-row form-row-3">
                <div class="form-group"><label class="form-label">Prénom</label><input type="text" name="prenom" class="form-control" required/></div>
                <div class="form-group"><label class="form-label">Nom</label><input type="text" name="nom" class="form-control" required/></div>
                <div class="form-group"><label class="form-label">E-mail</label><input type="email" name="mail" class="form-control" required/></div>
                <div class="form-group"><label class="form-label">Mot de passe</label><input type="password" name="mdp" class="form-control" placeholder="Laisser vide = changeme"/></div>
                <div class="form-group"><label class="form-label">Date de naissance</label><input type="date" name="dateNaissance" class="form-control"/></div>
                <div class="form-group"><label class="form-label">Rôle</label>
                    <select name="role" class="form-control">
                        <option value="">— Aucun —</option>
                        <c:forEach var="r" items="${roles}"><option value="${r.name}">${r.name}</option></c:forEach>
                    </select>
                </div>
            </div>
            <button type="submit" class="btn btn-primary mt-2"><i class="fas fa-plus"></i> Créer</button>
        </form>
    </div>

    <div class="card-section">
        <div class="section-title"><i class="fas fa-list"></i> Utilisateurs existants</div>
        <div class="table-responsive">
        <table class="miage-table">
            <thead><tr><th>#</th><th>Prénom</th><th>Nom</th><th>E-mail</th><th>Rôle</th><th>Naissance</th><th></th><th></th></tr></thead>
            <tbody>
            <c:forEach var="u" items="${utilisateurs}">
            <tr>
                <td class="text-muted text-sm">${u.id}</td>
                <td colspan="6">
                <form method="post" action="${pageContext.request.contextPath}/utilisateurs" style="display:contents;">
                    <input type="hidden" name="action" value="edit"/>
                    <input type="hidden" name="id" value="${u.id}"/>
                    <div style="display:flex;gap:8px;align-items:center;flex-wrap:wrap;">
                        <input type="text"  name="prenom" value="${u.prenom}" class="form-control" style="width:110px;" required/>
                        <input type="text"  name="nom"    value="${u.nom}"    class="form-control" style="width:110px;" required/>
                        <input type="email" name="mail"   value="${u.mail}"   class="form-control" style="width:200px;" required/>
                        <select name="role" class="form-control" style="width:130px;">
                            <option value="">— Aucun —</option>
                            <c:forEach var="r" items="${roles}">
                                <option value="${r.name}" ${u.role != null and u.role.name == r.name ? 'selected' : ''}>${r.name}</option>
                            </c:forEach>
                        </select>
                        <input type="password" name="mdp" class="form-control" style="width:120px;" placeholder="Nouveau mdp"/>
                        <button type="submit" class="btn btn-secondary btn-sm"><i class="fas fa-save"></i></button>
                    </div>
                </form>
                </td>
                <td>
                    <form method="post" action="${pageContext.request.contextPath}/utilisateurs">
                        <input type="hidden" name="action" value="delete"/>
                        <input type="hidden" name="id" value="${u.id}"/>
                        <button type="submit" class="btn btn-outline-danger btn-sm" onclick="return confirm('Supprimer ?');"><i class="fas fa-trash"></i></button>
                    </form>
                </td>
            </tr>
            </c:forEach>
            </tbody>
        </table>
        </div>
    </div>
</div>
<jsp:include page="/WEB-INF/jsp/partials/scripts.jsp"/>
</body>
</html>
