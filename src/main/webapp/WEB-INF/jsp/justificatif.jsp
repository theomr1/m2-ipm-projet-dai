<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html lang="fr">
<head>
    <meta charset="UTF-8">
    <title>Mes absences — Justificatifs</title>
    <style>
        body { font-family: Arial, sans-serif; padding: 24px; }
        h2 { margin-top: 32px; }
        table { border-collapse: collapse; width: 100%; margin-top: 8px; }
        th, td { border: 1px solid #ccc; padding: 8px 12px; vertical-align: middle; }
        th { background: #f0f0f0; }
        .badge { display: inline-block; padding: 2px 8px; border-radius: 4px; font-size: 0.85em; font-weight: bold; }
        .badge-pending { background: #fff3cd; color: #856404; }
        .badge-valide  { background: #d4edda; color: #155724; }
        .badge-refuse  { background: #f8d7da; color: #721c24; }
        .demande-form { background: #f8f9fa; border: 1px solid #dee2e6; border-radius: 6px;
                        padding: 16px; margin-top: 12px; max-width: 560px; }
        .demande-form label { display: block; margin-top: 10px; font-weight: bold; font-size: 0.9em; }
        .demande-form input, .demande-form textarea { width: 100%; box-sizing: border-box;
                        padding: 6px 8px; border: 1px solid #ccc; border-radius: 4px; margin-top: 4px; }
        .demande-form button { margin-top: 14px; padding: 8px 20px; background: #0066cc; color: #fff;
                        border: none; border-radius: 4px; cursor: pointer; }
        .empty { color: #888; font-style: italic; }
    </style>
</head>
<body>
    <nav>
        <a href="${pageContext.request.contextPath}/home">← Accueil</a>
    </nav>

    <%-- ===== Section 1 : absences de présence (Presence records) ===== --%>
    <h2>Mes absences enregistrées</h2>

    <c:choose>
        <c:when test="${empty presences}">
            <p class="empty">Aucune absence enregistrée.</p>
        </c:when>
        <c:otherwise>
            <table>
                <thead>
                    <tr>
                        <th>Séance</th>
                        <th>Date</th>
                        <th>Statut</th>
                        <th>Annotation enseignant</th>
                        <th>Justificatif</th>
                    </tr>
                </thead>
                <tbody>
                    <c:forEach var="p" items="${presences}">
                        <tr>
                            <td>${p.seance.getCours() == null ? "" : p.seance.getCours().getNomCours()}</td>
                            <td>${p.seance.heureDebut}</td>
                            <td>
                                <c:choose>
                                    <c:when test="${p.statut == 'PRESENT'}"><span style="color:green;">Présent</span></c:when>
                                    <c:when test="${p.statut == 'EN_RETARD'}"><span style="color:orange;">En retard</span></c:when>
                                    <c:otherwise><span style="color:red;">Absent</span></c:otherwise>
                                </c:choose>
                            </td>
                            <td>${not empty p.annotation ? p.annotation : '—'}</td>
                            <td>
                                <c:choose>
                                    <c:when test="${p.justificatif != null}">
                                        <c:choose>
                                            <c:when test="${p.justificatif.validation == 'EN_COURS_DE_VALIDATION'}">
                                                <span class="badge badge-pending">⏳ En cours de validation</span><br/>
                                                <small>${p.justificatif.nomFichier}</small>
                                            </c:when>
                                            <c:when test="${p.justificatif.validation == 'VALIDE'}">
                                                <span class="badge badge-valide">✓ Validé</span><br/>
                                                <small>${p.justificatif.nomFichier}</small>
                                            </c:when>
                                            <c:otherwise>
                                                <span class="badge badge-refuse">✗ Refusé</span><br/>
                                                <small>${p.justificatif.nomFichier}</small>
                                                <c:if test="${not empty p.justificatif.commentaire}">
                                                    <br/><small style="color:#555;">Motif : ${p.justificatif.commentaire}</small>
                                                </c:if>
                                                <form method="post"
                                                      action="${pageContext.request.contextPath}/justificatif"
                                                      enctype="multipart/form-data" style="margin-top:4px;">
                                                    <input type="hidden" name="idPresence" value="${p.idPresence}"/>
                                                    <input type="file" name="fichierPdf" accept=".pdf" required/>
                                                    <button type="submit">Renvoyer</button>
                                                </form>
                                            </c:otherwise>
                                        </c:choose>
                                    </c:when>
                                    <c:when test="${p.statut == 'ABSENT' || p.statut == 'EN_RETARD'}">
                                        <form method="post"
                                              action="${pageContext.request.contextPath}/justificatif"
                                              enctype="multipart/form-data">
                                            <input type="hidden" name="idPresence" value="${p.idPresence}"/>
                                            <input type="file" name="fichierPdf" accept=".pdf" required/>
                                            <button type="submit">Déposer un justificatif</button>
                                        </form>
                                    </c:when>
                                    <c:otherwise>—</c:otherwise>
                                </c:choose>
                            </td>
                        </tr>
                    </c:forEach>
                </tbody>
            </table>
        </c:otherwise>
    </c:choose>

    <%-- ===== Section 2 : demandes d'absence (declarations) ===== --%>
    <h2>Mes demandes d'absence</h2>

    <c:choose>
        <c:when test="${empty declarations}">
            <p class="empty">Aucune demande d'absence.</p>
        </c:when>
        <c:otherwise>
            <table>
                <thead>
                    <tr>
                        <th>Du</th>
                        <th>Au</th>
                        <th>Motif</th>
                        <th>Déposé le</th>
                        <th>Fichier</th>
                        <th>Statut</th>
                        <th>Commentaire scolarité</th>
                    </tr>
                </thead>
                <tbody>
                    <c:forEach var="d" items="${declarations}">
                        <tr>
                            <td>${d.dateDebut}</td>
                            <td>${d.dateFin}</td>
                            <td>${not empty d.commentaire ? d.commentaire : '—'}</td>
                            <td>${d.dateDepot}</td>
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
                                        <span class="badge badge-pending">⏳ En attente</span>
                                    </c:when>
                                    <c:when test="${d.validation == 'VALIDE'}">
                                        <span class="badge badge-valide">✓ Validée</span>
                                    </c:when>
                                    <c:otherwise>
                                        <span class="badge badge-refuse">✗ Refusée</span>
                                    </c:otherwise>
                                </c:choose>
                            </td>
                            <td>${not empty d.commentaire and d.validation == 'REFUSE' ? d.commentaire : '—'}</td>
                        </tr>
                    </c:forEach>
                </tbody>
            </table>
        </c:otherwise>
    </c:choose>

    <%-- ===== Section 3a : prévenir d'une absence à un cours précis (Story 26) ===== --%>
    <h2>Prévenir d'une absence à un cours</h2>
    <c:choose>
        <c:when test="${empty seancesAVenir}">
            <p class="empty">Aucune séance à venir trouvée pour votre classe.</p>
        </c:when>
        <c:otherwise>
            <div class="demande-form">
                <p style="font-size:0.9em;color:#555;">
                    Sélectionnez la séance concernée. L'enseignant sera notifié par mail.
                </p>
                <form method="post" action="${pageContext.request.contextPath}/justificatif"
                      enctype="multipart/form-data">
                    <input type="hidden" name="action" value="demande_seance"/>
                    <label>Séance *
                        <select name="idSeance" required>
                            <option value="">-- Choisir une séance --</option>
                            <c:forEach var="s" items="${seancesAVenir}">
                                <option value="${s.idSeance}">
                                    ${s.getCours() == null ? "" : s.getCours().getNomCours()} — ${s.heureDebut}
                                </option>
                            </c:forEach>
                        </select>
                    </label>
                    <label>Motif *
                        <input type="text" name="motif" placeholder="Ex. : rendez-vous médical..." required/>
                    </label>
                    <label>Justificatif PDF (optionnel)
                        <input type="file" name="fichierPdf" accept=".pdf"/>
                    </label>
                    <button type="submit">Envoyer la demande</button>
                </form>
            </div>
        </c:otherwise>
    </c:choose>

    <%-- ===== Section 3b : déclaration sur une plage de dates (Story 27) ===== --%>
    <h2>Déclarer une absence sur une période</h2>
    <div class="demande-form">
        <p style="font-size:0.9em;color:#555;">
            Pour une absence couvrant plusieurs jours (hospitalisation, stage, etc.).
        </p>
        <form method="post" action="${pageContext.request.contextPath}/justificatif" enctype="multipart/form-data">
            <input type="hidden" name="action" value="demande"/>
            <label>Date et heure de début *
                <input type="datetime-local" name="dateDebut" required/>
            </label>
            <label>Date et heure de fin *
                <input type="datetime-local" name="dateFin" required/>
            </label>
            <label>Motif
                <input type="text" name="motif" placeholder="Ex. : hospitalisation, convocation..."/>
            </label>
            <label>Justificatif PDF (optionnel)
                <input type="file" name="fichierPdf" accept=".pdf"/>
            </label>
            <button type="submit">Soumettre la déclaration</button>
        </form>
    </div>
</body>
</html>
