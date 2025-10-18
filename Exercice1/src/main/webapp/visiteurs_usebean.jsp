<%@ page import="com.example.beans.Visiteurs" %>
<jsp:useBean id="visiteurs" class="com.example.beans.Visiteurs" scope="session" />

<%
    String nom = request.getParameter("nom");
    visiteurs.ajouter(nom);
%>

<h2>Liste des visiteurs :</h2>
<ul>
    <%
        for (String v : visiteurs.getListe()) {
    %>
    <li><%= v %></li>
    <%
        }
    %>
</ul>