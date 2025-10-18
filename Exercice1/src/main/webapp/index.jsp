<!DOCTYPE html>
<html lang="fr">
<head>
    <meta charset="UTF-8">
    <title>Accueil - JSP Visiteurs</title>
</head>
<body>
<h2>Exercice JSP – Liste des visiteurs</h2>

<form action="visiteurs_scriptlet.jsp" method="get">
    <label>Nom : <input type="text" name="nom" required></label>
    <button type="submit">Version Scriptlet</button>
</form>

<form action="visiteurs_usebean.jsp" method="get">
    <label>Nom : <input type="text" name="nom" required></label>
    <button type="submit">Version &lt;jsp:useBean&gt;</button>
</form>

<form action="visiteurs_el.jsp" method="get">
    <label>Nom : <input type="text" name="nom" required></label>
    <button type="submit">Version EL + JSTL</button>
</form>

</body>
</html>
