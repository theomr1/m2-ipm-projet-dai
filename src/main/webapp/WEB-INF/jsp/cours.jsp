<%@ page contentType="text/html;charset=UTF-8" %>
    <%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
        <%@ taglib uri="http://java.sun.com/jsp/jstl/functions" prefix="fn" %>
            <!DOCTYPE html>
            <html lang="fr">

            <head>
                <meta charset="UTF-8">
                <title>Gestion des cours</title>
                <jsp:include page="/WEB-INF/jsp/partials/head.jsp" />
            </head>

            <body>
                <jsp:include page="/WEB-INF/jsp/partials/navbar.jsp" />
                <div class="page-wrapper">
                    <div class="page-header">
                        <h1 class="page-title"><i class="fas fa-book"></i> Gestion des cours</h1>
                    </div>

                    <div class="card-section">
                        <div class="section-title"><i class="fas fa-plus-circle"></i> Nouveau cours</div>
                        <form method="post" action="${pageContext.request.contextPath}/cours" class="form-inline mb-4">
                            <input type="hidden" name="action" value="create" />
                            <div class="form-group" style="flex:1; max-width:420px;">
                                <input type="text" name="nomCours" class="form-control" placeholder="ex: Algorithmique"
                                    required />
                            </div>
                            <button type="submit" class="btn btn-primary"><i class="fas fa-plus"></i> Ajouter</button>
                        </form>

                        <div class="section-title"><i class="fas fa-list"></i> Cours existants</div>

                        <c:choose>
                            <c:when test="${empty cours}">
                                <p class="empty-state">Aucun cours créé.</p>
                            </c:when>
                            <c:otherwise>
                                <div class="table-responsive">
                                    <table class="miage-table">
                                        <thead>
                                            <tr>
                                                <th>Nom du cours</th>
                                                <th>Séances associées</th>
                                                <th class="col-actions">Statut</th>
                                            </tr>
                                        </thead>
                                        <tbody>
                                            <c:forEach var="c" items="${cours}">
                                                <tr class="${c.actif ? '' : 'inactif'}">
                                                    <td class="text-bold">
                                                        <span id="label-${c.idCours}">${c.nomCours}</span>
                                                        <br />
                                                        <button class="btn btn-outline-primary btn-sm mt-2"
                                                            onclick="toggleEdit('${c.idCours}')">✏ Modifier</button>

                                                        <form method="post"
                                                            action="${pageContext.request.contextPath}/cours"
                                                            class="edit-form" id="edit-form-${c.idCours}"
                                                            style="display:none;margin-top:8px;">
                                                            <input type="hidden" name="action" value="update" />
                                                            <input type="hidden" name="idCours" value="${c.idCours}" />
                                                            <input type="text" name="nomCours" class="form-control"
                                                                value="${c.nomCours}" required />
                                                            <div style="margin-top:8px; display:flex; gap:8px;">
                                                                <button type="submit"
                                                                    class="btn btn-primary btn-sm">Valider</button>
                                                                <button type="button"
                                                                    class="btn btn-outline-danger btn-sm"
                                                                    onclick="toggleEdit('${c.idCours}')">Annuler</button>
                                                            </div>
                                                        </form>
                                                    </td>

                                                    <td>
                                                        <c:choose>
                                                            <c:when test="${not empty c.seances}">
                                                                <details>
                                                                    <summary>${fn:length(c.seances)} séance(s) — cliquer
                                                                        pour afficher</summary>
                                                                    <ul class="seances-list">
                                                                        <c:forEach var="s" items="${c.seances}">
                                                                            <li>
                                                                                ${s.heureDebut} → ${s.heureFin}
                                                                                <c:if test="${not empty s.enseignant}">
                                                                                    (${s.enseignant.prenom}
                                                                                    ${s.enseignant.nom})</c:if>
                                                                            </li>
                                                                        </c:forEach>
                                                                    </ul>
                                                                </details>
                                                            </c:when>
                                                            <c:otherwise>
                                                                <em class="text-muted">Aucune séance</em>
                                                            </c:otherwise>
                                                        </c:choose>
                                                    </td>

                                                    <td class="actions">
                                                        <div class="status-cell">
                                                            <c:choose>
                                                                <c:when test="${c.actif}">
                                                                    <span class="text-success">✔ Actif</span>
                                                                    <form method="post"
                                                                        action="${pageContext.request.contextPath}/cours"
                                                                        style="display:inline;margin-left:8px;">
                                                                        <input type="hidden" name="action"
                                                                            value="desactiver" />
                                                                        <input type="hidden" name="idCours"
                                                                            value="${c.idCours}" />
                                                                        <button type="submit"
                                                                            class="btn btn-outline-danger btn-sm">Désactiver</button>
                                                                    </form>
                                                                </c:when>
                                                                <c:otherwise>
                                                                    <span class="text-muted">✘ Inactif</span>
                                                                    <form method="post"
                                                                        action="${pageContext.request.contextPath}/cours"
                                                                        style="display:inline;margin-left:8px;">
                                                                        <input type="hidden" name="action"
                                                                            value="activer" />
                                                                        <input type="hidden" name="idCours"
                                                                            value="${c.idCours}" />
                                                                        <button type="submit"
                                                                            class="btn btn-success btn-sm">Activer</button>
                                                                    </form>
                                                                </c:otherwise>
                                                            </c:choose>
                                                        </div>
                                                    </td>
                                                </tr>
                                            </c:forEach>
                                        </tbody>
                                    </table>
                                </div>
                            </c:otherwise>
                        </c:choose>

                    </div>
                </div>

                <jsp:include page="/WEB-INF/jsp/partials/scripts.jsp" />
                <script>
                    function toggleEdit(id) {
                        var form = document.getElementById('edit-form-' + id);
                        if (!form) return;
                        var isActive = form.style.display === 'block' || form.classList.contains('active');
                        if (isActive) {
                            form.style.display = 'none';
                            form.classList.remove('active');
                        } else {
                            form.style.display = 'block';
                            form.classList.add('active');
                        }
                    }
                </script>
            </body>

            </html>