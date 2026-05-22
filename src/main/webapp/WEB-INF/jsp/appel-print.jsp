<%@ page contentType="text/html;charset=UTF-8" %>
    <%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
        <%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
            <%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions" %>
                <!DOCTYPE html>
                <html lang="fr">

                <head>
                    <meta charset="UTF-8">
                    <title>Fiche d'appel — ${not empty seance.cours ? seance.cours.nomCours : 'Séance sans cours'}
                    </title>
                    <style>
                        @page {
                            size: A4 portrait;
                            margin: 16mm 14mm;
                        }

                        * {
                            box-sizing: border-box;
                            margin: 0;
                            padding: 0;
                        }

                        body {
                            font-family: Arial, Helvetica, sans-serif;
                            font-size: 10pt;
                            color: #000;
                            background: #fff;
                        }

                        /* ─── En-tête université ─── */
                        .univ-header {
                            display: flex;
                            justify-content: space-between;
                            align-items: flex-start;
                            padding-bottom: 4mm;
                            margin-bottom: 4mm;
                            border-bottom: 3px solid #6b1f2e;
                        }

                        .univ-name {
                            font-size: 14pt;
                            font-weight: bold;
                            color: #6b1f2e;
                        }

                        .univ-sub {
                            font-size: 9pt;
                            color: #444;
                            margin-top: 1mm;
                        }

                        .univ-right {
                            text-align: right;
                            font-size: 8.5pt;
                            color: #555;
                            line-height: 1.5;
                        }

                        /* ─── Titre document ─── */
                        .doc-title {
                            text-align: center;
                            font-size: 14pt;
                            font-weight: bold;
                            letter-spacing: 1.5px;
                            text-transform: uppercase;
                            color: #6b1f2e;
                            border: 2.5px solid #6b1f2e;
                            padding: 3mm 6mm;
                            margin: 4mm 0;
                        }

                        /* ─── Bloc infos ─── */
                        .info-grid {
                            display: grid;
                            grid-template-columns: 1fr 1fr;
                            gap: 2mm 8mm;
                            border: 1px solid #bbb;
                            padding: 4mm;
                            margin-bottom: 5mm;
                            background: #fafafa;
                            -webkit-print-color-adjust: exact;
                            print-color-adjust: exact;
                        }

                        .info-row {
                            display: flex;
                            gap: 4px;
                            font-size: 9.5pt;
                            align-items: baseline;
                        }

                        .info-label {
                            font-weight: bold;
                            white-space: nowrap;
                            min-width: 78px;
                        }

                        .info-value {
                            border-bottom: 1px dotted #999;
                            flex: 1;
                            padding-bottom: 1px;
                        }

                        /* ─── Tableau ─── */
                        table {
                            width: 100%;
                            border-collapse: collapse;
                            font-size: 9pt;
                        }

                        thead tr {
                            background: #6b1f2e;
                            -webkit-print-color-adjust: exact;
                            print-color-adjust: exact;
                        }

                        thead th {
                            color: #fff;
                            padding: 2.5mm 2mm;
                            text-align: center;
                            font-weight: bold;
                            font-size: 8pt;
                            letter-spacing: 0.3px;
                            border: 1px solid #4a0f1e;
                        }

                        thead th.th-left {
                            text-align: left;
                            padding-left: 3mm;
                        }

                        tbody tr {
                            border-bottom: 1px solid #ddd;
                        }

                        tbody tr:nth-child(even) {
                            background: #f7f7f7;
                            -webkit-print-color-adjust: exact;
                            print-color-adjust: exact;
                        }

                        tbody tr {
                            background: #fff;
                        }

                        tbody td {
                            padding: 2mm 2mm;
                            border: 1px solid #ccc;
                            vertical-align: middle;
                        }

                        .td-num {
                            text-align: center;
                            width: 8mm;
                            font-size: 8pt;
                            color: #666;
                        }

                        .td-photo {
                            text-align: center;
                            width: 14mm;
                            padding: 1mm 1mm;
                        }

                        .td-nom {
                            width: 34mm;
                            font-weight: bold;
                            font-size: 9.5pt;
                        }

                        .td-prenom {
                            width: 28mm;
                        }

                        .td-type {
                            text-align: center;
                            width: 12mm;
                            font-size: 8pt;
                            font-weight: bold;
                        }

                        .td-check {
                            text-align: center;
                            width: 16mm;
                            font-size: 13pt;
                            line-height: 1;
                        }

                        .td-sign {
                            width: auto;
                        }

                        .td-name-content {
                            display: flex;
                            flex-direction: column;
                            gap: 1mm;
                        }

                        .print-history {
                            display: inline-flex;
                            align-items: center;
                            flex-wrap: wrap;
                            gap: 2mm;
                            font-size: 7.5pt;
                            line-height: 1.2;
                        }

                        .print-history-gauge {
                            display: inline-flex;
                            gap: 1px;
                        }

                        .print-history-gauge i {
                            width: 3mm;
                            height: 1.8mm;
                            border-radius: 99px;
                            background: #d7d7d7;
                            display: inline-block;
                        }

                        .print-history-gauge i.filled {
                            background: #6b1f2e;
                        }

                        .print-history-label {
                            font-weight: bold;
                        }

                        .print-history-count {
                            color: #555;
                            font-weight: bold;
                        }

                        .print-avatar {
                            width: 11mm;
                            height: 11mm;
                            border-radius: 50%;
                            object-fit: cover;
                            border: 1px solid #888;
                            display: block;
                            margin: 0 auto;
                            -webkit-print-color-adjust: exact;
                            print-color-adjust: exact;
                        }

                        .mark-p {
                            color: #1a7a1a;
                            font-weight: bold;
                        }

                        .mark-a {
                            color: #cc0000;
                            font-weight: bold;
                        }

                        .mark-r {
                            color: #b06000;
                            font-weight: bold;
                            font-size: 10pt;
                        }

        .row-abj      { background: #e8f4fd !important; -webkit-print-color-adjust: exact; print-color-adjust: exact; }
        .row-ponctuel {
                            background: #fff8e0 !important;
                            -webkit-print-color-adjust: exact;
                            print-color-adjust: exact;
                        }

                        .row-absent {
                            background: rgba(220, 53, 69, 0.30) !important;
                            -webkit-print-color-adjust: exact;
                            print-color-adjust: exact;
                        }

                        .row-retard {
                            background: rgba(255, 140, 0, 0.30) !important;
                            -webkit-print-color-adjust: exact;
                            print-color-adjust: exact;
                        }

                        .ponctuel-tag {
                            display: inline-block;
                            font-size: 6.5pt;
                            color: #8a6000;
                            font-weight: bold;
                            border: 1px solid #c8a000;
                            padding: 0 2px;
                            margin-left: 2px;
                            vertical-align: middle;
                        }

                        /* ─── Pied de page ─── */
                        .footer {
                            margin-top: 8mm;
                            display: flex;
                            justify-content: space-between;
                            align-items: flex-end;
                        }

                        .sign-block {
                            font-size: 8.5pt;
                        }

                        .sign-line {
                            border-top: 1px solid #000;
                            width: 70mm;
                            margin-top: 10mm;
                            padding-top: 1mm;
                            text-align: center;
                            font-size: 8pt;
                            color: #555;
                        }

                        .legend {
                            font-size: 7.5pt;
                            color: #666;
                            border-top: 1px solid #ddd;
                            padding-top: 3mm;
                            margin-top: 5mm;
                        }

                        .legend-item {
                            display: inline-block;
                            margin-right: 6mm;
                        }

                        .footer-stamp {
                            text-align: right;
                            font-size: 8pt;
                            color: #888;
                            line-height: 1.6;
                        }
                    </style>
                </head>

                <body>

                    <%-- Résolution des dates --%>
                        <c:if test="${not empty seance.heureDebut}">
                            <c:set var="dtDebut" value="${seance.heureDebut}" />
                            <fmt:parseDate value="${dtDebut}" pattern="yyyy-MM-dd'T'HH:mm" var="parsedDebut" />
                        </c:if>
                        <c:if test="${not empty seance.heureFin}">
                            <c:set var="dtFin" value="${seance.heureFin}" />
                            <fmt:parseDate value="${dtFin}" pattern="yyyy-MM-dd'T'HH:mm" var="parsedFin" />
                        </c:if>

                        <%-- En-tête université --%>
                            <div class="univ-header">
                                <div>
                                    <div class="univ-name">Université Toulouse Capitole</div>
                                    <div class="univ-sub">IAE — Master MIAGE</div>
                                    <div class="univ-sub">Service de la Scolarité</div>
                                </div>
                                <div class="univ-right">
                                    Année universitaire 2025–2026<br>
                                    <strong>Document officiel — à conserver</strong>
                                </div>
                            </div>

                            <%-- Titre --%>
                                <div class="doc-title">Feuille d'Émargement &mdash; Fiche d'Appel</div>

                                <%-- Informations séance --%>
                                    <div class="info-grid">
                                        <div class="info-row">
                                            <span class="info-label">Cours :</span>
                                            <span class="info-value">${not empty seance.cours ? seance.cours.nomCours :
                                                '—'}</span>
                                        </div>
                                        <div class="info-row">
                                            <span class="info-label">Date :</span>
                                            <span class="info-value">
                                                <c:choose>
                                                    <c:when test="${not empty parsedDebut}">
                                                        <fmt:formatDate value="${parsedDebut}" pattern="dd/MM/yyyy" />
                                                    </c:when>
                                                    <c:otherwise>—</c:otherwise>
                                                </c:choose>
                                            </span>
                                        </div>
                                        <div class="info-row">
                                            <span class="info-label">Enseignant :</span>
                                            <span class="info-value">
                                                <c:choose>
                                                    <c:when test="${not empty seance.enseignant}">
                                                        ${seance.enseignant.prenom}
                                                        ${fn:toUpperCase(seance.enseignant.nom)}</c:when>
                                                    <c:otherwise>—</c:otherwise>
                                                </c:choose>
                                            </span>
                                        </div>
                                        <div class="info-row">
                                            <span class="info-label">Horaire :</span>
                                            <span class="info-value">
                                                <c:if test="${not empty parsedDebut}">
                                                    <fmt:formatDate value="${parsedDebut}" pattern="HH:mm" />
                                                    <c:if test="${not empty parsedFin}"> &ndash;
                                                        <fmt:formatDate value="${parsedFin}" pattern="HH:mm" />
                                                    </c:if>
                                                </c:if>
                                            </span>
                                        </div>
                                        <div class="info-row">
                                            <span class="info-label">Classe(s) / Grp :</span>
                                            <span class="info-value">
                                                <c:forEach var="cl" items="${seance.classes}" varStatus="s">
                                                    ${cl.nomClasse}<c:if test="${!s.last}">, </c:if>
                                                </c:forEach>
                                                <c:if test="${not empty seance.groupes}">
                                                    &nbsp;|&nbsp;
                                                    <c:forEach var="g" items="${seance.groupes}" varStatus="st">${g.nomGroupe}<c:if test="${!st.last}">, </c:if></c:forEach>
                                                </c:if>
                                            </span>
                                        </div>
                                        <div class="info-row">
                                            <span class="info-label">Statut appel :</span>
                                            <span class="info-value">
                                                <c:choose>
                                                    <c:when test="${seance.appelFait}"><strong>Effectué</strong>
                                                    </c:when>
                                                    <c:otherwise>Non effectué</c:otherwise>
                                                </c:choose>
                                            </span>
                                        </div>
                                    </div>


<%-- Tableau : Absences Justifiées (ABJ) --%>
<c:if test="${not empty declarationMap}">
<div style="margin-bottom: 5mm;">
    <h3 style="font-size: 11pt; color: #6b1f2e; margin-bottom: 2mm;">Absences Justifiées (ABJ)</h3>
    <table>
        <thead>
            <tr>
                <th class="td-num">N°</th>
                <th class="td-photo">Photo</th>
                <th class="th-left td-nom">NOM</th>
                <th class="th-left td-prenom">Prénom</th>
                <th class="td-type">Type</th>
                <th class="td-check">Statut</th>
                <th class="th-left td-sign">Observation</th>
            </tr>
        </thead>
        <tbody>
            <c:set var="abjCount" value="0"/>
            <c:forEach var="e" items="${etudiants}">
                <c:set var="decl" value="${declarationMap[e.id]}"/>
                <c:if test="${not empty decl}">
                    <c:set var="abjCount" value="${abjCount + 1}"/>
                    <tr class="row-abj">
                        <td class="td-num">${abjCount}</td>
                        <td class="td-photo"><img class="print-avatar" src="${pageContext.request.contextPath}/userPhoto?idUser=${e.id}" alt=""/></td>
                        <td class="td-nom">${fn:toUpperCase(e.nom)}</td>
                        <td class="td-prenom">${e.prenom}</td>
                        <td class="td-type">
                            <c:choose>
                                <c:when test="${e.role.name == 'ELEVEFI'}">FI</c:when>
                                <c:when test="${e.role.name == 'ELEVEFA'}">FA</c:when>
                                <c:otherwise>—</c:otherwise>
                            </c:choose>
                        </td>
                        <td class="td-check"><span style="color:#0056b3;font-weight:bold;">ABJ</span></td>
                        <td class="td-sign" style="font-size:8pt;">${not empty decl.commentaire ? decl.commentaire : 'Absence justifiée'}</td>
                    </tr>
                </c:if>
            </c:forEach>
        </tbody>
    </table>
</div>
</c:if>

<%-- Tableau principal : Appel --%>
<h3 style="font-size: 11pt; color: #6b1f2e; margin-bottom: 2mm;">Appel Général</h3>
<table>
    <thead>
        <tr>
            <th class="td-num">N°</th>
            <th class="td-photo">Photo</th>
            <th class="th-left td-nom">NOM</th>
            <th class="th-left td-prenom">Prénom</th>
            <th class="td-type">Type</th>
            <th class="td-check">Présent</th>
            <th class="td-check">Absent</th>
            <th class="td-check">Retard</th>
            <th class="th-left td-sign">Observation</th>
        </tr>
    </thead>
    <tbody>
        <c:set var="mainCount" value="0"/>
        
        <%-- Élèves de la classe sans ABJ --%>
        <c:forEach var="e" items="${etudiants}">
            <c:if test="${not (seance.appelFait and empty presenceMap[e.id] and empty declarationMap[e.id])}">
                <c:set var="decl" value="${declarationMap[e.id]}"/>
                <c:if test="${empty decl}">
                    <c:set var="mainCount" value="${mainCount + 1}"/>
                    <c:set var="p" value="${presenceMap[e.id]}"/>
                    <tr class="${p!=null and p.statut=='ABSENT' ? 'row-absent' : (p!=null and p.statut=='EN_RETARD' ? 'row-retard' : '')}">
                        <td class="td-num">${mainCount}</td>
                        <td class="td-photo"><img class="print-avatar" src="${pageContext.request.contextPath}/userPhoto?idUser=${e.id}" alt=""/></td>
                        <td class="td-nom">${fn:toUpperCase(e.nom)}</td>
                        <td class="td-prenom">${e.prenom}</td>
                        <td class="td-type">
                            <c:choose>
                                <c:when test="${e.role.name == 'ELEVEFI'}">FI</c:when>
                                <c:when test="${e.role.name == 'ELEVEFA'}">FA</c:when>
                                <c:otherwise>—</c:otherwise>
                            </c:choose>
                        </td>
                        <td class="td-check">
                            <c:if test="${p == null or p.statut == 'PRESENT'}"><span class="mark-p">&#10003;</span></c:if>
                        </td>
                        <td class="td-check">
                            <c:if test="${p != null and p.statut == 'ABSENT'}"><span class="mark-a">&#10007;</span></c:if>
                        </td>
                        <td class="td-check">
                            <c:if test="${p != null and p.statut == 'EN_RETARD'}"><span class="mark-r">R</span></c:if>
                        </td>
                        <td class="td-sign" style="font-size:8pt;">
                            <c:if test="${p != null and not empty p.annotation}">${p.annotation}</c:if>
                        </td>
                    </tr>
                </c:if>
            </c:if>
        </c:forEach>
        
        <%-- Élèves ponctuels (A l'aide d'un dedoublonneur string pour eviter l'impression en double d'erreurs session Hibernate) --%>
        <c:set var="printedPonctuels1" value="," />
        <c:forEach var="e" items="${ponctuels}">
            <c:set var="searchStr" value=",${e.id}," />
            <c:if test="${not fn:contains(printedPonctuels1, searchStr)}">
                <c:set var="printedPonctuels1" value="${printedPonctuels1}${e.id}," />
                <c:set var="mainCount" value="${mainCount + 1}"/>
                <c:set var="p" value="${presenceMap[e.id]}"/>
                <tr class="row-ponctuel ${p!=null and p.statut=='ABSENT' ? 'row-absent' : (p!=null and p.statut=='EN_RETARD' ? 'row-retard' : '')}">
                    <td class="td-num">${mainCount}</td>
                    <td class="td-photo"><img class="print-avatar" src="${pageContext.request.contextPath}/userPhoto?idUser=${e.id}" alt=""/></td>
                    <td class="td-nom">${fn:toUpperCase(e.nom)} <span class="ponctuel-tag">PONCTUEL</span></td>
                    <td class="td-prenom">${e.prenom}</td>
                    <td class="td-type">
                        <c:choose>
                            <c:when test="${e.role.name == 'ELEVEFI'}">FI</c:when>
                            <c:when test="${e.role.name == 'ELEVEFA'}">FA</c:when>
                            <c:otherwise>—</c:otherwise>
                        </c:choose>
                    </td>
                    <td class="td-check">
                        <c:if test="${p == null or p.statut == 'PRESENT'}"><span class="mark-p">&#10003;</span></c:if>
                    </td>
                    <td class="td-check">
                        <c:if test="${p != null and p.statut == 'ABSENT'}"><span class="mark-a">&#10007;</span></c:if>
                    </td>
                    <td class="td-check">
                        <c:if test="${p != null and p.statut == 'EN_RETARD'}"><span class="mark-r">R</span></c:if>
                    </td>
                    <td class="td-sign" style="font-size:8pt;">
                        <c:if test="${p != null and not empty p.annotation}">${p.annotation}</c:if>
                    </td>
                </tr>
            </c:if>
        </c:forEach>
    </tbody>
</table>
                                    <%-- Tableau d'émargement --%>
                                        <table>
                                            <thead>
                                                <tr>
                                                    <th class="td-num">N°</th>
                                                    <th class="td-photo">Photo</th>
                                                    <th class="th-left td-nom">NOM</th>
                                                    <th class="th-left td-prenom">Prénom</th>
                                                    <th class="td-type">Type</th>
                                                    <th class="td-check">Présent</th>
                                                    <th class="td-check">Absent</th>
                                                    <th class="td-check">Retard</th>
                                                    <th class="th-left td-sign">Observation</th>
                                                </tr>
                                            </thead>
                                            <tbody>
                                                <c:set var="rowCount" value="0" />
                                                <c:forEach var="e" items="${etudiants}">
                                                    <c:if test="${not (seance.appelFait and empty presenceMap[e.id] and empty declarationMap[e.id])}">
                                                        <c:set var="rowCount" value="${rowCount + 1}" />
                                                        <c:set var="p" value="${presenceMap[e.id]}" />
                                                        <tr class="${p!=null and p.statut=='ABSENT' ? 'row-absent' : (p!=null and p.statut=='EN_RETARD' ? 'row-retard' : '')}">
                                                            <td class="td-num">${rowCount}</td>
                                                            <td class="td-photo"><img class="print-avatar"
                                                                    src="${pageContext.request.contextPath}/userPhoto?idUser=${e.id}"
                                                                    alt="" /></td>
                                                            <td class="td-nom">
                                                                <div class="td-name-content">
                                                                    <span>${fn:toUpperCase(e.nom)}</span>
                                                                    <c:set var="history" value="${historyMap[e.id]}" />
                                                                    <c:if test="${not empty history and history.total > 0}">
                                                                        <span class="print-history ${history.levelCss}">
                                                                            <span class="print-history-gauge"
                                                                                aria-hidden="true">
                                                                                <i
                                                                                    class="${history.level >= 1 ? 'filled' : ''}"></i>
                                                                                <i
                                                                                    class="${history.level >= 2 ? 'filled' : ''}"></i>
                                                                                <i
                                                                                    class="${history.level >= 3 ? 'filled' : ''}"></i>
                                                                            </span>
                                                                            <span
                                                                                class="print-history-label">${history.absences}
                                                                                abs. / ${history.retards} ret. -
                                                                                ${history.label}</span>
                                                                        </span>
                                                                    </c:if>
                                                                </div>
                                                            </td>
                                                            <td class="td-prenom">${e.prenom}</td>
                                                            <td class="td-type">
                                                                <c:choose>
                                                                    <c:when test="${e.role.name == 'ELEVEFI'}">FI</c:when>
                                                                    <c:when test="${e.role.name == 'ELEVEFA'}">FA</c:when>
                                                                    <c:otherwise>—</c:otherwise>
                                                                </c:choose>
                                                            </td>
                                                            <td class="td-check">
                                                                <c:if test="${p == null or p.statut == 'PRESENT'}"><span
                                                                        class="mark-p">&#10003;</span></c:if>
                                                            </td>
                                                            <td class="td-check">
                                                                <c:if test="${p != null and p.statut == 'ABSENT'}"><span
                                                                        class="mark-a">&#10007;</span></c:if>
                                                            </td>
                                                            <td class="td-check">
                                                                <c:if test="${p != null and p.statut == 'EN_RETARD'}"><span
                                                                        class="mark-r">R</span></c:if>
                                                            </td>
                                                            <td class="td-sign" style="font-size:8pt;">
                                                                <c:if test="${p != null and not empty p.annotation}">
                                                                    ${p.annotation}</c:if>
                                                            </td>
                                                        </tr>
                                                    </c:if>
                                                </c:forEach>
                                                
                                                <c:set var="printedPonctuels2" value="," />
                                                <c:forEach var="e" items="${ponctuels}">
                                                    <c:set var="searchStr" value=",${e.id}," />
                                                    <c:if test="${not fn:contains(printedPonctuels2, searchStr)}">
                                                        <c:set var="printedPonctuels2" value="${printedPonctuels2}${e.id}," />
                                                        <c:set var="rowCount" value="${rowCount + 1}" />
                                                        <c:set var="p" value="${presenceMap[e.id]}" />
                                                        <tr class="row-ponctuel ${p!=null and p.statut=='ABSENT' ? 'row-absent' : (p!=null and p.statut=='EN_RETARD' ? 'row-retard' : '')}">
                                                            <td class="td-num">${rowCount}</td>
                                                            <td class="td-photo"><img class="print-avatar"
                                                                    src="${pageContext.request.contextPath}/userPhoto?idUser=${e.id}"
                                                                    alt="" /></td>
                                                            <td class="td-nom">
                                                                <div class="td-name-content">
                                                                    <span>${fn:toUpperCase(e.nom)} <span
                                                                            class="ponctuel-tag">PONCTUEL</span></span>
                                                                    <c:set var="history" value="${historyMap[e.id]}" />
                                                                    <c:if test="${not empty history and history.total > 0}">
                                                                        <span class="print-history ${history.levelCss}">
                                                                            <span class="print-history-gauge"
                                                                                aria-hidden="true">
                                                                                <i
                                                                                    class="${history.level >= 1 ? 'filled' : ''}"></i>
                                                                                <i
                                                                                    class="${history.level >= 2 ? 'filled' : ''}"></i>
                                                                                <i
                                                                                    class="${history.level >= 3 ? 'filled' : ''}"></i>
                                                                            </span>
                                                                            <span
                                                                                class="print-history-label">${history.absences}
                                                                                abs. / ${history.retards} ret. -
                                                                                ${history.label}</span>
                                                                        </span>
                                                                    </c:if>
                                                                </div>
                                                            </td>
                                                            <td class="td-prenom">${e.prenom}</td>
                                                            <td class="td-type">
                                                                <c:choose>
                                                                    <c:when test="${e.role.name == 'ELEVEFI'}">FI</c:when>
                                                                    <c:when test="${e.role.name == 'ELEVEFA'}">FA</c:when>
                                                                    <c:otherwise>—</c:otherwise>
                                                                </c:choose>
                                                            </td>
                                                            <td class="td-check">
                                                                <c:if test="${p == null or p.statut == 'PRESENT'}"><span
                                                                        class="mark-p">&#10003;</span></c:if>
                                                            </td>
                                                            <td class="td-check">
                                                                <c:if test="${p != null and p.statut == 'ABSENT'}"><span
                                                                        class="mark-a">&#10007;</span></c:if>
                                                            </td>
                                                            <td class="td-check">
                                                                <c:if test="${p != null and p.statut == 'EN_RETARD'}"><span
                                                                        class="mark-r">R</span></c:if>
                                                            </td>
                                                            <td class="td-sign" style="font-size:8pt;">
                                                                <c:if test="${p != null and not empty p.annotation}">
                                                                    ${p.annotation}</c:if>
                                                            </td>
                                                        </tr>
                                                    </c:if>
                                                </c:forEach>
                                            </tbody>
                                        </table>

                                        <%-- Légende --%>
                                            <div class="legend">
                                                <span class="legend-item"><strong
                                                        style="color:#1a7a1a;">&#10003;</strong> Présent</span>
                                                <span class="legend-item"><strong
                                                        style="color:#cc0000;">&#10007;</strong> Absent</span>
                                                <span class="legend-item"><strong style="color:#b06000;">R</strong> En
                                                    retard</span>
                                                <span class="legend-item" style="background:#e8f4fd;padding:0 3px;border:1px solid #0056b3;">Fond bleu = Absence justifiée (ABJ)</span>
    <span class="legend-item"
                                                    style="background:#fff8e0;padding:0 3px;border:1px solid #c8a000;">Fond
                                                    jaune = Étudiant ponctuel</span>
                                            </div>

                                            <%-- Pied de page --%>
                                                <div class="footer">
                                                    <div class="sign-block">
                                                        <div class="sign-line">Signature de l'enseignant</div>
                                                    </div>
													<div class="footer-stamp">
													    Imprimé le <%= new java.text.SimpleDateFormat("dd/MM/yyyy 'à' HH:mm").format(new java.util.Date()) %><br>
													    UT Capitole &mdash; Université Toulouse Capitole
													</div>
                                                </div>

                                                <script>
                                                    // Cacher les images cassées et attendre leur chargement pour lancer l'impression
                                                    document.querySelectorAll('img.print-avatar').forEach(function (img) {
                                                        img.addEventListener('error', function () {
                                                            this.style.visibility = 'hidden';
                                                        });
                                                    });
                                                                                                    window.addEventListener('load', function () {
                                                        var imgs = Array.prototype.slice.call(document.images);
                                                        var pending = imgs.filter(function (i) { return !i.complete; });
                                                        if (pending.length === 0) {
                                                            setTimeout(function () { window.print(); }, 100);
                                                            return;
                                                        }
                                                        var remaining = pending.length;
                                                        pending.forEach(function (i) {
                                                            var done = function () { if (--remaining <= 0) setTimeout(function () { window.print(); }, 100); };
                                                            i.addEventListener('load', done);
                                                            i.addEventListener('error', done);
                                                        });
                                                    });
                                                </script>
                </body>

                </html>