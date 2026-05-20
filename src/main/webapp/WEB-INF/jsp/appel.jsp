<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib prefix="c"   uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<%@ taglib prefix="fn"  uri="http://java.sun.com/jsp/jstl/functions" %>
<!DOCTYPE html>
<html lang="fr">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Appel — ${seance.cours == null ? '' : seance.cours.nomCours}</title>
</head>
<body style="padding:24px; font-family:sans-serif;">

    <nav>
        <a href="${pageContext.request.contextPath}/home?noredirect=true">← Accueil</a> |
        <a href="${pageContext.request.contextPath}/seances">← Séances</a>
    </nav>

    <h2>Fiche d'Appel</h2>

    <%-- ── Infos séance ── --%>
    <section>
        <h3>Cours : ${seance.cours == null ? '—' : seance.cours.nomCours}</h3>
        <p>
            <c:set var="dtDebut" value="${seance.heureDebut}"/>
            <fmt:parseDate value="${dtDebut}" pattern="yyyy-MM-dd'T'HH:mm" var="parsedDebut"/>
            <strong>Date :</strong> <fmt:formatDate value="${parsedDebut}" pattern="dd/MM/yyyy"/>&nbsp;&nbsp;
            <strong>Début :</strong> <fmt:formatDate value="${parsedDebut}" pattern="HH:mm"/>
            <c:if test="${not empty seance.heureFin}">
                <c:set var="dtFin" value="${seance.heureFin}"/>
                <fmt:parseDate value="${dtFin}" pattern="yyyy-MM-dd'T'HH:mm" var="parsedFin"/>
                &nbsp;&nbsp;<strong>Fin :</strong> <fmt:formatDate value="${parsedFin}" pattern="HH:mm"/>
            </c:if>
        </p>
    </section>

    <c:if test="${seance.appelFait}">
        <p style="color:green; font-weight:bold;">✓ Appel déjà effectué — vous pouvez modifier ci-dessous.</p>
    </c:if>
	<section>
		    <c:choose>
		        <c:when test="${empty etudiants}">
		            <p>Aucun étudiant inscrit dans les classes de cette séance.</p>
		        </c:when>
		        <c:otherwise>
		            <form method="post" action="${pageContext.request.contextPath}/appel">
		                <input type="hidden" name="idSeance" value="${seance.idSeance}"/>
		
		                <%-- ── Section ABJ : absences justifiées déclarées ── --%>
		                <c:if test="${not empty declarationMap}">
		                    <h3>Absences justifiées (ABJ)</h3>
		                    <p style="color:#555; font-size:0.9em;">
		                        Ces étudiants ont une absence déclarée et validée couvrant cette séance.
		                        Leur statut ABJ est enregistré automatiquement.
		                    </p>
		                    <table border="1" cellpadding="8">
		                        <thead>
		                            <tr>
										<th>Photo</th>
										<th>Étudiant</th>
										<th>FI/FA</th>
										<th>Statut</th>
										<th>Motif déclaré</th>
										<th>Période</th>
									</tr>
		                        </thead>
		                        <tbody>
		                            <c:forEach var="e" items="${etudiants}">
		                                <c:set var="decl" value="${declarationMap[e.id]}"/>
		                                <c:if test="${not empty decl}">
		                                    <%-- Inputs cachés : soumet automatiquement ABSENT pour cet étudiant --%>
		                                    <input type="hidden" name="idEtudiant"        value="${e.id}"/>
		                                    <input type="hidden" name="statut_${e.id}"    value="ABSENT"/>
		                                    <input type="hidden" name="annotation_${e.id}" value="ABJ"/>
		                                    <tr>
												<td>
													<!-- TODO: change by the student photo -->
													<img src="${pageContext.request.contextPath}/userPhoto?idUser=${e.id}" alt="Photo profil">
												</td>
		                                        <td><strong>${e.prenom} ${e.nom}</strong></td>
												<td>
													<c:choose>
		                                               <c:when test="${e.role.name == 'ELEVEFI'}">FI</c:when>
		                                               <c:when test="${e.role.name == 'ELEVEFA'}">FA</c:when>
		                                               <c:otherwise>—</c:otherwise>
                                        			</c:choose>
												</td> 
		                                        <td><strong style="color:#155724;">ABJ</strong></td>
		                                        <td>${not empty decl.commentaire ? decl.commentaire : '—'}</td>
		                                        <td style="font-size:0.85em;">${decl.dateDebut} → ${decl.dateFin}</td>
		                                    </tr>
		                                </c:if>
		                            </c:forEach>
		                        </tbody>
		                    </table>
		                    <br/>
		                </c:if>
					</form>
				</c:otherwise>
			</c:choose>
		</section>
	    <div >
	        <h4 style="margin-top: 0;">Ajouter un étudiant ponctuellement (Changement de groupe)</h4>
	        
	        <form method="post" action="${pageContext.request.contextPath}/appel/etudiant-ponctuel">
	            <input type="hidden" name="idSeance" value="${seance.idSeance}"/>
	            <input type="hidden" name="actionPonctuelle" value="ajouterPonctuel"/>
	            
	            <jsp:useBean id="userDao" class="miage.dao.UserDao" scope="page" />
	            <jsp:useBean id="presenceDaoFiltre" class="miage.dao.PresenceDao" scope="page" />
	            
	            <c:set var="tousLesEtudiants" value="${userDao.list()}" />
	            
	            <select name="idEtudiant" required style="padding: 5px;">
	                <option value="">-- Sélectionner un étudiant --</option>
	                <c:forEach var="tous" items="${tousLesEtudiants}">
	                    
	                    <c:set var="dejaDansLaListe" value="false" />
	                    <c:forEach var="officiel" items="${etudiants}">
	                        <c:if test="${officiel.id == tous.id}">
	                            <c:set var="dejaDansLaListe" value="true" />
	                        </c:if>
	                    </c:forEach>
	                    
	                    <c:set var="presPonctuelle" value="${presenceDaoFiltre.findBySeanceAndEtudiant(seance.idSeance, tous.id)}" />
	                    <c:if test="${presPonctuelle != null}">
	                        <c:set var="dejaDansLaListe" value="true" />
	                    </c:if>
	                    
	                    <c:if test="${!dejaDansLaListe}">
	                        <c:if test="${tous.role == 'ELEVEFI' || tous.role == 'ELEVEFA' || tous.role.name() == 'ELEVEFI' || tous.role.name() == 'ELEVEFA'}">
	                            <option value="${tous.id}">${tous.nom.toUpperCase()} ${tous.prenom} (${tous.role})</option>
	                        </c:if>
	                    </c:if>
	                    
	                </c:forEach>
	            </select>
	            
	            <button type="submit">
	                Ajouter à la liste
	            </button>
	        </form>
	    </div>
    	
		<c:choose>
			<c:when test="${empty etudiants}">
				<p>Aucun étudiant inscrit dans les classes de cette séance.</p>
			</c:when>
			<c:otherwise>
				<form method="post" action="${pageContext.request.contextPath}/appel">
					<input type="hidden" name="idSeance" value="${seance.idSeance}"/>
					<table border="1" cellpadding="8" style="border-collapse: collapse; width: 100%;">
						<thead>
							<tr style="background-color: #eee;">
								<th>Photo</th>
								<th>Étudiant</th>
								<th>FI/FA</th>
								<th>Statut</th>
								<th>Annotation</th>
								<th>Action</th>
							</tr>
						</thead>
						<tbody>
							
							<c:forEach var="e" items="${etudiants}">
								<c:set var="p" value="${presenceMap[e.id]}"/>
								<input type="hidden" name="idEtudiant" value="${e.id}"/>
								
								<%-- Détection si l'élève a l'annotation ponctuelle --%>
								<c:set var="isPonctuel" value="${p != null && p.annotation == 'changement de groupe'}"/>
								
								<tr style="${isPonctuel ? 'background-color: #fff9e6;' : ''}">
									<td>
										<!-- TODO: change by the student photo -->
										<img src="${pageContext.request.contextPath}/userPhoto?idUser=${e.id}" alt="Photo profil">
									</td>
									<td>
										${e.prenom} ${e.nom}
										<c:if test="${isPonctuel}">
											<span style="background: #ffc107; font-size: 11px; padding: 2px 5px; border-radius: 3px; margin-left: 5px; font-weight: bold;">Ponctuel</span>
										</c:if>
									</td>
									<td>
										<c:choose>
                                               <c:when test="${e.role.name == 'ELEVEFI'}">FI</c:when>
                                               <c:when test="${e.role.name == 'ELEVEFA'}">FA</c:when>
                                               <c:otherwise>—</c:otherwise>
                                        </c:choose>
									</td> 
									<td>
										<label>
											<input type="radio" name="statut_${e.id}" value="PRESENT"
												   ${(p == null || p.statut == 'PRESENT') ? 'checked' : ''}/> Présent
										</label> &nbsp;
										<label>
											<input type="radio" name="statut_${e.id}" value="EN_RETARD"
												   ${(p != null && p.statut == 'EN_RETARD') ? 'checked' : ''}/> En retard
										</label> &nbsp;
										<label>
											<input type="radio" name="statut_${e.id}" value="ABSENT"
												   ${(p != null && p.statut == 'ABSENT') ? 'checked' : ''}/> Absent
										</label>
									</td>
									<td>
										<input type="text" name="annotation_${e.id}"
											   value="${p != null ? p.annotation : ''}"
											   placeholder="Commentaire (optionnel)"
											   style="width: 260px;"/>
									</td>
									<td>
										<%-- Si l'étudiant est ponctuel, on affiche le bouton Retirer ici aussi par sécurité --%>
										<c:if test="${isPonctuel}">
											<button type="submit" 
													formaction="${pageContext.request.contextPath}/appel/etudiant-ponctuel?idSeance=${seance.idSeance}&idEtudiant=${e.id}&actionPonctuelle=retirerPonctuel"
													formmethod="post"
													style="background-color: #dc3545; color: white; border: none; padding: 5px 10px; cursor: pointer; border-radius: 3px;"
													onclick="return confirm('Retirer cet étudiant de cette séance ?');">
												Retirer
											</button>
										</c:if>
									</td>
								</tr>
							</c:forEach>

							<jsp:useBean id="presenceDaoAffichage" class="miage.dao.PresenceDao" scope="page" />
							
							<c:forEach var="pres" items="${presenceDaoAffichage.listBySeance(seance)}">
								<c:if test="${pres.annotation == 'changement de groupe'}">
									<c:set var="etudPonctuel" value="${pres.etudiant}" />
									<input type="hidden" name="idEtudiant" value="${etudPonctuel.id}"/>
									
									<tr style="background-color: #fff9e6;">
										<td>
											<!-- TODO: change by the student photo -->
											<img src="${pageContext.request.contextPath}/userPhoto?idUser=${etudPonctuel.id}" alt="Photo profil">
										</td>
										<td>
											${etudPonctuel.prenom} ${etudPonctuel.nom}
											<span style="background: #ffc107; font-size: 11px; padding: 2px 5px; border-radius: 3px; margin-left: 5px; font-weight: bold;">Ponctuel</span>
										</td>
										<td>
											<c:choose>
                                                <c:when test="${etudPonctuel.role.name == 'ELEVEFI'}">FI</c:when>
                                                <c:when test="${etudPonctuel.role.name == 'ELEVEFA'}">FA</c:when>
                                                <c:otherwise>—</c:otherwise>
                                            </c:choose>
										</td>
										<td>
											<label>
												<input type="radio" name="statut_${etudPonctuel.id}" value="PRESENT" ${(pres.statut == 'PRESENT') ? 'checked' : ''}/> Présent
											</label> &nbsp;
											<label>
												<input type="radio" name="statut_${etudPonctuel.id}" value="EN_RETARD" ${(pres.statut == 'EN_RETARD') ? 'checked' : ''}/> En retard
											</label> &nbsp;
											<label>
												<input type="radio" name="statut_${etudPonctuel.id}" value="ABSENT" ${(pres.statut == 'ABSENT') ? 'checked' : ''}/> Absent
											</label>
										</td>
										<td>
											<input type="text" name="annotation_${etudPonctuel.id}" value="${pres.annotation}" style="width: 260px;"/>
										</td>
										<td>
											<button type="submit" 
													formaction="${pageContext.request.contextPath}/appel/etudiant-ponctuel?idSeance=${seance.idSeance}&idEtudiant=${etudPonctuel.id}&actionPonctuelle=retirerPonctuel"
													formmethod="post"
													style="background-color: #dc3545; color: white; border: none; padding: 4px 8px; cursor: pointer; border-radius: 3px;"
													onclick="return confirm('Retirer cet étudiant de la séance ?');">
												Retirer
											</button>
										</td>
									</tr>
								</c:if>
							</c:forEach>

						</tbody>
					</table>
					<p><button type="submit" style="padding: 10px 20px; font-weight: bold;">Valider l'appel</button></p>
				</form>
			</c:otherwise>
		</c:choose>
    </div>
</body>
</html>
