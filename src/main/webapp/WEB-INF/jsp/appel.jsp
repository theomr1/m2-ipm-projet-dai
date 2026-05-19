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
<body style="padding: 24px; font-family: sans-serif;">
    <nav>
        <a href="${pageContext.request.contextPath}/home">← Accueil</a> |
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
					</form>
				</c:otherwise>
		</c:choose>
    <c:if test="${seance.appelFait}">
        <p style="color: green; font-weight: bold;">✓ Appel déjà effectué — vous pouvez modifier les présences ci-dessous.</p>
    </c:if>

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
                            <th>Étudiant</th>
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
                                    ${e.prenom} ${e.nom}
                                    <c:if test="${isPonctuel}">
                                        <span style="background: #ffc107; font-size: 11px; padding: 2px 5px; border-radius: 3px; margin-left: 5px; font-weight: bold;">Ponctuel</span>
                                    </c:if>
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
                                        ${etudPonctuel.prenom} ${etudPonctuel.nom}
                                        <span style="background: #ffc107; font-size: 11px; padding: 2px 5px; border-radius: 3px; margin-left: 5px; font-weight: bold;">Ponctuel</span>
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
</body>
</html><%@ page contentType="text/html;charset=UTF-8" %>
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
<body style="padding: 24px; font-family: sans-serif;">
    <nav>
        <a href="${pageContext.request.contextPath}/home">← Accueil</a> |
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

    <c:if test="${seance.appelFait}">
        <p style="color: green; font-weight: bold;">✓ Appel déjà effectué — vous pouvez modifier les présences ci-dessous.</p>
    </c:if>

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
                            <th>Étudiant</th>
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
                                    ${e.prenom} ${e.nom}
                                    <c:if test="${isPonctuel}">
                                        <span style="background: #ffc107; font-size: 11px; padding: 2px 5px; border-radius: 3px; margin-left: 5px; font-weight: bold;">Ponctuel</span>
                                    </c:if>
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
                                        ${etudPonctuel.prenom} ${etudPonctuel.nom}
                                        <span style="background: #ffc107; font-size: 11px; padding: 2px 5px; border-radius: 3px; margin-left: 5px; font-weight: bold;">Ponctuel</span>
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
</body>
</html>