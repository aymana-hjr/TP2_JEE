<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="com.example.beans.Agence" %>
<jsp:useBean id="agence" class="com.example.beans.Agence" scope="session" />

<!DOCTYPE html>
<html>
<head>
    <title>Afficher le Bean</title>
</head>
<body>
<h2>Récupération du Bean Agence depuis la session</h2>

<%
    if (session.getAttribute("agence") != null) {
%>
<p>Nom : <%= agence.getNom() %></p>
<p>Ville : <%= agence.getVille() %></p>
<p>Code Postal : <%= agence.getCodePostal() %></p>
<%
} else {
%>
<p>Aucun bean trouvé dans la session !</p>
<%
    }
%>

<a href="beanInit.jsp">Réinitialiser le Bean</a>
</body>
</html>
