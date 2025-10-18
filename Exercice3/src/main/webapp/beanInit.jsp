<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="com.example.beans.Agence" %>
<jsp:useBean id="agence" class="com.example.beans.Agence" scope="session">
    <jsp:setProperty name="agence" property="nom" value="Agence Centrale" />
    <jsp:setProperty name="agence" property="ville" value="Casablanca" />
    <jsp:setProperty name="agence" property="codePostal" value="20000" />
</jsp:useBean>

<!DOCTYPE html>
<html>
<head>
    <title>Initialisation du Bean</title>
</head>
<body>
<h2>Bean Agence initialisé et stocké dans la session</h2>
<p>Nom : <jsp:getProperty name="agence" property="nom" /></p>
<p>Ville : <jsp:getProperty name="agence" property="ville" /></p>
<p>Code Postal : <jsp:getProperty name="agence" property="codePostal" /></p>

<a href="beanShow.jsp">Voir le Bean dans la session</a>
</body>
</html>
