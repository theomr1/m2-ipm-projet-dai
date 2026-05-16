<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Modification du Mot de Passe</title>
</head>
<body>

    <div class="form-container">
        <h2>Modification du Mot de Passe</h2>
        
        <!-- Display error messages if passwords don't match -->
        <% if (request.getAttribute("error") != null) { %>
            <div class="error-message"><%= request.getAttribute("error") %></div>
        <% } %>

        <form action="${pageContext.request.contextPath}/reset-password" method="POST">
            
            <input type="hidden" name="token" value="${token}">
            
            <div class="form-group">
                <label for="password">Nouveau Mot de Passe</label>
                <input type="password" id="password" name="password" required minlength="8">
            </div>
            
            <div class="form-group">
                <label for="confirmPassword">Confirmer le Mot de Passe</label>
                <input type="password" id="confirmPassword" name="confirmPassword" required minlength="8">
            </div>
            
            <button type="submit">Modifier le Mot de Passe</button>
        </form>
    </div>

</body>
</html>