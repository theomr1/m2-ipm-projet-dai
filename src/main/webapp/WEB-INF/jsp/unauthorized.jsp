<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="fr">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Accès Refusé - Gestion de l'appel</title>
    <style>
        body {
            font-family: 'Calibri', Arial, sans-serif;
            background-color: #f4f4f9;
            display: flex;
            justify-content: center;
            align-items: center;
            height: 100vh;
            margin: 0;
        }
        .error-card {
            background: white;
            padding: 40px;
            border-radius: 8px;
            box-shadow: 0 4px 8px rgba(0,0,0,0.1);
            text-align: center;
            max-width: 500px;
        }
        .error-card h1 {
            color: #d9534f;
            margin-bottom: 20px;
        }
        .error-message {
            font-size: 1.2em;
            color: #333;
            margin-bottom: 30px;
        }
        .btn-back {
            background-color: #0056b3;
            color: white;
            border: none;
            padding: 10px 20px;
            font-size: 1em;
            border-radius: 4px;
            cursor: pointer;
            transition: background-color 0.3s;
        }
        .btn-back:hover {
            background-color: #004494;
        }
    </style>
</head>
<body>

    <div class="error-card">
        <h1>Accès Interdit (403)</h1>
        
        <p class="error-message">Vous n'êtes pas autorisé à accéder à cette page.</p>
        
        <!-- Utilisation de l'historique du navigateur pour revenir en arrière -->
        <button class="btn-back" onclick="window.history.back();">Retour à la page précédente</button>
    </div>

</body>
</html>