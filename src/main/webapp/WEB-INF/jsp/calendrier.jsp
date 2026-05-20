<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html lang="fr">
<head>
    <meta charset="UTF-8">
    <title>Calendrier</title>
    <style>
        body  { font-family: Arial, sans-serif; padding: 24px; }
        nav   { margin-bottom: 16px; }

        /* ── navigation ── */
        .cal-nav { margin-bottom: 12px; font-size: 0.95em; }
        .cal-nav a { text-decoration: none; color: #0066cc; }

        /* ── wrapper ── */
        .cal-wrap { display: flex; border: 1px solid #ccc; width: fit-content; }

        /* ── time column ── */
        .cal-time-col {
            width: 46px;
            border-right: 1px solid #ccc;
            position: relative;
            height: 600px;   /* 10 h × 60 px */
            flex-shrink: 0;
        }
        .cal-hour-label {
            position: absolute;
            right: 5px;
            font-size: 0.72em;
            color: #888;
            transform: translateY(-50%);
            user-select: none;
        }

        /* ── day column ── */
        .cal-day-wrap { display: flex; flex-direction: column; }
        .cal-day-header {
            text-align: center;
            font-weight: bold;
            font-size: 0.82em;
            padding: 4px 0;
            border-bottom: 1px solid #ccc;
            border-left: 1px solid #ccc;
            min-width: 130px;
        }
        .cal-day-col {
            position: relative;
            height: 600px;
            width: 130px;
            border-left: 1px solid #ccc;
        }
        .cal-grid-line {
            position: absolute;
            left: 0; right: 0;
            border-top: 1px solid #eee;
        }
        .cal-grid-line.half {
            border-top: 1px dashed #f0f0f0;
        }

        /* ── seance block ── */
        .cal-seance {
            position: absolute;
            left: 2px; right: 2px;
            background: #ddeeff;
            border: 1px solid #7aaed4;
            border-radius: 3px;
            padding: 3px 5px;
            font-size: 0.75em;
            overflow: hidden;
            box-sizing: border-box;
            cursor: default;
        }
        .cal-seance.done {
            background: #d4edda;
            border-color: #74b98a;
        }
        .cal-seance-name { font-weight: bold; line-height: 1.3; }
        .cal-seance-time { color: #555; }
        .cal-seance-check { color: #155724; font-size: 0.9em; }
    </style>
</head>
<body>
    <nav>
        <a href="${pageContext.request.contextPath}/home">← Accueil</a>
    </nav>

    <h2>Calendrier des séances</h2>

    <div class="cal-nav">
        <a href="?semaine=${semainePrev}">← Semaine précédente</a>
        &nbsp;&nbsp;
        <strong>
            Semaine du ${lundi.dayOfMonth}/${lundi.monthValue}
            au ${vendredi.dayOfMonth}/${vendredi.monthValue}/${vendredi.year}
        </strong>
        &nbsp;&nbsp;
        <a href="?semaine=${semaineNext}">Semaine suivante →</a>
    </div>

    <%-- Outer wrapper: header row then body row side by side --%>
    <div style="display:flex; flex-direction:column; width:fit-content;">

        <%-- Header row (time-col spacer + 5 day labels) --%>
        <div style="display:flex;">
            <div style="width:46px; border:1px solid #ccc; border-right:none; border-bottom:none; flex-shrink:0;"></div>
            <div class="cal-day-header">Lun ${jour1.dayOfMonth}/${jour1.monthValue}</div>
            <div class="cal-day-header">Mar ${jour2.dayOfMonth}/${jour2.monthValue}</div>
            <div class="cal-day-header">Mer ${jour3.dayOfMonth}/${jour3.monthValue}</div>
            <div class="cal-day-header">Jeu ${jour4.dayOfMonth}/${jour4.monthValue}</div>
            <div class="cal-day-header">Ven ${jour5.dayOfMonth}/${jour5.monthValue}</div>
        </div>

        <%-- Body row (time labels + 5 day columns) --%>
        <div class="cal-wrap">

            <%-- Time labels ─────────────────────────────────────────────── --%>
            <div class="cal-time-col">
                <c:forEach var="h" begin="8" end="18">
                    <div class="cal-hour-label" style="top:${(h-8)*60}px">${h}h</div>
                    <div class="cal-grid-line"  style="top:${(h-8)*60}px"></div>
                </c:forEach>
            </div>

            <%-- Monday ──────────────────────────────────────────────────── --%>
            <div class="cal-day-col">
                <c:forEach var="h" begin="8" end="18">
                    <div class="cal-grid-line" style="top:${(h-8)*60}px"></div>
                </c:forEach>
                <c:forEach var="seance" items="${day1}">
                    <div class="cal-seance ${seance.appelFait ? 'done' : ''}"
                         style="top:${(seance.heureDebut.hour-8)*60 + seance.heureDebut.minute}px;
                                height:${seance.heureFin.hour*60 + seance.heureFin.minute - seance.heureDebut.hour*60 - seance.heureDebut.minute - 2}px;">
                        <div class="cal-seance-name">${seance.getCours() == null ? "" : seance.getCours().getNomCours()}</div>
                        <div class="cal-seance-time">${seance.heureDebut.hour}h – ${seance.heureFin.hour}h</div>
                        <c:if test="${seance.appelFait}"><div class="cal-seance-check">✓ appel fait</div></c:if>
                    </div>
                </c:forEach>
            </div>

            <%-- Tuesday ─────────────────────────────────────────────────── --%>
            <div class="cal-day-col">
                <c:forEach var="h" begin="8" end="18">
                    <div class="cal-grid-line" style="top:${(h-8)*60}px"></div>
                </c:forEach>
                <c:forEach var="seance" items="${day2}">
                    <div class="cal-seance ${seance.appelFait ? 'done' : ''}"
                         style="top:${(seance.heureDebut.hour-8)*60 + seance.heureDebut.minute}px;
                                height:${seance.heureFin.hour*60 + seance.heureFin.minute - seance.heureDebut.hour*60 - seance.heureDebut.minute - 2}px;">
                        <div class="cal-seance-name">${seance.getCours() == null ? "" : seance.getCours().getNomCours()}</div>
                        <div class="cal-seance-time">${seance.heureDebut.hour}h – ${seance.heureFin.hour}h</div>
                        <c:if test="${seance.appelFait}"><div class="cal-seance-check">✓ appel fait</div></c:if>
                    </div>
                </c:forEach>
            </div>

            <%-- Wednesday ───────────────────────────────────────────────── --%>
            <div class="cal-day-col">
                <c:forEach var="h" begin="8" end="18">
                    <div class="cal-grid-line" style="top:${(h-8)*60}px"></div>
                </c:forEach>
                <c:forEach var="seance" items="${day3}">
                    <div class="cal-seance ${seance.appelFait ? 'done' : ''}"
                         style="top:${(seance.heureDebut.hour-8)*60 + seance.heureDebut.minute}px;
                                height:${seance.heureFin.hour*60 + seance.heureFin.minute - seance.heureDebut.hour*60 - seance.heureDebut.minute - 2}px;">
                        <div class="cal-seance-name">${seance.getCours() == null ? "" : seance.getCours().getNomCours()}</div>
                        <div class="cal-seance-time">${seance.heureDebut.hour}h – ${seance.heureFin.hour}h</div>
                        <c:if test="${seance.appelFait}"><div class="cal-seance-check">✓ appel fait</div></c:if>
                    </div>
                </c:forEach>
            </div>

            <%-- Thursday ────────────────────────────────────────────────── --%>
            <div class="cal-day-col">
                <c:forEach var="h" begin="8" end="18">
                    <div class="cal-grid-line" style="top:${(h-8)*60}px"></div>
                </c:forEach>
                <c:forEach var="seance" items="${day4}">
                    <div class="cal-seance ${seance.appelFait ? 'done' : ''}"
                         style="top:${(seance.heureDebut.hour-8)*60 + seance.heureDebut.minute}px;
                                height:${seance.heureFin.hour*60 + seance.heureFin.minute - seance.heureDebut.hour*60 - seance.heureDebut.minute - 2}px;">
                        <div class="cal-seance-name">${seance.getCours() == null ? "" : seance.getCours().getNomCours()}</div>
                        <div class="cal-seance-time">${seance.heureDebut.hour}h – ${seance.heureFin.hour}h</div>
                        <c:if test="${seance.appelFait}"><div class="cal-seance-check">✓ appel fait</div></c:if>
                    </div>
                </c:forEach>
            </div>

            <%-- Friday ──────────────────────────────────────────────────── --%>
            <div class="cal-day-col">
                <c:forEach var="h" begin="8" end="18">
                    <div class="cal-grid-line" style="top:${(h-8)*60}px"></div>
                </c:forEach>
                <c:forEach var="seance" items="${day5}">
                    <div class="cal-seance ${seance.appelFait ? 'done' : ''}"
                         style="top:${(seance.heureDebut.hour-8)*60 + seance.heureDebut.minute}px;
                                height:${seance.heureFin.hour*60 + seance.heureFin.minute - seance.heureDebut.hour*60 - seance.heureDebut.minute - 2}px;">
                        <div class="cal-seance-name">${seance.getCours() == null ? "" : seance.getCours().getNomCours()}</div>
                        <div class="cal-seance-time">${seance.heureDebut.hour}h – ${seance.heureFin.hour}h</div>
                        <c:if test="${seance.appelFait}"><div class="cal-seance-check">✓ appel fait</div></c:if>
                    </div>
                </c:forEach>
            </div>

        </div><%-- end .cal-wrap --%>
    </div>

    <p style="margin-top:10px; font-size:0.82em; color:#888;">
        <span style="display:inline-block;width:14px;height:14px;background:#ddeeff;border:1px solid #7aaed4;vertical-align:middle;"></span> Appel à faire &nbsp;
        <span style="display:inline-block;width:14px;height:14px;background:#d4edda;border:1px solid #74b98a;vertical-align:middle;"></span> Appel effectué
    </p>
</body>
</html>
