<%@ page pageEncoding="UTF-8" %>
<%-- Scripts Bootstrap — inclure avant </body> --%>
<script src="https://code.jquery.com/jquery-3.6.4.slim.min.js"></script>
<script src="https://cdnjs.cloudflare.com/ajax/libs/popper.js/1.16.1/umd/popper.min.js"></script>
<script src="https://maxcdn.bootstrapcdn.com/bootstrap/4.6.2/js/bootstrap.min.js"></script>
<script>
/* ============================================================
   COMPOSANT MULTI-SELECT / SINGLE-SELECT CUSTOM
   Usage HTML :
     <div class="ms-wrapper" id="ms-xxx" data-single="true|false">
       <div class="ms-control" onclick="msToggle('ms-xxx')">
         <div class="ms-tags" id="ms-xxx-tags">
           <span class="ms-placeholder" id="ms-xxx-placeholder">Texte par défaut</span>
         </div>
         <span class="ms-chevron">&#9660;</span>
       </div>
       <div class="ms-dropdown">
         <div class="ms-search-wrap">
           <input class="ms-search" placeholder="Rechercher…"
                  oninput="msFilter('ms-xxx', this.value)" onclick="event.stopPropagation()"/>
         </div>
         <ul class="ms-list" id="ms-xxx-list">
           <li data-value="1" data-label="Nom Prénom" data-search="nom prénom"
               onclick="msToggleItem('ms-xxx', this)">Nom Prénom</li>
         </ul>
       </div>
     </div>
     <div id="ms-xxx-inputs"></div>   ← hidden inputs injectés ici
   ============================================================ */
(function() {
    function msToggle(id) {
        var w = document.getElementById(id);
        var isOpen = w.classList.contains('open');
        document.querySelectorAll('.ms-wrapper.open').forEach(function(el) { el.classList.remove('open'); });
        if (!isOpen) {
            w.classList.add('open');
            var ctrl = w.querySelector('.ms-control');
            var rect = ctrl.getBoundingClientRect();
            var dd = w.querySelector('.ms-dropdown');
            dd.style.top   = (rect.bottom + 2) + 'px';
            dd.style.left  = rect.left + 'px';
            dd.style.width = rect.width + 'px';
            w.querySelector('.ms-search').focus();
        }
    }

    function msFilter(id, query) {
        var q = query.toLowerCase();
        document.querySelectorAll('#' + id + '-list li').forEach(function(li) {
            li.classList.toggle('ms-hidden', !li.dataset.search.toLowerCase().includes(q));
        });
    }

    function msToggleItem(id, li) {
        var w = document.getElementById(id);
        var single = w.dataset.single === 'true';
        var value = li.dataset.value;
        var inputsDiv = document.getElementById(id + '-inputs');
        var existing = inputsDiv.querySelector('input[data-ms-val="' + value + '"]');

        if (existing) {
            existing.remove();
            li.classList.remove('ms-selected');
        } else {
            if (single) {
                inputsDiv.querySelectorAll('input').forEach(function(inp) { inp.remove(); });
                w.querySelectorAll('.ms-list li').forEach(function(el) { el.classList.remove('ms-selected'); });
                w.classList.remove('open');
            }
            var inp = document.createElement('input');
            inp.type = 'hidden';
            inp.name = w.dataset.name || 'idEtudiant';
            inp.value = value;
            inp.setAttribute('data-ms-val', value);
            inputsDiv.appendChild(inp);
            li.classList.add('ms-selected');
        }
        msRefreshTags(id);
    }

    function msRemoveItem(id, value, e) {
        if (e) e.stopPropagation();
        var inputsDiv = document.getElementById(id + '-inputs');
        var inp = inputsDiv.querySelector('input[data-ms-val="' + value + '"]');
        if (inp) inp.remove();
        var li = document.querySelector('#' + id + '-list li[data-value="' + value + '"]');
        if (li) li.classList.remove('ms-selected');
        msRefreshTags(id);
    }

    function msRefreshTags(id) {
        var w = document.getElementById(id);
        var tagsDiv = document.getElementById(id + '-tags');
        var inputs = document.querySelectorAll('#' + id + '-inputs input');
        tagsDiv.innerHTML = '';

        if (inputs.length === 0) {
            var ph = document.getElementById(id + '-placeholder');
            if (!ph) { ph = document.createElement('span'); ph.className = 'ms-placeholder'; ph.id = id + '-placeholder'; ph.textContent = w.dataset.placeholder || 'Sélectionner…'; }
            tagsDiv.appendChild(ph);
            return;
        }

        inputs.forEach(function(inp) {
            var li = document.querySelector('#' + id + '-list li[data-value="' + inp.getAttribute('data-ms-val') + '"]');
            var label = li ? li.dataset.label : inp.value;
            var tag = document.createElement('span');
            tag.className = 'ms-tag';
            tag.innerHTML = label + ' <button type="button" class="ms-tag-remove" onclick="msRemoveItem(\'' + id + '\',\'' + inp.getAttribute('data-ms-val') + '\',event)">&#10005;</button>';
            tagsDiv.appendChild(tag);
        });
    }

    document.addEventListener('click', function(e) {
        if (!e.target.closest('.ms-wrapper')) {
            document.querySelectorAll('.ms-wrapper.open').forEach(function(el) { el.classList.remove('open'); });
        }
    });

    window.msToggle      = msToggle;
    window.msFilter      = msFilter;
    window.msToggleItem  = msToggleItem;
    window.msRemoveItem  = msRemoveItem;
    window.msRefreshTags = msRefreshTags;
})();
</script>
