<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib prefix="c"   uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<%@ taglib prefix="fn"  uri="http://java.sun.com/jsp/jstl/functions" %>
<!DOCTYPE html>
<html lang="fr">
<head>
    <title>Calendrier — IPM Scolarité</title>
    <jsp:include page="/WEB-INF/jsp/partials/head.jsp"/>
</head>
<body>
<jsp:include page="/WEB-INF/jsp/partials/navbar.jsp"/>

<%-- Padding dédié calendrier (variable --cal-page-side dans miage.css) --%>
<div class="page-wrapper-cal">

    <div class="page-header">
        <h1 class="page-title"><i class="fas fa-calendar-alt"></i> Calendrier des séances</h1>
    </div>

    <%-- Layout : grille | panneau latéral --%>
    <div class="cal-layout">

        <%-- ══ Grille calendrier ══════════════════════════════════════════ --%>
        <div class="card-section">
            <div class="cal-nav">
                <a href="?semaine=${semainePrev}" class="btn btn-outline-primary btn-sm">
                    <i class="fas fa-chevron-left"></i> Préc.
                </a>
                <span class="cal-nav-title">
                    Semaine du ${lundi.dayOfMonth}/${lundi.monthValue}
                    au ${vendredi.dayOfMonth}/${vendredi.monthValue}/${vendredi.year}
                </span>
                <a href="?semaine=${semaineNext}" class="btn btn-outline-primary btn-sm">
                    Suiv. <i class="fas fa-chevron-right"></i>
                </a>
            </div>

            <div class="cal-outer">
                <div id="cal-container"
                     data-week-start="${lundi}"
                     data-week-end="${vendredi}"
                     style="display:flex;flex-direction:column;width:100%;">

                    <%-- En-tête jours --%>
                    <div style="display:flex;">
                        <div style="width:52px;flex-shrink:0;border:1px solid #eee;border-right:none;border-bottom:none;background:#f5f5f5;"></div>
                        <div class="cal-day-header">Lun ${jour1.dayOfMonth}/${jour1.monthValue}</div>
                        <div class="cal-day-header">Mar ${jour2.dayOfMonth}/${jour2.monthValue}</div>
                        <div class="cal-day-header">Mer ${jour3.dayOfMonth}/${jour3.monthValue}</div>
                        <div class="cal-day-header">Jeu ${jour4.dayOfMonth}/${jour4.monthValue}</div>
                        <div class="cal-day-header">Ven ${jour5.dayOfMonth}/${jour5.monthValue}</div>
                    </div>

                    <%-- Corps --%>
                    <div class="cal-grid">

                        <div class="cal-time-col">
                            <c:forEach var="h" begin="8" end="18">
                                <div class="cal-hour-label" style="top:${(h-8)*60}px">${h}h</div>
                                <div class="cal-grid-line"  style="top:${(h-8)*60}px"></div>
                            </c:forEach>
                        </div>

                        <%-- Macro : colonne de jour 1 --%>
                        <div class="cal-day-col">
                            <c:forEach var="h" begin="8" end="18"><div class="cal-grid-line" style="top:${(h-8)*60}px"></div></c:forEach>
                            <c:forEach var="seance" items="${day1}">
                                <div class="cal-seance ${seance.appelFait?'done':''}"
                                     data-id-seance="${seance.idSeance}"
                                     data-nom-seance="<c:out value='${not empty seance.cours ? seance.cours.nomCours : "—"}'/>"
                                     data-date-seance="${seance.heureDebut.dayOfMonth}/${seance.heureDebut.monthValue}/${seance.heureDebut.year} à ${seance.heureDebut.hour}h${seance.heureDebut.minute < 10 ? '0' : ''}${seance.heureDebut.minute}"
                                     style="top:${(seance.heureDebut.hour-8)*60+seance.heureDebut.minute}px;height:${seance.heureFin.hour*60+seance.heureFin.minute-seance.heureDebut.hour*60-seance.heureDebut.minute-2}px;">
                                    <div class="cal-seance-name">${not empty seance.cours ? seance.cours.nomCours : '—'}</div>
                                    <div class="cal-seance-time">${seance.heureDebut.hour}h–${seance.heureFin.hour}h</div>
                                    <c:if test="${seance.appelFait}"><div style="color:var(--color-success);font-size:0.7rem;"><i class="fas fa-check"></i> fait</div></c:if>
                                </div>
                            </c:forEach>
                        </div>

                        <%-- Colonne de jour 2 --%>
                        <div class="cal-day-col">
                            <c:forEach var="h" begin="8" end="18"><div class="cal-grid-line" style="top:${(h-8)*60}px"></div></c:forEach>
                            <c:forEach var="seance" items="${day2}">
                                <div class="cal-seance ${seance.appelFait?'done':''}"
                                     data-id-seance="${seance.idSeance}"
                                     data-nom-seance="<c:out value='${not empty seance.cours ? seance.cours.nomCours : "—"}'/>"
                                     data-date-seance="${seance.heureDebut.dayOfMonth}/${seance.heureDebut.monthValue}/${seance.heureDebut.year} à ${seance.heureDebut.hour}h${seance.heureDebut.minute < 10 ? '0' : ''}${seance.heureDebut.minute}"
                                     style="top:${(seance.heureDebut.hour-8)*60+seance.heureDebut.minute}px;height:${seance.heureFin.hour*60+seance.heureFin.minute-seance.heureDebut.hour*60-seance.heureDebut.minute-2}px;">
                                    <div class="cal-seance-name">${not empty seance.cours ? seance.cours.nomCours : '—'}</div>
                                    <div class="cal-seance-time">${seance.heureDebut.hour}h–${seance.heureFin.hour}h</div>
                                    <c:if test="${seance.appelFait}"><div style="color:var(--color-success);font-size:0.7rem;"><i class="fas fa-check"></i> fait</div></c:if>
                                </div>
                            </c:forEach>
                        </div>

                        <%-- Colonne de jour 3 --%>
                        <div class="cal-day-col">
                            <c:forEach var="h" begin="8" end="18"><div class="cal-grid-line" style="top:${(h-8)*60}px"></div></c:forEach>
                            <c:forEach var="seance" items="${day3}">
                                <div class="cal-seance ${seance.appelFait?'done':''}"
                                     data-id-seance="${seance.idSeance}"
                                     data-nom-seance="<c:out value='${not empty seance.cours ? seance.cours.nomCours : "—"}'/>"
                                     data-date-seance="${seance.heureDebut.dayOfMonth}/${seance.heureDebut.monthValue}/${seance.heureDebut.year} à ${seance.heureDebut.hour}h${seance.heureDebut.minute < 10 ? '0' : ''}${seance.heureDebut.minute}"
                                     style="top:${(seance.heureDebut.hour-8)*60+seance.heureDebut.minute}px;height:${seance.heureFin.hour*60+seance.heureFin.minute-seance.heureDebut.hour*60-seance.heureDebut.minute-2}px;">
                                    <div class="cal-seance-name">${not empty seance.cours ? seance.cours.nomCours : '—'}</div>
                                    <div class="cal-seance-time">${seance.heureDebut.hour}h–${seance.heureFin.hour}h</div>
                                    <c:if test="${seance.appelFait}"><div style="color:var(--color-success);font-size:0.7rem;"><i class="fas fa-check"></i> fait</div></c:if>
                                </div>
                            </c:forEach>
                        </div>

                        <%-- Colonne de jour 4 --%>
                        <div class="cal-day-col">
                            <c:forEach var="h" begin="8" end="18"><div class="cal-grid-line" style="top:${(h-8)*60}px"></div></c:forEach>
                            <c:forEach var="seance" items="${day4}">
                                <div class="cal-seance ${seance.appelFait?'done':''}"
                                     data-id-seance="${seance.idSeance}"
                                     data-nom-seance="<c:out value='${not empty seance.cours ? seance.cours.nomCours : "—"}'/>"
                                     data-date-seance="${seance.heureDebut.dayOfMonth}/${seance.heureDebut.monthValue}/${seance.heureDebut.year} à ${seance.heureDebut.hour}h${seance.heureDebut.minute < 10 ? '0' : ''}${seance.heureDebut.minute}"
                                     style="top:${(seance.heureDebut.hour-8)*60+seance.heureDebut.minute}px;height:${seance.heureFin.hour*60+seance.heureFin.minute-seance.heureDebut.hour*60-seance.heureDebut.minute-2}px;">
                                    <div class="cal-seance-name">${not empty seance.cours ? seance.cours.nomCours : '—'}</div>
                                    <div class="cal-seance-time">${seance.heureDebut.hour}h–${seance.heureFin.hour}h</div>
                                    <c:if test="${seance.appelFait}"><div style="color:var(--color-success);font-size:0.7rem;"><i class="fas fa-check"></i> fait</div></c:if>
                                </div>
                            </c:forEach>
                        </div>

                        <%-- Colonne de jour 5 --%>
                        <div class="cal-day-col">
                            <c:forEach var="h" begin="8" end="18"><div class="cal-grid-line" style="top:${(h-8)*60}px"></div></c:forEach>
                            <c:forEach var="seance" items="${day5}">
                                <div class="cal-seance ${seance.appelFait?'done':''}"
                                     data-id-seance="${seance.idSeance}"
                                     data-nom-seance="<c:out value='${not empty seance.cours ? seance.cours.nomCours : "—"}'/>"
                                     data-date-seance="${seance.heureDebut.dayOfMonth}/${seance.heureDebut.monthValue}/${seance.heureDebut.year} à ${seance.heureDebut.hour}h${seance.heureDebut.minute < 10 ? '0' : ''}${seance.heureDebut.minute}"
                                     style="top:${(seance.heureDebut.hour-8)*60+seance.heureDebut.minute}px;height:${seance.heureFin.hour*60+seance.heureFin.minute-seance.heureDebut.hour*60-seance.heureDebut.minute-2}px;">
                                    <div class="cal-seance-name">${not empty seance.cours ? seance.cours.nomCours : '—'}</div>
                                    <div class="cal-seance-time">${seance.heureDebut.hour}h–${seance.heureFin.hour}h</div>
                                    <c:if test="${seance.appelFait}"><div style="color:var(--color-success);font-size:0.7rem;"><i class="fas fa-check"></i> fait</div></c:if>
                                </div>
                            </c:forEach>
                        </div>

                    </div><%-- end cal-grid --%>
                </div>
            </div>

            <div class="cal-legend mt-3">
                <span><span class="cal-legend-dot" style="background:var(--cal-seance-bg);border:1px solid var(--cal-seance-border);"></span> Appel à faire / Cours à venir</span>
                <span><span class="cal-legend-dot" style="background:var(--cal-done-bg);border:1px solid var(--cal-done-border);"></span> Appel effectué</span>
            </div>
        </div><%-- end .card-section calendrier --%>

        <%-- ══ Panneau latéral ════════════════════════════════════════════ --%>
        <div class="cal-side-panel" id="side-panel">
            <div class="cal-side-panel-header">
                <span class="cal-side-panel-title" id="panel-title">
                    <i class="fas fa-clipboard-list"></i> Détail de la séance
                </span>
                <button class="btn btn-link btn-sm" id="close-panel"
                        style="color:var(--color-muted);padding:0;">
                    <i class="fas fa-times fa-lg"></i>
                </button>
            </div>
            <div class="cal-side-panel-body" id="side-panel-body">
                <p class="empty-state">Cliquez sur une séance pour afficher les détails.</p>
            </div>
        </div>

    </div><%-- end .cal-layout --%>
