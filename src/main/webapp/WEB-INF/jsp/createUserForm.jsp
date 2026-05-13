<%@ page contentType="text/html;charset=UTF-8" language="java"%>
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
		<form action="${pageContext.request.contextPath}/user"
			method="post">
			
			<label for="prenom">Prénom:</label><input name="prenom" />
			<label for="nom">Nom:</label><input name="nom"/>
			<label for="mail">Mail:</label><input name="mail" type="email" />
			<label for="pwd">Mot de Passe:</label><input name="pwd" type="password" />
			<label for="picture">Photo:</label><input name="picture" type="file" accept="image/png, image/jpeg" />
			<input type="submit" value="S'inscrire" />
		</form>
		<a href="${pageContext.request.contextPath}/home">Retour menu
			principal</a>
	</div>
</body>
</html>
