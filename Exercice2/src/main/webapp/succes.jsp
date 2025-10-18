<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page session="true" %>
<!DOCTYPE html>
<html>
<head>
    <title>Succès</title>
</head>
<body>
<h2>Bienvenue, <%= session.getAttribute("username") %> !</h2>
<p>Authentification réussie.</p>
</body>
</html>
