<%@ page contentType="text/html;charset=UTF-8" language="java"%>
    <%@ page import="miage.metier.User" %>
        <!DOCTYPE html>
        <html lang="fr">
        <head>
            <meta charset="UTF-8" />
            <meta name="Author" content="Sloane Métayer" />
            <title>Accueil</title>
        </head>
        <body>
            <div class="container">
                <h1>Projet Miage 1</h1>
                <ul>
                    <% if (session.getAttribute("user")==null) { %>
                        <!-- Bloc exécuté si l'utilisateur n'est pas connecté -->
                        <li><a href="${pageContext.request.contextPath}/registration">S'inscrire</a></li>
                        <li><a href="${pageContext.request.contextPath}/connection">Se connecter</a></li>
                        <% } else { %>
                            <li><a href="${pageContext.request.contextPath}/profil">Profil</a></li>
                            <li><a href="${pageContext.request.contextPath}/deconnection">Se deconnecter</a></li>
                            <% } %>
                </ul>
            </div>
        </body>

        </html>