</div><%-- end .page-wrapper-cal --%>

<jsp:include page="/WEB-INF/jsp/partials/scripts.jsp"/>
<script>
var CTX = '${pageContext.request.contextPath}';
var USER_ROLE = '${sessionScope.user.role.name}'; // Récupération du rôle

/* ── Ligne rouge heure courante ───────────────────────────────── */
(function() {
    var container = document.getElementById('cal-container');
    if (!container) return;
    function localDate(s) { var p=s.split('-'); return new Date(+p[0],+p[1]-1,+p[2]); }
    var ws = localDate(container.dataset.weekStart);
    var we = localDate(container.dataset.weekEnd);
    we.setHours(23,59,59,999);
    var now = new Date();
    if (now < ws || now > we) return;
    var h = now.getHours(), m = now.getMinutes();
    if (h < 8 || h >= 18) return;
    var top = (h - 8) * 60 + m;
    var jd  = now.getDay();
    if (jd < 1 || jd > 5) return;
    var cols = document.querySelectorAll('.cal-day-col');
    if (jd - 1 >= cols.length) return;
    var line = document.createElement('div');
    line.className = 'cal-time-now';
    line.style.top  = top + 'px';
    cols[jd - 1].appendChild(line);
})();

/* ── Panneau latéral de détail ───────────────────────────────── */
document.querySelectorAll('.cal-seance').forEach(function(el) {
    el.addEventListener('click', function(e) {
        e.stopPropagation();
        var id   = this.dataset.idSeance;
        var name = this.dataset.nomSeance || (this.querySelector('.cal-seance-name') ? this.querySelector('.cal-seance-name').textContent.trim() : 'Séance');
        var date = this.dataset.dateSeance || '';
        openPanel(id, name, date);
    });
});

