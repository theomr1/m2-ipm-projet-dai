<%@ page contentType="text/html;charset=UTF-8" language="java" %>
    <%@ page import="miage.metier.User" %>
        <%@ page import="java.text.SimpleDateFormat" %>
            <!DOCTYPE html>
            <html lang="fr">

            <head>
                <meta charset="UTF-8" />
                <meta name="viewport" content="width=device-width, initial-scale=1.0" />
                <title>Mon Profil</title>
            </head>

            <body>
                <div class="container">
                    <div class="header">
                        <h1>Mon Profil</h1>
                    </div>

                    <% User user=(User) request.getAttribute("user"); if (user !=null) { %>

                        <% if (user.getPhoto() !=null && user.getPhoto().length> 0) { %>
                            <div class="photo-container">
                                <img src="${pageContext.request.contextPath}/userPhoto" alt="Photo profil">
                            </div>
                            <% } else { %>
                                <div class="photo-container">
                                    <div class="no-photo">
                                        Pas de photo
                                    </div>
                                </div>
                                <% } %>

                                    <div class="profile-section">
                                        <div class="profile-label">Prénom :</div>
                                        <div class="profile-value">
                                            <%= user.getPrenom() %>
                                        </div>
                                    </div>

                                    <div class="profile-section">
                                        <div class="profile-label">Nom :</div>
                                        <div class="profile-value">
                                            <%= user.getNom() %>
                                        </div>
                                    </div>

                                    <div class="profile-section">
                                        <div class="profile-label">Email :</div>
                                        <div class="profile-value">
                                            <%= user.getMail() %>
                                        </div>
                                    </div>

                                    <div class="profile-section">
                                        <div class="profile-label">Date de naissance :</div>
                                        <div class="profile-value">
                                            <% java.sql.Date dateNaissance=user.getDateNaissance(); if (dateNaissance
                                                !=null) { SimpleDateFormat sdf=new SimpleDateFormat("dd/MM/yyyy");
                                                out.print(sdf.format(new java.util.Date(dateNaissance.getTime()))); } %>
                                        </div>
                                    </div>

                                    <% if (user.getRole() !=null) { %>
                                        <div class="profile-section">
                                            <div class="profile-label">Rôle :</div>
                                            <div class="profile-value">
                                                <%= user.getRole() %>
                                            </div>
                                        </div>
                                        <% } %>

                                            <div class="buttons">
                                                <a href="${pageContext.request.contextPath}/home"
                                                    class="btn btn-secondary">Retour à l'accueil</a>
                                            </div>

                                            <% } else { %>
                                                <p style="text-align: center; color: red;">Erreur : utilisateur non
                                                    trouvé. Veuillez <a
                                                        href="${pageContext.request.contextPath}/connection">vous
                                                        reconnecter</a>.</p>
                                                <% } %>
                </div>
            </body>

            </html>