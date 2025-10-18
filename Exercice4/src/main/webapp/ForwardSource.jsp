<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html>
<head>
    <title>Page Source</title>
</head>
<body>

<%
    System.out.println("Avant <jsp:forward>: trace dans la console");
%>

<h2>Contenu avant le forward</h2>
<p>Ceci est affiché avant le transfert.</p>

<!-- Forward vers une autre JSP -->
<jsp:forward page="ForwardTarget.jsp" />

<%
    System.out.println("Après <jsp:forward>: trace dans la console");
%>

<h2>Contenu après le forward</h2>
<p>Ceci est affiché après le transfert.</p>

</body>
</html>
