<%@ page contentType="text/html;charset=UTF-8" language="java"%>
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
            <li><a href="${pageContext.request.contextPath}/create-message">Saisir
                    un message</a></li>
			<li><a href="${pageContext.request.contextPath}/registration">S'inscrire</a></li>
        </ul>
    </div>
</body>
</html>