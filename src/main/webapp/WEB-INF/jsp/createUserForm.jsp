<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="fr">
<head>
    <meta charset="UTF-8" />
    <meta name="Author" content="Sloane Métayer" />
    <title>Formulaire</title>
    <link rel="stylesheet" type="text/css" href="" />
</head>
<body>
    <div class="container">
        <h1>Inscription</h1>
        <form action="${pageContext.request.contextPath}/registration" method="post" enctype="multipart/form-data">
            <div style="color: red; display: ${not empty sessionScope.error_msg ? 'block' : 'none'};">
                ${sessionScope.error_msg}
            </div>

            <label for="prenom">Prénom:</label><input name="prenom" required />
            <label for="nom">Nom:</label><input name="nom" required />
            <label for="email">Mail:</label><input name="email" type="email" required />
            <label for="birthdate">Date de Naissance:</label><input name="birthdate" type="date" required />
            <label for="pwd">Mot de Passe:</label><input name="pwd" type="password" required minlength="8"/>
            <label for="picture">Photo:</label><input name="picture" type="file" accept="image/png, image/jpeg" />
            <input type="submit" value="S'inscrire" />
        </form>
        <a href="${pageContext.request.contextPath}/home">Retour menu principal</a>
    </div>
</body>
</html>