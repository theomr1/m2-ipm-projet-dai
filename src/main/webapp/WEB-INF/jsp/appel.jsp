<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<!DOCTYPE html>
<html lang="fr">
<head>
    <meta charset="UTF-8">
	<meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Appel — ${seance.nomSeance}</title>
</head>
<body>
    <nav>
        <a href="${pageContext.request.contextPath}/home?noredirect=true">← Accueil</a>
		<span class="nav-separator">|</span>
        <a href="${pageContext.request.contextPath}/seances">← Séances</a>
    </nav>
	
	<div class="container">
	    <h2>Fiche d'Appel</h2>
		<section class="section-about">
			<h3>Cours : ${seance.nomSeance} | Classe : MIAGE M2 IPM</h3>
			<div class="informations">
			    <p>
					<!-- Parse the begin date -->
					<c:set var="BDateString" value="${seance.heureDebut}" />
					<fmt:parseDate value="${BDateString}" pattern="yyyy-MM-dd'T'HH:mm" var="parsedBDateObject" />
					<strong>Date :</strong> <fmt:formatDate value="${parsedBDateObject}" pattern="dd/MM/yyyy" />&nbsp;&nbsp;
					<strong>Début :</strong> <fmt:formatDate value="${parsedBDateObject}" pattern="HH:mm" />&nbsp;&nbsp;
	
					<!-- Parse the end date -->
					<c:set var="EDateString" value="${seance.heureFin}" />
					<fmt:parseDate value="${EDateString}" pattern="yyyy-MM-dd'T'HH:mm" var="parsedEDateObject" />
					<strong>Fin :</strong> <fmt:formatDate value="${parsedEDateObject}" pattern="HH:mm" />&nbsp;&nbsp;
				</p>
			</div>
		</section>
		<section id="section-students">			
		    <c:if test="${seance.appelFait}">
		        <p style="color: green; font-weight: bold;">✓ Appel déjà effectué — vous pouvez modifier les présences ci-dessous.</p>
		    </c:if>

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
													<img src="${pageContext.request.contextPath}/userPhoto" alt="Photo profil">
												</td>
		                                        <td><strong>${e.prenom} ${e.nom}</strong></td>
												<td>
													<!-- TODO: change by the student value (fi or fa) -->
													<span class="badge-fi">FI</span>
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

		                <%-- ── Section appel normal ── --%>
						<div>
			                <h3>Appel</h3>
							<div id='add-student-container'>
						      <h4 style="margin-top: 0;">Ajouter un étudiant ponctuellement (Changement de groupe)</h4>
						      <form method="post" action="${pageContext.request.contextPath}/appel/etudiant-ponctuel">
						          <input type="hidden" name="idSeance" value="${seance.idSeance}"/>
						          <input type="hidden" name="actionPonctuelle" value="ajouterPonctuel"/>
						          
						          <select name="idEtudiant" required style="padding: 5px;">
						              <option value="">-- Sélectionner un étudiant --</option>
						              <c:forEach var="tous" items="${tousLesEtudiants}">
						                  <option value="${tous.id}">${tous.nom.toUpperCase()} ${tous.prenom}</option>
						              </c:forEach>
						          </select>
						          
						          <button type="submit" ">
						              Ajouter à la liste
						          </button>
						      </form>
							</div>
			                <table border="1" cellpadding="8">
								<colgroup>
								    <col class="col-photo">
								    <col class="col-etudiant">
								    <col class="col-fifa">
								    <col class="col-statut">
								    <col class="col-annot">
							  	</colgroup>
			                    <thead>
			                        <tr>
										<th>Photo</th>
										<th>Étudiant</th>
										<th>FI/FA</th>
										<th>Statut</th>
										<th>Annotation</th>
									</tr>
			                    </thead>
			                    <tbody>
			                        <c:forEach var="e" items="${etudiants}">
			                            <c:set var="decl" value="${declarationMap[e.id]}"/>
			                            <c:if test="${empty decl}">
			                                <c:set var="p" value="${presenceMap[e.id]}"/>
			                                <input type="hidden" name="idEtudiant" value="${e.id}"/>
			                                <tr>
												<td>
													<!-- TODO: change by the student photo -->
													<img src="${pageContext.request.contextPath}/userPhoto" alt="Photo profil">
												</td>
			                                    <td>${e.prenom} ${e.nom}</td>
												<td>
													<!-- TODO: change by the student value (fi or fa) -->
													<span class="badge-fi">FI</span>
												</td> 
			                                    <td>
			                                        <label>
			                                            <input type="radio" name="statut_${e.id}" value="PRESENT"
			                                                   ${(p == null or p.statut == 'PRESENT') ? 'checked' : ''}/>
			                                            Présent
			                                        </label>
			                                        &nbsp;
			                                        <label>
			                                            <input type="radio" name="statut_${e.id}" value="EN_RETARD"
			                                                   ${(p != null and p.statut == 'EN_RETARD') ? 'checked' : ''}/>
			                                            En retard
			                                        </label>
			                                        &nbsp;
			                                        <label>
			                                            <input type="radio" name="statut_${e.id}" value="ABSENT"
			                                                   ${(p != null and p.statut == 'ABSENT') ? 'checked' : ''}/>
			                                            Absent
			                                        </label>
			                                    </td>
			                                    <td>
			                                        <input type="text" name="annotation_${e.id}"
			                                               value="${p != null ? p.annotation : ''}"
			                                               placeholder="Commentaire (optionnel)"/>
			                                    </td>
			                                </tr>
			                            </c:if>
			                        </c:forEach>
			                    </tbody>
			                </table>
						</div>
		
		                <p><button type="submit">Valider l'appel</button></p>
		            </form>
		        </c:otherwise>
		    </c:choose>
		</section>
	</div>
</body>
</html>