document.getElementById('close-panel').addEventListener('click', function() {
    document.getElementById('side-panel').classList.remove('open');
});

function openPanel(idSeance, nomSeance, dateSeance) {
    var panel = document.getElementById('side-panel');
    var body  = document.getElementById('side-panel-body');
    var title = document.getElementById('panel-title');

    // Comportement ÉTUDIANT (Déclaration d'absence)
    if (USER_ROLE === 'ELEVEFI' || USER_ROLE === 'ELEVEFA') {
        title.innerHTML = '<i class="fas fa-calendar-plus"></i> Déclarer une absence';
        panel.classList.add('open');
        
        var htmlForm = '<div style="padding:16px;">' +
            '<p class="text-muted text-sm mb-3">Sélectionnez le motif pour déclarer votre absence à ce cours. Votre demande sera envoyée à la scolarité et l\'enseignant sera notifié.</p>' +
            '<div class="alert alert-info" style="font-size:0.95rem; padding:10px 14px; margin-bottom:20px; background-color:#e8f4fd; border-left:4px solid #0056b3; border-radius:4px;">' +
                '<strong style="color:#0056b3;">' + nomSeance + '</strong><br/>' +
                '<i class="far fa-clock" style="color:#0056b3; margin-top:6px;"></i> ' + dateSeance +
            '</div>' +
            '<form method="post" action="' + CTX + '/justificatif" enctype="multipart/form-data">' +
                '<input type="hidden" name="action" value="demande_seance"/>' +
                '<input type="hidden" name="idSeance" value="' + idSeance + '"/>' +
                '<div class="form-group">' +
                    '<label class="form-label">Motif de l\'absence <span class="text-danger">*</span></label>' +
                    '<input type="text" name="motif" class="form-control" placeholder="Ex : Maladie, Transport, Convocation..." required/>' +
                '</div>' +
                '<div class="form-group">' +
                    '<label class="form-label">Justificatif PDF <small class="text-muted">(Optionnel)</small></label>' +
                    '<input type="file" name="fichierPdf" class="form-control" accept=".pdf"/>' +
                '</div>' +
                '<button type="submit" class="btn btn-primary btn-block mt-4"><i class="fas fa-paper-plane"></i> Envoyer la demande</button>' +
            '</form>' +
        '</div>';
        
        body.innerHTML = htmlForm;
        return;
    }

    // Comportement STAFF & ENSEIGNANT (Faire l'appel)
    title.innerHTML = '<i class="fas fa-clipboard-list"></i> ' +
        nomSeance.replace(/</g,'&lt;').replace(/>/g,'&gt;');
    panel.classList.add('open');
    body.innerHTML  = '<div style="text-align:center;padding:40px 16px;color:#aaa;">' +
        '<i class="fas fa-spinner fa-spin fa-2x"></i>' +
        '<p style="margin-top:12px;">Chargement…</p></div>';

    /* Récupère la page /appel et extrait .page-wrapper (réutilisation totale) */
    fetch(CTX + '/appel?idSeance=' + encodeURIComponent(idSeance), { credentials: 'same-origin' })
        .then(function(r) {
            if (!r.ok) throw new Error('HTTP ' + r.status);
            /* Détecte un redirect vers /home ou /connection (rôle non autorisé) */
            var finalPath = new URL(r.url).pathname;
            if (finalPath === CTX + '/home' || finalPath === '/home' ||
                finalPath === CTX + '/connection' || finalPath === '/connection') {
                body.innerHTML =
                    '<div style="text-align:center;padding:32px 16px;color:var(--color-muted);">' +
                    '<i class="fas fa-eye-slash fa-2x"></i>' +
                    '<p style="margin-top:12px;">Vous n\'avez pas accès à la fiche d\'appel.</p>' +
                    '<a href="' + CTX + '/appel?idSeance=' + idSeance + '" class="btn btn-outline-primary btn-sm mt-8">' +
                    '<i class="fas fa-external-link-alt"></i> Ouvrir en plein écran</a>' +
                    '</div>';
                return Promise.resolve(null);
            }
            return r.text();
        })
        .then(function(html) {
            if (!html) return;
            var doc     = new DOMParser().parseFromString(html, 'text/html');
            var wrapper = doc.querySelector('.page-wrapper');
            body.innerHTML = wrapper
                ? wrapper.innerHTML
                : '<p class="text-danger">Contenu non disponible.</p>';
        })
        .catch(function(err) {
            body.innerHTML = '<p class="text-danger"><i class="fas fa-exclamation-triangle"></i> ' +
                'Erreur : ' + err.message + '</p>';
        });
}
</script>
</body>
</html>