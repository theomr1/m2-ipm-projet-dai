<%@ page pageEncoding="UTF-8" contentType="text/html; charset=UTF-8" language="java" %>
    <%@ page import="miage.metier.User" %>
        <%@ page import="java.text.SimpleDateFormat" %>
            <!DOCTYPE html>
            <html lang="fr">

            <head>
                <meta charset="UTF-8" />
                <meta name="viewport" content="width=device-width, initial-scale=1.0" />
                <title>Mon Profil</title>
                <style>
                    #passwordSection {
                        display: none;
                    }

                    #editButtons {
                        display: none;
                    }
                </style>
            </head>

            <body>
                <div class="container">
                    <div class="header">
                        <h1>Mon Profil</h1>
                    </div>

                    <% User user=(User) request.getAttribute("user"); if (user !=null) { %>

                        <% String errorMsg=(String) request.getAttribute("error_msg"); %>
                            <% if (errorMsg !=null && !errorMsg.isEmpty()) { %>
                                <p class="error-message">
                                    <%= errorMsg %>
                                </p>
                                <% } %>

                                    <% String passwordError=(String) request.getAttribute("passwordError"); %>
                                        <% if (passwordError !=null && !passwordError.isEmpty()) { %>
                                            <p class="error-message">
                                                <%= passwordError %>
                                            </p>
                                            <% } %>

                                                <% if (user.getPhoto() !=null && user.getPhoto().length> 0) { %>
                                                    <div class="photo-container">
                                                        <img src="${pageContext.request.contextPath}/userPhoto"
                                                            alt="Photo profil">
                                                    </div>
                                                    <% } else { %>
                                                        <div class="photo-container">
                                                            <div class="no-photo">
                                                                Pas de photo
                                                            </div>
                                                        </div>
                                                        <% } %>

                                                            <form method="POST"
                                                                action="${pageContext.request.contextPath}/profil"
                                                                enctype="multipart/form-data">
                                                                <input type="hidden" name="action" value="update">

                                                                <div class="form-group">
                                                                    <label for="prenom">Prénom :</label>
                                                                    <input type="text" id="prenom" name="prenom"
                                                                        value="<%= user.getPrenom() %>" disabled
                                                                        required>
                                                                </div>

                                                                <div class="form-group">
                                                                    <label for="nom">Nom :</label>
                                                                    <input type="text" id="nom" name="nom"
                                                                        value="<%= user.getNom() %>" disabled required>
                                                                </div>

                                                                <div class="form-group">
                                                                    <label for="mail">Email :</label>
                                                                    <input type="email" id="mail" name="mail"
                                                                        value="<%= user.getMail() %>" disabled required>
                                                                </div>

                                                                <div class="form-group">
                                                                    <label for="dateNaissance">Date de naissance
                                                                        :</label>
                                                                    <input type="date" id="dateNaissance"
                                                                        name="dateNaissance" disabled <% if
                                                                        (user.getDateNaissance() !=null) {
                                                                        SimpleDateFormat sdfEdit=new
                                                                        SimpleDateFormat("yyyy-MM-dd");
                                                                        out.print("value=\"" + sdfEdit.format(new
                                                                        java.util.Date(user.getDateNaissance().getTime()))
                                                                        + "\"");
                                                } %>>
                                        </div>

                                        <div class=" form-group">
                                                                    <label for="photo">Photo de profil :</label>
                                                                    <input type="file" id="photo" name="photo"
                                                                        accept="image/png, image/jpeg" disabled>
                                                                </div>

                                                                <div class=" form-group">
                                                                    <button type="button" id="changePasswordBtn"
                                                                        onclick="togglePasswordSection()">Changer mot de
                                                                        passe</button>
                                                                </div>

                                                                <div id="passwordSection">
                                                                    <div class="form-group">
                                                                        <label for="newPassword">Nouveau mot de passe
                                                                            :</label>
                                                                        <input type="password" id="newPassword"
                                                                            name="newPassword" disabled minlength="8">
                                                                    </div>

                                                                    <div class="form-group">
                                                                        <label for="confirmPassword">Confirmation
                                                                            nouveau mot de
                                                                            passe :</label>
                                                                        <input type="password" id="confirmPassword"
                                                                            name="confirmPassword" disabled>
                                                                    </div>
                                                                </div>

                                                                <div class="button-group">
                                                                    <button type="button" id="modifyBtn"
                                                                        onclick="editProfile()"
                                                                        class="btn btn-primary">Modifier</button>
                                                                    <a href="${pageContext.request.contextPath}/home"
                                                                        class="btn btn-secondary">Retour à l'accueil</a>
                                                                    <div id="editButtons" class="edit-buttons">
                                                                        <button type="submit"
                                                                            class="btn btn-primary">Sauvegarder</button>
                                                                        <button type="button" onclick="cancelEdit()"
                                                                            class="btn btn-secondary">Annuler</button>
                                                                    </div>
                                                                </div>
                                                            </form>

                                                            <% } else { %>
                                                                <p style="text-align: center; color: red;">Erreur :
                                                                    utilisateur non
                                                                    trouvé. Veuillez <a
                                                                        href="${pageContext.request.contextPath}/connection">vous
                                                                        reconnecter</a>.</p>
                                                                <% } %>
                </div>

                <script>
                    document.addEventListener('DOMContentLoaded', function () {
                        // Ensure elements exist before using them
                        const prenomEl = document.getElementById('prenom');
                        const nomEl = document.getElementById('nom');
                        const mailEl = document.getElementById('mail');
                        const dateEl = document.getElementById('dateNaissance');
                        const photoEl = document.getElementById('photo');
                        const modifyBtn = document.getElementById('modifyBtn');
                        const changePasswordBtn = document.getElementById('changePasswordBtn');
                        const passwordSection = document.getElementById('passwordSection');
                        const newPasswordEl = document.getElementById('newPassword');
                        const confirmPasswordEl = document.getElementById('confirmPassword');
                        const editButtons = document.getElementById('editButtons');

                        // Save initial values
                        window.initialValues = {
                            prenom: prenomEl ? prenomEl.value : '',
                            nom: nomEl ? nomEl.value : '',
                            mail: mailEl ? mailEl.value : '',
                            dateNaissance: dateEl ? dateEl.value : ''
                        };

                        // Hide password section and edit buttons initially (defensive)
                        if (passwordSection) passwordSection.style.display = 'none';
                        if (editButtons) editButtons.style.display = 'none';
                        if (modifyBtn) modifyBtn.style.display = 'inline-block';
                        if (changePasswordBtn) changePasswordBtn.style.display = 'none';

                        // Expose helpers
                        window.editProfile = function () {
                            if (prenomEl) prenomEl.disabled = false;
                            if (nomEl) nomEl.disabled = false;
                            if (mailEl) mailEl.disabled = false;
                            if (dateEl) dateEl.disabled = false;
                            if (photoEl) photoEl.disabled = false;

                            if (modifyBtn) modifyBtn.style.display = 'none';
                            if (changePasswordBtn) changePasswordBtn.style.display = 'inline-block';
                            if (editButtons) editButtons.style.display = 'block';
                        };

                        window.togglePasswordSection = function () {
                            if (!passwordSection) {
                                return;
                            }

                            const isVisible = passwordSection.style.display === 'block';
                            passwordSection.style.display = isVisible ? 'none' : 'block';

                            if (newPasswordEl) {
                                newPasswordEl.disabled = isVisible;
                                if (!isVisible) {
                                    newPasswordEl.focus();
                                }
                            }

                            if (confirmPasswordEl) {
                                confirmPasswordEl.disabled = isVisible;
                            }

                            if (isVisible) {
                                if (newPasswordEl) newPasswordEl.value = '';
                                if (confirmPasswordEl) confirmPasswordEl.value = '';
                            }
                        };

                        window.cancelEdit = function () {
                            if (prenomEl) prenomEl.value = window.initialValues.prenom;
                            if (nomEl) nomEl.value = window.initialValues.nom;
                            if (mailEl) mailEl.value = window.initialValues.mail;
                            if (dateEl) dateEl.value = window.initialValues.dateNaissance;
                            if (photoEl) photoEl.value = '';
                            if (newPasswordEl) newPasswordEl.value = '';
                            if (confirmPasswordEl) confirmPasswordEl.value = '';

                            if (prenomEl) prenomEl.disabled = true;
                            if (nomEl) nomEl.disabled = true;
                            if (mailEl) mailEl.disabled = true;
                            if (dateEl) dateEl.disabled = true;
                            if (photoEl) photoEl.disabled = true;
                            if (newPasswordEl) newPasswordEl.disabled = true;
                            if (confirmPasswordEl) confirmPasswordEl.disabled = true;

                            if (modifyBtn) modifyBtn.style.display = 'inline-block';
                            if (changePasswordBtn) changePasswordBtn.style.display = 'none';
                            if (passwordSection) passwordSection.style.display = 'none';
                            if (editButtons) editButtons.style.display = 'none';
                        };
                    });
                </script>
            </body>

            </html>