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
		<h1>Connexion</h1>
		<form action="${pageContext.request.contextPath}/connection"
			method="post">
			
			<div style="color : red; display: ${not empty sessionScope.error_msg ? 'block' : 'none'};">
				${sessionScope.error_msg}
			</div>
			
			<label for="email">Mail:</label><input name="email" type="email" required/>
			<label for="pwd">Mot de Passe:</label><input name="pwd" type="password" required/>
			
			<input type="submit" value="Se connecter" />
		</form>
		<a href="${pageContext.request.contextPath}/home">Retour menu
			principal</a>
	</div>
</body>
</html>