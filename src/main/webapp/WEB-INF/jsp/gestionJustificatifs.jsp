<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html lang="fr">
<head>
    <meta charset="UTF-8">
    <title>Gestion des justificatifs</title>
    <style>
        body { font-family: Arial, sans-serif; padding: 24px; }
        h2 { margin-top: 36px; border-bottom: 2px solid #ddd; padding-bottom: 6px; }
        table { border-collapse: collapse; width: 100%; margin-top: 10px; }
        th, td { border: 1px solid #ccc; padding: 8px 12px; text-align: left; vertical-align: middle; }
        th { background: #f0f0f0; }
        .badge { display: inline-block; padding: 2px 8px; border-radius: 4px; font-size: 0.85em; font-weight: bold; }
        .badge-pending { background: #fff3cd; color: #856404; }
        .badge-valide  { background: #d4edda; color: #155724; }
        .badge-refuse  { background: #f8d7da; color: #721c24; }
        .filtre-bar { margin-bottom: 12px; }
        .filtre-bar a { margin-right: 8px; padding: 6px 14px; border: 1px solid #aaa; border-radius: 4px;
                        text-decoration: none; color: #333; }
        .filtre-bar a.active { background: #333; color: #fff; border-color: #333; }
        .btn { padding: 4px 10px; cursor: pointer; border-radius: 3px; border: 1px solid #aaa; font-size: 0.85em; }
        .btn-valider { background: #28a745; color: #fff; border-color: #28a745; }
        .btn-refuser { background: #dc3545; color: #fff; border-color: #dc3545; }
        .btn-danger  { background: #dc3545; color: #fff; border-color: #dc3545; }
        .refus-area  { display: flex; gap: 6px; align-items: center; margin-top: 4px; }
        .refus-area input[type=text] { flex: 1; padding: 3px 6px; font-size: 0.85em; border: 1px solid #ccc; border-radius: 3px; }
        .create-form { background: #f8f9fa; border: 1px solid #dee2e6; border-radius: 6px;
                       padding: 16px; max-width: 600px; margin-top: 12px; }
        .create-form label { display: block; margin-top: 10px; font-weight: bold; font-size: 0.9em; }
        .create-form input, .create-form select, .create-form textarea {
            width: 100%; box-sizing: border-box; padding: 6px 8px;
            border: 1px solid #ccc; border-radius: 4px; margin-top: 4px; }
        .create-form button { margin-top: 14px; padding: 8px 20px; background: #0066cc; color: #fff;
                              border: none; border-radius: 4px; cursor: pointer; }
        .empty { color: #888; font-style: italic; }
    </style>
</head>
<body>
    <nav><a href="${pageContext.request.contextPath}/home">← Accueil</a></nav>

    <%-- ===== Section 1 : Justificatifs de présence (uploaded for specific absences) ===== --%>
    <h2>Justificatifs déposés pour des absences</h2>

    <div class="filtre-bar">
        <a href="?filtre=en_cours" class="${filtre == 'en_cours' ? 'active' : ''}">⏳ En attente</a>
        <a href="?filtre=all"      class="${filtre == 'all'      ? 'active' : ''}">Tous</a>
        <a href="?filtre=valide"   class="${filtre == 'valide'   ? 'active' : ''}">✓ Validés</a>
        <a href="?filtre=refuse"   class="${filtre == 'refuse'   ? 'active' : ''}">✗ Refusés</a>
    </div>

    <c:choose>
        <c:when test="${empty presences}">
            <p class="empty">Aucun justificatif dans cette catégorie.</p>
        </c:when>
        <c:otherwise>
            <table>
                <thead>
                    <tr>
                        <th>Étudiant</th><th>Séance</th><th>Absence</th>
                        <th>Déposé le</th><th>Fichier</th><th>Statut</th>
                        <th>Commentaire</th><th>Actions</th>
                    </tr>
                </thead>
                <tbody>
                    <c:forEach var="p" items="${presences}">
                        <tr>
                            <td>${p.etudiant.prenom} ${p.etudiant.nom}<br/>
                                <small style="color:#666">${p.etudiant.mail}</small></td>
                            <td>${p.seance.getCours() == null ? "" : p.seance.getCours().getNomCours()}<br/>
                                <small style="color:#666">${p.seance.heureDebut}</small></td>
                            <td>
                                <c:choose>
                                    <c:when test="${p.statut == 'ABSENT'}"><span style="color:red;">Absent</span></c:when>
                                    <c:when test="${p.statut == 'EN_RETARD'}"><span style="color:orange;">En retard</span></c:when>
                                    <c:otherwise><span style="color:green;">Présent</span></c:otherwise>
                                </c:choose>
                                <c:if test="${not empty p.annotation}">
                                    <br/><small style="color:#555">${p.annotation}</small>
                                </c:if>
                            </td>
                            <td>${p.justificatif.dateDepot}</td>
                            <td>
                                <a href="${pageContext.request.contextPath}/justificatif-pdf?id=${p.justificatif.idJustificatif}"
                                   target="_blank">📄 ${p.justificatif.nomFichier}</a>
                            </td>
                            <td>
                                <c:choose>
                                    <c:when test="${p.justificatif.validation == 'EN_COURS_DE_VALIDATION'}">
                                        <span class="badge badge-pending">En attente</span>
                                    </c:when>
                                    <c:when test="${p.justificatif.validation == 'VALIDE'}">
                                        <span class="badge badge-valide">Validé</span>
                                    </c:when>
                                    <c:otherwise><span class="badge badge-refuse">Refusé</span></c:otherwise>
                                </c:choose>
                            </td>
                            <td>${not empty p.justificatif.commentaire ? p.justificatif.commentaire : '—'}</td>
                            <td>
                                <c:if test="${p.justificatif.validation == 'EN_COURS_DE_VALIDATION'}">
                                    <form style="display:inline" method="post"
                                          action="${pageContext.request.contextPath}/gestion-justificatifs">
                                        <input type="hidden" name="idJustificatif" value="${p.justificatif.idJustificatif}"/>
                                        <input type="hidden" name="action" value="valider"/>
                                        <button class="btn btn-valider" type="submit">✓ Valider</button>
                                    </form>
                                    <form method="post" style="margin-top:6px;"
                                          action="${pageContext.request.contextPath}/gestion-justificatifs">
                                        <input type="hidden" name="idJustificatif" value="${p.justificatif.idJustificatif}"/>
                                        <input type="hidden" name="action" value="refuser"/>
                                        <div class="refus-area">
                                            <input type="text" name="commentaire" placeholder="Motif (optionnel)"/>
                                            <button class="btn btn-refuser" type="submit">✗ Refuser</button>
                                        </div>
                                    </form>
                                </c:if>
                                <c:if test="${p.justificatif.validation != 'EN_COURS_DE_VALIDATION'}">
                                    <span style="color:#aaa;font-size:0.85em;">Déjà traité</span>
                                </c:if>
                            </td>
                        </tr>
                    </c:forEach>
                </tbody>
            </table>
        </c:otherwise>
    </c:choose>

    <%-- ===== Section 2 : Déclarations d'absence (date-range) ===== --%>
    <h2>Absences déclarées (plage de dates)</h2>

    <c:choose>
        <c:when test="${empty declarations}">
            <p class="empty">Aucune déclaration d'absence.</p>
        </c:when>
        <c:otherwise>
            <table>
                <thead>
                    <tr>
                        <th>Étudiant</th><th>Du</th><th>Au</th><th>Motif</th>
                        <th>Fichier</th><th>Statut</th><th>Actions</th>
                    </tr>
                </thead>
                <tbody>
                    <c:forEach var="d" items="${declarations}">
                        <tr>
                            <td>${d.etudiant.prenom} ${d.etudiant.nom}<br/>
                                <small style="color:#666">${d.etudiant.mail}</small></td>
                            <td>${d.dateDebut}</td>
                            <td>${d.dateFin}</td>
                            <td>${not empty d.commentaire ? d.commentaire : '—'}</td>
                            <td>
                                <c:choose>
                                    <c:when test="${not empty d.nomFichier}">
                                        <a href="${pageContext.request.contextPath}/justificatif-pdf?id=${d.idJustificatif}"
                                           target="_blank">📄 ${d.nomFichier}</a>
                                    </c:when>
                                    <c:otherwise>—</c:otherwise>
                                </c:choose>
                            </td>
                            <td>
                                <c:choose>
                                    <c:when test="${d.validation == 'EN_COURS_DE_VALIDATION'}">
                                        <span class="badge badge-pending">En attente</span>
                                    </c:when>
                                    <c:when test="${d.validation == 'VALIDE'}">
                                        <span class="badge badge-valide">Validée</span>
                                    </c:when>
                                    <c:otherwise><span class="badge badge-refuse">Refusée</span></c:otherwise>
                                </c:choose>
                            </td>
                            <td>
                                <%-- Modifier les dates --%>
                                <form method="post" action="${pageContext.request.contextPath}/gestion-justificatifs"
                                      style="margin-bottom:6px; background:#f0f4ff; padding:6px; border-radius:4px;">
                                    <input type="hidden" name="idJustificatif" value="${d.idJustificatif}"/>
                                    <input type="hidden" name="action" value="modifier_declaration"/>
                                    <label style="font-size:0.8em;font-weight:bold;">Modifier les dates</label><br/>
                                    <input type="datetime-local" name="dateDebut" value="${d.dateDebut}"
                                           style="font-size:0.8em;padding:2px 4px;margin-top:3px;" required/>
                                    <input type="datetime-local" name="dateFin" value="${d.dateFin}"
                                           style="font-size:0.8em;padding:2px 4px;margin-top:3px;" required/>
                                    <button class="btn" type="submit" style="margin-top:4px;font-size:0.8em;">💾 Sauvegarder</button>
                                </form>

                                <c:if test="${d.validation == 'EN_COURS_DE_VALIDATION'}">
                                    <form style="display:inline" method="post"
                                          action="${pageContext.request.contextPath}/gestion-justificatifs">
                                        <input type="hidden" name="idJustificatif" value="${d.idJustificatif}"/>
                                        <input type="hidden" name="action" value="valider"/>
                                        <button class="btn btn-valider" type="submit">✓ Valider</button>
                                    </form>
                                    <form method="post" style="margin-top:6px;"
                                          action="${pageContext.request.contextPath}/gestion-justificatifs">
                                        <input type="hidden" name="idJustificatif" value="${d.idJustificatif}"/>
                                        <input type="hidden" name="action" value="refuser"/>
                                        <div class="refus-area">
                                            <input type="text" name="commentaire" placeholder="Motif (optionnel)"/>
                                            <button class="btn btn-refuser" type="submit">✗ Refuser</button>
                                        </div>
                                    </form>
                                </c:if>
                                <form style="display:inline;margin-top:4px;" method="post"
                                      action="${pageContext.request.contextPath}/gestion-justificatifs"
                                      onsubmit="return confirm('Supprimer cette déclaration ?');">
                                    <input type="hidden" name="idJustificatif" value="${d.idJustificatif}"/>
                                    <input type="hidden" name="action" value="supprimer_declaration"/>
                                    <button class="btn btn-danger" type="submit" style="margin-top:4px;">🗑 Supprimer</button>
                                </form>
                            </td>
                        </tr>
                    </c:forEach>
                </tbody>
            </table>
        </c:otherwise>
    </c:choose>

    <%-- ===== Section 3 : Créer une absence justifiée pour un étudiant ===== --%>
    <h2>Créer une absence justifiée pour un étudiant</h2>
    <div class="create-form">
        <form method="post" action="${pageContext.request.contextPath}/gestion-justificatifs"
              enctype="multipart/form-data">
            <input type="hidden" name="action" value="creer_declaration"/>
            <label>Étudiant *
                <select name="idEtudiant" required>
                    <option value="">-- Sélectionner --</option>
                    <c:forEach var="u" items="${utilisateurs}">
                        <c:if test="${u.role != null and (u.role.name == 'ELEVEFI' or u.role.name == 'ELEVEFA')}">
                            <option value="${u.id}">${u.prenom} ${u.nom} (${u.mail})</option>
                        </c:if>
                    </c:forEach>
                </select>
            </label>
            <label>Date et heure de début *
                <input type="datetime-local" name="dateDebut" required/>
            </label>
            <label>Date et heure de fin *
                <input type="datetime-local" name="dateFin" required/>
            </label>
            <label>Motif / commentaire
                <input type="text" name="motif" placeholder="Ex. : hospitalisation, certificat médical..."/>
            </label>
            <label>Justificatif PDF (optionnel)
                <input type="file" name="fichierPdf" accept=".pdf"/>
            </label>
            <button type="submit">Créer l'absence justifiée</button>
        </form>
    </div>
</body>
</html>
