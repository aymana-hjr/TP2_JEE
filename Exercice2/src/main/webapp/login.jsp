<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html>
<head>
    <title>Login</title>
</head>
<body>
<h2>Authentification</h2>
<form action="LoginServlet" method="post">
    <label>Nom d'utilisateur :</label>
    <input type="text" name="username" required /><br/><br/>
    <label>Mot de passe :</label>
    <input type="password" name="password" required /><br/><br/>
    <input type="submit" value="Se connecter" />
</form>
</body>
</html>
