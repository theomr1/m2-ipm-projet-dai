<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Forgot Password</title>
</head>
<body>

    <div class="form-container">
        <h2>Réinitialiser le mot de passe</h2>
        <p>Renseigner votre adresse email. Un mail de récupération vous sera envoyé.</p>

        <form action="forgot-password" method="POST">
            <div class="form-group">
                <label for="email">Adresse Email</label>
                <input type="email" id="email" name="email" required placeholder="e.g., user@example.com">
            </div>
            <button type="submit">Envoyer le lien de récupération</button>
        </form>
    </div>

</body>
</html>